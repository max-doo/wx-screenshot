using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Web.Script.Serialization;
using System.Windows.Forms;

// Each recognition owns a process job. Closing its window stops both the
// bridge and OCR child, without touching the installed WeChat processes.
internal sealed class OcrJob : IDisposable
{
    [StructLayout(LayoutKind.Sequential)] struct BasicLimits {
        internal long PerProcessTime, PerJobTime;
        internal uint Flags;
        internal UIntPtr MinimumWorkingSet, MaximumWorkingSet;
        internal uint ActiveProcessLimit;
        internal UIntPtr Affinity;
        internal uint PriorityClass, SchedulingClass;
    }
    [StructLayout(LayoutKind.Sequential)] struct IoCounters { internal ulong ReadOps, WriteOps, OtherOps, ReadBytes, WriteBytes, OtherBytes; }
    [StructLayout(LayoutKind.Sequential)] struct ExtendedLimits {
        internal BasicLimits Basic;
        internal IoCounters Io;
        internal UIntPtr ProcessMemory, JobMemory, PeakProcessMemory, PeakJobMemory;
    }
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode)] static extern IntPtr CreateJobObject(IntPtr attributes, string name);
    [DllImport("kernel32.dll")] static extern bool SetInformationJobObject(IntPtr job, int kind, ref ExtendedLimits limits, uint size);
    [DllImport("kernel32.dll")] static extern bool AssignProcessToJobObject(IntPtr job, IntPtr process);
    [DllImport("kernel32.dll")] static extern bool CloseHandle(IntPtr handle);
    readonly object sync = new object();
    IntPtr job;
    bool canceled;

    internal static string FindPlugin() {
        string plugin = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
            @"Tencent\xwechat\XPlugin\Plugins\WeChatOcr\8096\extracted\wxocr.dll");
        if (!File.Exists(plugin)) throw new IOException("本机缺少已适配的微信 OCR 组件（8096）。请先在微信中使用一次文字识别，安装组件后再试。");
        string hash;
        using (var sha = SHA256.Create()) using (var file = File.OpenRead(plugin))
            hash = BitConverter.ToString(sha.ComputeHash(file)).Replace("-", "").ToLowerInvariant();
        if (hash != "bc1e6c3270107d78dec3bc5ce3b1465e7b3d3b7e7813987cca65ae277c4563e4")
            throw new IOException("本机 OCR 组件已更新，当前助手尚未适配这个版本。");
        return plugin;
    }
    internal string Recognize(string image) {
        string plugin = FindPlugin();
        string folder = AppDomain.CurrentDomain.BaseDirectory;
        string exe = Path.Combine(folder, "WxOcr.exe"), worker = Path.Combine(folder, "WxOcrWorker.exe");
        if (!File.Exists(exe) || !File.Exists(worker)) throw new IOException("OCR 程序文件缺失，请保留发布目录中的四个 EXE。");
        string work = Path.Combine(ScreenshotApp.DataRoot, "ocr", Guid.NewGuid().ToString("N"));
        Directory.CreateDirectory(work);
        var info = new ProcessStartInfo(exe, Quote(plugin) + " " + Quote(Path.GetDirectoryName(ScreenshotApp.FindDll())) + " " + Quote(Path.GetFullPath(image))) {
            WorkingDirectory = work, UseShellExecute = false, CreateNoWindow = true,
            RedirectStandardOutput = true, RedirectStandardError = true,
            StandardOutputEncoding = Encoding.UTF8, StandardErrorEncoding = Encoding.UTF8
        };
        foreach (string variable in new[] { "APPDATA", "LOCALAPPDATA", "TEMP", "TMP" }) {
            string isolated = Path.Combine(work, variable.ToLowerInvariant()); Directory.CreateDirectory(isolated);
            info.EnvironmentVariables[variable] = isolated;
        }
        info.EnvironmentVariables["WX_OCR_PROBE_WORKER"] = worker;
        string statusFile = Path.Combine(work, "worker-ready.txt");
        info.EnvironmentVariables["WX_OCR_STATUS_FILE"] = statusFile;
        string gateName = "Local\\WxScreenshot.OcrStart." + Guid.NewGuid().ToString("N");
        info.EnvironmentVariables["WX_OCR_START_EVENT"] = gateName;
        string response = null;
        bool overflow = false, blockedSockets = false, coreAbsent = false;
        var watch = Stopwatch.StartNew();
        using (var gate = new EventWaitHandle(false, EventResetMode.ManualReset, gateName))
        using (var process = new Process { StartInfo = info }) {
            process.OutputDataReceived += delegate(object sender, DataReceivedEventArgs args) {
                string line = args.Data;
                if (line == null) return;
                if (line.StartsWith("ocr_result=")) {
                    if (line.Length > 8 * 1024 * 1024) overflow = true;
                    else response = line.Substring(11);
                }
                if (line == "ocr_worker_socket_block_selftest=1") blockedSockets = true;
                if (line == "ocr_worker_core_weixin_loaded=0") coreAbsent = true;
            };
            process.ErrorDataReceived += delegate { }; // Drain plugin diagnostics; never log recognized text.
            try {
                lock (sync) {
                    if (canceled) throw new OperationCanceledException();
                    job = CreateJobObject(IntPtr.Zero, null);
                    var limits = new ExtendedLimits(); limits.Basic.Flags = 0x2000; // KILL_ON_JOB_CLOSE
                    if (job == IntPtr.Zero || !SetInformationJobObject(job, 9, ref limits, (uint)Marshal.SizeOf(limits)))
                        throw new IOException("无法建立 OCR 进程，请重试。");
                    process.Start();
                    if (!AssignProcessToJobObject(job, process.Handle)) {
                        process.Kill(); throw new IOException("无法管理 OCR 进程，请重试。");
                    }
                    process.BeginOutputReadLine(); process.BeginErrorReadLine();
                    gate.Set(); // Child creation starts only after the parent belongs to our job.
                }
                bool exited = process.WaitForExit(30000);
                lock (sync) { if (job != IntPtr.Zero) { CloseHandle(job); job = IntPtr.Zero; } }
                process.WaitForExit(); // Drain callbacks after child handles have been closed.
                if (canceled) throw new OperationCanceledException();
                if (!exited) throw new IOException("识别超过 30 秒，已停止。请缩小框选范围后重试。");
                if (process.ExitCode != 0 || response == null || overflow)
                    throw new IOException("文字识别未完成，请重新截图后再试。");
                if (File.Exists(statusFile)) {
                    string checks = File.ReadAllText(statusFile);
                    blockedSockets = checks.Contains("socket_block_selftest=1");
                    coreAbsent = checks.Contains("core_absent=1");
                }
                var parser = new JavaScriptSerializer { MaxJsonLength = 8 * 1024 * 1024 };
                var result = parser.Deserialize<Dictionary<string, object>>(response);
                if (!result.ContainsKey("errcode") || Convert.ToInt32(result["errcode"]) != 0)
                    throw new IOException("OCR 组件无法识别这张图片，请重新框选清晰的文字。");
                object rows;
                var texts = new List<string>();
                if (result.TryGetValue("ocr_response", out rows)) {
                    foreach (object row in (System.Collections.IEnumerable)rows) {
                        var item = row as Dictionary<string, object>; object text;
                        if (item != null && item.TryGetValue("text", out text)) texts.Add(Convert.ToString(text));
                    }
                }
                if (!blockedSockets || !coreAbsent) throw new IOException("OCR 运行环境检查未通过，已停止识别。");
                ScreenshotApp.Log("ocr_completed elapsed_ms=" + watch.ElapsedMilliseconds + " lines=" + texts.Count +
                    " socket_block_selftest=" + blockedSockets + " core_absent=" + coreAbsent);
                return String.Join(Environment.NewLine, texts);
            } finally {
                lock (sync) { if (job != IntPtr.Zero) { CloseHandle(job); job = IntPtr.Zero; } }
                try {
                    string target = Path.GetFullPath(work);
                    string allowed = Path.GetFullPath(Path.Combine(ScreenshotApp.DataRoot, "ocr")) + Path.DirectorySeparatorChar;
                    if (target.StartsWith(allowed, StringComparison.OrdinalIgnoreCase)) Directory.Delete(target, true);
                } catch { }
            }
        }
    }
    static string Quote(string value) { return "\"" + value.TrimEnd('\\') + "\""; }
    public void Dispose() { lock (sync) { canceled = true; if (job != IntPtr.Zero) { CloseHandle(job); job = IntPtr.Zero; } } }
    internal static void Verify(string image, string output) {
        using (var task = new OcrJob()) {
            string text = task.Recognize(image);
            using (var form = new OcrResultWindow(null, null)) {
                form.SetResult(text); form.Show(); Application.DoEvents();
                bool copied = String.IsNullOrWhiteSpace(text) ? !form.CopyEnabled : form.CopyResult() && Clipboard.GetText() == text;
                using (var bitmap = new Bitmap(form.Width, form.Height)) {
                    form.DrawToBitmap(bitmap, new Rectangle(Point.Empty, bitmap.Size));
                    bitmap.Save(Path.ChangeExtension(output, ".png"));
                }
                ScreenshotApp.WriteJson(output, new { passed = copied, text = text, copy_enabled = form.CopyEnabled, clipboard_text_matched = copied,
                    result_window_created = form.Visible, weixin_running = ScreenshotApp.ClientRunning(), input_generated = false });
                form.Close();
                if (!copied) throw new IOException("OCR result clipboard verification failed.");
            }
        }
    }
}

internal sealed class OcrResultWindow : Form
{
    readonly TextBox text;
    readonly Label status;
    readonly Button copy;
    readonly OcrJob task = new OcrJob();
    readonly string image;
    bool started;
    internal bool CopyEnabled { get { return copy.Enabled; } }
    internal OcrResultWindow(string path, Action screenshot) {
        image = path; Text = "文字识别 · 微信截图助手";
        Font = new Font("Microsoft YaHei UI", 10); BackColor = Color.White;
        StartPosition = FormStartPosition.CenterScreen; ClientSize = new Size(680, 460); MinimumSize = new Size(460, 320);
        AutoScaleMode = AutoScaleMode.Dpi;
        var header = new Panel { Dock = DockStyle.Top, Height = 88, Padding = new Padding(24, 18, 24, 0) };
        header.Controls.Add(new Label { Text = "微信本地 OCR · 识别结果可编辑后复制", Dock = DockStyle.Bottom, Height = 30, ForeColor = Color.FromArgb(105, 113, 123) });
        header.Controls.Add(new Label { Text = "识别文字", Dock = DockStyle.Top, Height = 32, Font = new Font(Font.FontFamily, 16, FontStyle.Bold) });
        var footer = new Panel { Dock = DockStyle.Bottom, Height = 72, Padding = new Padding(24, 16, 24, 16) };
        copy = new Button { Text = "复制全部", Dock = DockStyle.Right, Width = 108, Enabled = false, BackColor = Color.FromArgb(7, 160, 92), ForeColor = Color.White, FlatStyle = FlatStyle.Flat };
        copy.FlatAppearance.BorderSize = 0;
        copy.Click += delegate { CopyResult(); };
        var again = new Button { Text = "重新截图", Dock = DockStyle.Right, Width = 100, FlatStyle = FlatStyle.Flat, Visible = screenshot != null };
        again.FlatAppearance.BorderSize = 0;
        again.Click += delegate {
            // Hide before closing so the desktop does not retain a closing
            // animation when the next native screenshot takes its snapshot.
            Hide(); Close();
            if (screenshot != null) screenshot();
        };
        status = new Label { Dock = DockStyle.Fill, TextAlign = ContentAlignment.MiddleLeft, ForeColor = Color.FromArgb(105, 113, 123), Text = "正在识别，请稍候…" };
        footer.Controls.Add(status); footer.Controls.Add(again); footer.Controls.Add(copy);
        var body = new Panel { Dock = DockStyle.Fill, Padding = new Padding(24, 12, 24, 0) };
        text = new TextBox { Dock = DockStyle.Fill, Multiline = true, ScrollBars = ScrollBars.Vertical, BorderStyle = BorderStyle.FixedSingle,
            Font = new Font("Microsoft YaHei UI", 11), ReadOnly = true, BackColor = Color.FromArgb(248, 250, 249), MaxLength = 0 };
        text.KeyDown += delegate(object sender, KeyEventArgs args) {
            if (args.Control && args.KeyCode == Keys.A) { text.SelectAll(); args.SuppressKeyPress = true; }
        };
        text.TextChanged += delegate { if (!text.ReadOnly) copy.Enabled = !String.IsNullOrWhiteSpace(text.Text); };
        body.Controls.Add(text); Controls.Add(body); Controls.Add(footer); Controls.Add(header);
        Shown += async delegate {
            if (started || image == null) return; started = true;
            try {
                string recognized = await Task.Run(() => {
                    try { return task.Recognize(image); }
                    finally { try { File.Delete(image); } catch { } }
                });
                if (!IsDisposed) SetResult(recognized);
            }
            catch (OperationCanceledException) { }
            catch (Exception error) {
                ScreenshotApp.Log("ocr_failed type=" + error.GetType().Name);
                if (!IsDisposed) { status.Text = "识别未完成"; text.Text = error.Message; }
            }
        };
        FormClosed += delegate { task.Dispose(); if (image != null) try { File.Delete(image); } catch { } };
    }
    internal void SetResult(string value) {
        text.ReadOnly = false; text.Text = value; copy.Enabled = !String.IsNullOrWhiteSpace(value);
        status.Text = copy.Enabled ? "识别完成 · 可直接修改文字" : "未识别到文字，请框选更清晰的区域";
        text.SelectionStart = 0; text.SelectionLength = 0; text.Focus();
    }
    internal bool CopyResult() {
        if (String.IsNullOrWhiteSpace(text.Text)) return false;
        try { Clipboard.SetText(text.Text); status.Text = "已复制到剪贴板"; return true; }
        catch (ExternalException) { status.Text = "剪贴板正忙，请再点一次复制"; return false; }
    }
}
