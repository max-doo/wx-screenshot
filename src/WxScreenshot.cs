using System;
using System.ComponentModel;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using System.Threading;
using System.Web.Script.Serialization;
using System.Windows.Forms;
using Microsoft.Win32;

internal sealed class Hotkey
{
    internal readonly int Modifiers, Key;
    internal Hotkey(int modifiers, int key) { Modifiers = modifiers; Key = key; }
    internal static bool Valid(int modifiers, int key) {
        return (modifiers & ~7) == 0 && (modifiers & 3) != 0 &&
            ((key >= 0x30 && key <= 0x5a) || (key >= 0x70 && key <= 0x7b) || key == 0x2c);
    }
    public override string ToString() {
        return ((Modifiers & 2) != 0 ? "Ctrl+" : "") + ((Modifiers & 1) != 0 ? "Alt+" : "") +
            ((Modifiers & 4) != 0 ? "Shift+" : "") + ((Keys)Key).ToString();
    }
}

// Tracks only current key state, without retaining or logging typed input.
internal sealed class HotkeyState
{
    readonly bool[] down = new bool[256];
    internal void Seed(int key, bool pressed) { down[key] = pressed; }
    internal bool Update(int key, bool pressed, Hotkey shortcut) {
        if (key < 0 || key >= down.Length) return false;
        bool repeat = down[key]; down[key] = pressed;
        int modifiers = (down[0xa4] || down[0xa5] || down[0x12] ? 1 : 0) |
            (down[0xa2] || down[0xa3] || down[0x11] ? 2 : 0) |
            (down[0xa0] || down[0xa1] || down[0x10] ? 4 : 0);
        return pressed && !repeat && key == shortcut.Key && modifiers == shortcut.Modifiers &&
            !down[0x5b] && !down[0x5c];
    }
}

internal sealed class KeyboardListener : IDisposable
{
    delegate IntPtr HookProc(int code, IntPtr message, IntPtr data);
    [DllImport("user32.dll", SetLastError = true)] static extern IntPtr SetWindowsHookEx(int id, HookProc proc, IntPtr module, uint thread);
    [DllImport("user32.dll")] static extern bool UnhookWindowsHookEx(IntPtr hook);
    [DllImport("user32.dll")] static extern IntPtr CallNextHookEx(IntPtr hook, int code, IntPtr message, IntPtr data);
    [DllImport("user32.dll")] internal static extern short GetAsyncKeyState(int key);
    [DllImport("user32.dll")] static extern bool PostThreadMessage(uint thread, uint message, IntPtr w, IntPtr l);
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode)] static extern IntPtr GetModuleHandle(string name);
    [DllImport("kernel32.dll")] static extern uint GetCurrentThreadId();
    readonly Thread thread;
    readonly ManualResetEvent ready = new ManualResetEvent(false);
    readonly HotkeyState state = new HotkeyState();
    readonly Action triggered;
    HookProc callback;
    IntPtr hook;
    uint threadId;
    Exception startupError;
    internal volatile Hotkey Shortcut;
    internal bool Installed { get { return hook != IntPtr.Zero; } }

    internal KeyboardListener(Hotkey shortcut, Action action) {
        Shortcut = shortcut; triggered = action;
        thread = new Thread(Listen) { IsBackground = true, Name = "Screenshot shortcut" };
        thread.SetApartmentState(ApartmentState.STA); thread.Start();
        ready.WaitOne();
        if (startupError != null) { ready.Dispose(); throw startupError; }
    }
    void Listen() {
        try {
            threadId = GetCurrentThreadId();
            foreach (int key in new[] { 0xa0, 0xa1, 0xa2, 0xa3, 0xa4, 0xa5, 0x5b, 0x5c })
                state.Seed(key, (GetAsyncKeyState(key) & 0x8000) != 0);
            callback = OnKey;
            hook = SetWindowsHookEx(13, callback, GetModuleHandle(null), 0);
            if (hook == IntPtr.Zero) throw new Win32Exception(Marshal.GetLastWin32Error(), "无法监听截图快捷键");
            // Create the message queue before publishing readiness to Dispose().
            using (var queue = new Control()) {
                IntPtr handle = queue.Handle;
                ready.Set(); Application.Run();
            }
        } catch (Exception error) { startupError = error; ready.Set(); }
        finally { if (hook != IntPtr.Zero) { UnhookWindowsHookEx(hook); hook = IntPtr.Zero; } }
    }
    IntPtr OnKey(int code, IntPtr message, IntPtr data) {
        if (code == 0 && (Marshal.ReadInt32(data, 8) & 0x10) == 0) {
            int kind = message.ToInt32();
            if (kind == 0x100 || kind == 0x104 || kind == 0x101 || kind == 0x105) {
                if (state.Update(Marshal.ReadInt32(data), kind == 0x100 || kind == 0x104, Shortcut))
                    try { triggered(); } catch (InvalidOperationException) { }
            }
        }
        // Always forward, including the screenshot combination. Never reserve
        // RegisterHotKey and never swallow Weixin's first key during startup.
        return CallNextHookEx(hook, code, message, data);
    }
    public void Dispose() {
        if (thread.IsAlive) { PostThreadMessage(threadId, 0x12, IntPtr.Zero, IntPtr.Zero); thread.Join(2000); }
        ready.Dispose();
    }
}

internal sealed class HotkeyDialog : Form
{
    internal Hotkey Selected;
    readonly TextBox display = new TextBox { ReadOnly = true, Dock = DockStyle.Top, TabStop = false };
    internal HotkeyDialog(Hotkey current) {
        Selected = current; Text = "截图快捷键"; KeyPreview = true;
        FormBorderStyle = FormBorderStyle.FixedDialog; MaximizeBox = MinimizeBox = false;
        ShowInTaskbar = false; StartPosition = FormStartPosition.CenterScreen; ClientSize = new Size(350, 122);
        var body = new Panel { Dock = DockStyle.Fill, Padding = new Padding(16) };
        var hint = new Label { Text = "按下与微信相同的组合键（包含 Ctrl 或 Alt）", Dock = DockStyle.Top, Height = 26 };
        display.Text = current.ToString();
        var buttons = new FlowLayoutPanel { Dock = DockStyle.Bottom, Height = 34, FlowDirection = FlowDirection.RightToLeft };
        var cancel = new Button { Text = "取消", DialogResult = DialogResult.Cancel };
        var save = new Button { Text = "保存", DialogResult = DialogResult.OK };
        buttons.Controls.Add(cancel); buttons.Controls.Add(save);
        body.Controls.Add(display); body.Controls.Add(hint); body.Controls.Add(buttons); Controls.Add(body);
        CancelButton = cancel;
    }
    protected override bool ProcessCmdKey(ref Message message, Keys keyData) {
        int key = (int)(keyData & Keys.KeyCode);
        int modifiers = ((keyData & Keys.Alt) != 0 ? 1 : 0) | ((keyData & Keys.Control) != 0 ? 2 : 0) |
            ((keyData & Keys.Shift) != 0 ? 4 : 0);
        if (Hotkey.Valid(modifiers, key)) { Selected = new Hotkey(modifiers, key); display.Text = Selected.ToString(); return true; }
        return base.ProcessCmdKey(ref message, keyData);
    }
}

internal sealed class TrayWindow : Form
{
    internal const string Caption = "WxScreenshot.Tray.4A421733";
    internal const int CaptureMessage = 0x800b, StopMessage = 0x800c, NoticeMessage = 0x800d;
    internal Action<int> Command;
    internal TrayWindow() { Text = Caption; ShowInTaskbar = false; IntPtr handle = Handle; }
    protected override void SetVisibleCore(bool value) { base.SetVisibleCore(false); }
    protected override void WndProc(ref Message message) {
        if (message.Msg == CaptureMessage || message.Msg == StopMessage || message.Msg == NoticeMessage) {
            if (Command != null) Command(message.Msg); return;
        }
        base.WndProc(ref message);
    }
}

internal sealed class ScreenshotApp : ApplicationContext
{
    internal const string SettingsKey = @"Software\WxScreenshot";
    internal const string RunKey = @"Software\Microsoft\Windows\CurrentVersion\Run";
    internal const string RunName = "WxScreenshot";
    internal static readonly string DataRoot = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "WxScreenshot");
    static readonly object LogLock = new object();
    readonly TrayWindow window;
    readonly NotifyIcon icon;
    readonly Icon appIcon;
    readonly ContextMenuStrip menu;
    readonly ToolStripMenuItem status, capture, startup, shortcutItem;
    readonly System.Windows.Forms.Timer timer;
    readonly KeyboardListener listener;
    readonly string smokeOutput;
    readonly DateTime started = DateTime.UtcNow;
    Hotkey shortcut;
    Process host;
    EventWaitHandle stopHost, startHost;
    volatile bool hostReady;
    bool pending, closing, choosingShortcut, captureActive, warmFailed;
    Stopwatch captureWatch;
    Stopwatch retakeWait;
    const int RetakeWaitMs = 350;
    string pendingOcrImage;
    Process pendingOcrSource;
    Stopwatch ocrHandoffWatch;
    DateTime nextStatus;
    internal int HandoffCount, LaunchCount;
    readonly System.Collections.Generic.List<OcrResultWindow> ocrWindows = new System.Collections.Generic.List<OcrResultWindow>();

    internal static bool ClientRunning() {
        try {
            foreach (string name in new[] { "Weixin", "WeChat" }) {
                Process[] found = Process.GetProcessesByName(name);
                bool running = found.Length != 0;
                foreach (Process process in found) process.Dispose();
                if (running) return true;
            }
            return false;
        } catch { return true; }
    }
    internal static void Log(string text) {
        try {
            lock (LogLock) {
                Directory.CreateDirectory(DataRoot);
                string file = Path.Combine(DataRoot, "app.log");
                if (File.Exists(file) && new FileInfo(file).Length > 1024 * 1024) File.WriteAllText(file, "");
                File.AppendAllText(file, DateTimeOffset.Now.ToString("o") + " " + text + Environment.NewLine, Encoding.UTF8);
            }
        } catch { }
    }
    internal static Hotkey ReadShortcut() {
        using (RegistryKey key = Registry.CurrentUser.OpenSubKey(SettingsKey)) {
            int modifiers = key == null ? 1 : Convert.ToInt32(key.GetValue("Modifiers", 1));
            int code = key == null ? 65 : Convert.ToInt32(key.GetValue("Key", 65));
            return Hotkey.Valid(modifiers, code) ? new Hotkey(modifiers, code) : new Hotkey(1, 65);
        }
    }
    internal static string FindDll() {
        var roots = new System.Collections.Generic.List<string>();
        foreach (RegistryKey hive in new[] { Registry.CurrentUser, Registry.LocalMachine })
            foreach (string name in new[] { @"Software\Tencent\Weixin", @"Software\WOW6432Node\Tencent\Weixin" })
                using (RegistryKey key = hive.OpenSubKey(name)) {
                    string path = key == null ? null : key.GetValue("InstallPath") as string;
                    if (!String.IsNullOrWhiteSpace(path)) roots.Add(path.Trim('"'));
                }
        roots.Add(@"D:\Program Files (x86)\Tencent\Weixin");
        roots.Add(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles), @"Tencent\Weixin"));
        roots.Add(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86), @"Tencent\Weixin"));
        foreach (string root in roots) {
            if (!Directory.Exists(root)) continue;
            Version latest = null; string selected = null;
            foreach (string dir in Directory.GetDirectories(root)) {
                Version version;
                if (Version.TryParse(Path.GetFileName(dir), out version) && File.Exists(Path.Combine(dir, "Weixin.dll")) &&
                    (latest == null || version > latest)) { latest = version; selected = Path.Combine(dir, "Weixin.dll"); }
            }
            if (selected != null) return selected;
        }
        throw new FileNotFoundException("找不到微信 4.x 的安装组件，请确认微信仍安装在本机。");
    }
    internal ScreenshotApp(string smoke, bool initialCapture) {
        smokeOutput = smoke; shortcut = ReadShortcut(); window = new TrayWindow();
        menu = new ContextMenuStrip();
        status = new ToolStripMenuItem { Enabled = false }; menu.Items.Add(status);
        capture = new ToolStripMenuItem("截图（" + shortcut + "）", null, delegate { RequestScreenshot(true); }); menu.Items.Add(capture);
        menu.Items.Add(new ToolStripSeparator());
        startup = new ToolStripMenuItem("开机自启", null, delegate { ToggleStartup(); }); menu.Items.Add(startup);
        shortcutItem = new ToolStripMenuItem("截图快捷键：" + shortcut);
        foreach (Hotkey choice in new[] { new Hotkey(1, 65), new Hotkey(3, 65), new Hotkey(6, 65) }) {
            Hotkey selected = choice;
            shortcutItem.DropDownItems.Add(choice.ToString(), null, delegate { SetShortcut(selected); });
        }
        shortcutItem.DropDownItems.Add("自定义…", null, delegate {
            choosingShortcut = true; pending = false;
            try { using (var dialog = new HotkeyDialog(shortcut)) {
                if (dialog.ShowDialog() == DialogResult.OK) SetShortcut(dialog.Selected);
            } } finally { choosingShortcut = false; }
        }); menu.Items.Add(shortcutItem);
        menu.Items.Add(new ToolStripMenuItem("可用：绘图、普通马赛克、复制、文字识别") { Enabled = false });
        menu.Items.Add("退出", null, delegate { ExitThread(); });
        appIcon = Icon.ExtractAssociatedIcon(Application.ExecutablePath);
        icon = new NotifyIcon { Icon = appIcon, Text = "微信截图助手", ContextMenuStrip = menu, Visible = true };
        icon.MouseClick += delegate(object sender, MouseEventArgs args) {
            if (args.Button == MouseButtons.Left) RequestScreenshot(true);
        };
        menu.Opening += delegate { RefreshStatus(); };
        window.Command = delegate(int command) {
            if (command == TrayWindow.StopMessage) ExitThread();
            else if (command == TrayWindow.CaptureMessage) RequestScreenshot(true);
            else Balloon("微信截图助手已运行", "按 " + shortcut + " 截图，右键托盘可设置开机自启。");
        };
        listener = new KeyboardListener(shortcut, delegate {
            if (!closing) window.BeginInvoke((Action)delegate { RequestScreenshot(false); });
        });
        timer = new System.Windows.Forms.Timer { Interval = 15 };
        timer.Tick += delegate { Tick(); }; timer.Start(); RefreshStatus();
        Log("started shortcut=" + shortcut + " weixin_running=" + ClientRunning());
        if (smokeOutput == null) Balloon("微信截图助手已运行", "按 " + shortcut + " 截图；微信运行时由微信处理。");
        if (initialCapture || (smokeOutput != null && ClientRunning())) RequestScreenshot(true);
    }
    void SetShortcut(Hotkey selected) {
        try {
            using (RegistryKey key = Registry.CurrentUser.CreateSubKey(SettingsKey)) {
                key.SetValue("Modifiers", selected.Modifiers, RegistryValueKind.DWord); key.SetValue("Key", selected.Key, RegistryValueKind.DWord);
            }
            shortcut = selected; listener.Shortcut = selected;
            shortcutItem.Text = "截图快捷键：" + selected; capture.Text = "截图（" + selected + "）";
            Log("shortcut_changed=" + selected);
        } catch (Exception error) { Balloon("快捷键未保存", error.Message); }
    }
    internal static bool StartupEnabled(string valueName) {
        using (RegistryKey key = Registry.CurrentUser.OpenSubKey(RunKey))
            return key != null && key.GetValue(valueName) != null;
    }
    internal static void WriteStartup(string valueName, bool enabled) {
        using (RegistryKey key = Registry.CurrentUser.CreateSubKey(RunKey)) {
            if (enabled) key.SetValue(valueName, "\"" + Application.ExecutablePath + "\" --tray", RegistryValueKind.String);
            else key.DeleteValue(valueName, false);
        }
    }
    void ToggleStartup() {
        try { WriteStartup(RunName, !StartupEnabled(RunName)); RefreshStatus(); }
        catch (Exception error) { Balloon("自启设置未保存", error.Message); }
    }
    void RefreshStatus() {
        bool client = ClientRunning();
        status.Text = client ? "微信运行中 · 快捷键由微信处理" :
            captureActive ? "正在截图" : warmFailed ? "截图暂不可用" : hostReady ? "微信未运行 · 截图助手待命" : "正在准备截图…";
        capture.Enabled = !client && !captureActive && !pending;
        startup.Checked = StartupEnabled(RunName);
        icon.Text = "微信截图助手 · " + (client ? "交给微信" : shortcut.ToString());
    }
    void Balloon(string title, string text) {
        if (!closing && smokeOutput == null) icon.ShowBalloonTip(2500, title, text, ToolTipIcon.Info);
    }
    internal void RequestScreenshot(bool fromMenu) {
        if (closing || choosingShortcut) return;
        if (ClientRunning()) {
            ++HandoffCount; Log("capture_handoff weixin_running=true");
            if (fromMenu) Balloon("微信正在运行", "请按微信截图快捷键，截图由微信处理。");
            return;
        }
        if (captureActive || pending) return;
        warmFailed = false; pending = true; captureWatch = Stopwatch.StartNew();
        Log("capture_request");
    }
    void Tick() {
        if (closing) return;
        if (host != null && host.HasExited) {
            int result = host.ExitCode;
            // The exit event can race the final redirected output callbacks.
            host.WaitForExit(); host.Dispose(); host = null;
            stopHost.Dispose(); stopHost = null; startHost.Dispose(); startHost = null;
            hostReady = false; captureActive = false;
            Log("host_exit=" + result);
            if (result != 0 && result != 20 && result != 21) { warmFailed = true; pending = false; }
            if (result == 10) Balloon("微信版本暂不兼容", "当前仅适配微信 4.1.15.53。已停止调用，请更新截图助手。");
            else if (result != 0 && result != 20 && result != 21) Balloon("截图未完成", "请重试。诊断日志保存在 " + Path.Combine(DataRoot, "app.log"));
        }
        OpenPendingOcr();
        if (pending) {
            // Start after shortcut modifiers are released, avoiding an Alt-held
            // native editor. This runs on the UI timer, never in the input hook.
            bool held = false;
            foreach (int key in new[] { 0x10, 0x11, 0x12, shortcut.Key })
                if ((KeyboardListener.GetAsyncKeyState(key) & 0x8000) != 0) held = true;
            if (ClientRunning()) { pending = false; ++HandoffCount; Log("capture_handoff before_signal"); }
            else if (!held && hostReady && (retakeWait == null || retakeWait.ElapsedMilliseconds >= RetakeWaitMs)) {
                if (retakeWait != null) {
                    // DwmFlush immediately after Hide/Close can still precede
                    // the desktop update. Allow it to settle before capture.
                    int refresh = DwmFlush();
                    Log("ocr_retake wait_ms=" + retakeWait.ElapsedMilliseconds + " desktop_refresh=" + refresh);
                    retakeWait = null;
                }
                pending = false; captureActive = true; hostReady = false;
                Log("capture_signal request_ms=" + captureWatch.ElapsedMilliseconds); startHost.Set();
            }
        }
        if (DateTime.UtcNow >= nextStatus) {
            if (host == null && !warmFailed && smokeOutput == null && !ClientRunning()) Prepare();
            RefreshStatus(); nextStatus = DateTime.UtcNow.AddMilliseconds(500);
        }
        if (smokeOutput != null && (DateTime.UtcNow - started).TotalSeconds >= 3) {
            WriteJson(smokeOutput, new { hook_installed = listener.Installed, tray_created = icon.Visible,
                weixin_running = ClientRunning(), shortcut = shortcut.ToString(), handoff_count = HandoffCount,
                launch_count = LaunchCount, menu_items = menu.Items.Count, startup_enabled = StartupEnabled(RunName),
                visual_review = false, keyboard_input_generated = false }); ExitThread();
        }
    }
    void Prepare() {
        if (ClientRunning()) { ++HandoffCount; Log("capture_handoff before_launch"); return; }
        try {
            string dll = FindDll();
            string eventName = "Local\\WxScreenshot.Stop." + Guid.NewGuid().ToString("N");
            stopHost = new EventWaitHandle(false, EventResetMode.ManualReset, eventName);
            string startName = "Local\\WxScreenshot.Start." + Guid.NewGuid().ToString("N");
            startHost = new EventWaitHandle(false, EventResetMode.AutoReset, startName);
            var info = CreateHostStartInfo("\"" + dll + "\" standby-basic 0 \"" + eventName + "\" \"" + startName + "\"");
            host = new Process { StartInfo = info };
            host.OutputDataReceived += delegate(object sender, DataReceivedEventArgs args) { HandleHostOutput(args.Data, (Process)sender); };
            host.ErrorDataReceived += delegate(object sender, DataReceivedEventArgs args) { if (!String.IsNullOrEmpty(args.Data)) Log("host_stderr " + args.Data); };
            host.Start(); host.BeginOutputReadLine(); host.BeginErrorReadLine(); ++LaunchCount; Log("host_started pid=" + host.Id);
        } catch (Exception error) {
            if (host != null) { host.Dispose(); host = null; }
            if (stopHost != null) { stopHost.Dispose(); stopHost = null; }
            if (startHost != null) { startHost.Dispose(); startHost = null; }
            hostReady = false; warmFailed = true; pending = false;
            Log("launch_error=" + error.Message); Balloon("无法启动截图", error.Message);
        }
    }
    internal static ProcessStartInfo CreateHostStartInfo(string arguments) {
        string exe = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "WxScreenshotHost.exe");
        if (!File.Exists(exe)) throw new FileNotFoundException("截图组件缺失，请保留完整发布文件夹。", exe);
        string work = Path.Combine(DataRoot, "work"); Directory.CreateDirectory(work);
        var info = new ProcessStartInfo(exe, arguments) {
            WorkingDirectory = work, UseShellExecute = false, CreateNoWindow = true,
            RedirectStandardOutput = true, RedirectStandardError = true, StandardOutputEncoding = Encoding.UTF8, StandardErrorEncoding = Encoding.UTF8
        };
        using (var owner = Process.GetCurrentProcess()) info.EnvironmentVariables["WX_SCREENSHOT_OWNER_PID"] = owner.Id.ToString();
        info.EnvironmentVariables["WX_SCREENSHOT_OCR_DLL"] = Path.Combine(
            Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
            @"Tencent\xwechat\XPlugin\Plugins\WeChatOcr\8096\extracted\wxocr.dll");
        foreach (string variable in new[] { "APPDATA", "LOCALAPPDATA", "TEMP", "TMP" }) {
            // GetTempPath prioritizes TMP. Both names must use the same directory
            // accepted by OpenOcr, rather than work\tmp versus work\temp.
            string folder = Path.Combine(work, variable == "TMP" ? "temp" : variable.ToLowerInvariant());
            Directory.CreateDirectory(folder); info.EnvironmentVariables[variable] = folder;
        }
        return info;
    }
    internal void HandleHostOutput(string line, Process source) {
        if (String.IsNullOrEmpty(line)) return;
        if (line == "stage=worker-ready") hostReady = true;
        if (line == "stage=start-returned" && captureWatch != null)
            Log("capture_started request_ms=" + captureWatch.ElapsedMilliseconds);
        if (line.StartsWith("ocr_image=")) {
            string path = line.Substring(10);
            if (!closing) window.BeginInvoke((Action)delegate {
                if (closing) return;
                pendingOcrImage = path; pendingOcrSource = source; ocrHandoffWatch = Stopwatch.StartNew();
                Log("ocr_handoff_received"); OpenPendingOcr();
            });
            return;
        }
        if (line.StartsWith("ocr_error=")) {
            Log("ocr_export_failed");
            if (!closing) window.BeginInvoke((Action)delegate { Balloon("无法识别", "无法读取截图选区，请重新框选后识别。"); });
            return;
        }
        Log("host " + line);
    }
    void OpenPendingOcr() {
        if (closing || pendingOcrImage == null) return;
        // The final stdout line can arrive while the full-screen native window
        // still owns the foreground. Wait for that specific host, even if the
        // next standby process has already replaced it in the host field.
        try { if (!pendingOcrSource.HasExited) return; }
        catch (InvalidOperationException) { } // Tick disposes a host only after exit and output drain.
        string path = pendingOcrImage;
        pendingOcrImage = null; pendingOcrSource = null;
        Log("ocr_handoff_host_exited wait_ms=" + ocrHandoffWatch.ElapsedMilliseconds);
        OpenOcr(path);
    }
    internal static void WriteJson(string path, object value) {
        Directory.CreateDirectory(Path.GetDirectoryName(Path.GetFullPath(path)));
        File.WriteAllText(path, new JavaScriptSerializer().Serialize(value), new UTF8Encoding(false));
    }
    void OpenOcr(string path) {
        if (closing) return;
        string full = Path.GetFullPath(path);
        string root = Path.GetFullPath(Path.Combine(DataRoot, @"work\temp")) + Path.DirectorySeparatorChar;
        bool allowed = full.StartsWith(root, StringComparison.OrdinalIgnoreCase), exists = File.Exists(full);
        if (!allowed || !exists) {
            Log("ocr_input_rejected outside_temp=" + !allowed + " exists=" + exists);
            Balloon("无法识别", "截图文件不可用，请重新截图。"); return;
        }
        var result = new OcrResultWindow(full, RetakeScreenshot);
        ocrWindows.Add(result); result.FormClosed += delegate { ocrWindows.Remove(result); };
        result.Show(); result.BringToFront(); result.Activate();
        Log("ocr_window_shown visible=" + result.Visible + " foreground=" + (GetForegroundWindow() == result.Handle));
    }
    [DllImport("user32.dll")] static extern IntPtr GetForegroundWindow();
    [DllImport("dwmapi.dll")] static extern int DwmFlush();
    void RetakeScreenshot() {
        // Start a nonblocking settling interval after Hide/Close. All capture
        // entry points share the timer gate, including a second hotkey request.
        retakeWait = Stopwatch.StartNew();
        window.BeginInvoke((Action)delegate {
            if (closing) return;
            RequestScreenshot(true);
        });
    }
    protected override void ExitThreadCore() {
        if (closing) return;
        closing = true; timer.Stop(); listener.Dispose();
        if (pendingOcrImage != null) try { File.Delete(pendingOcrImage); } catch { }
        foreach (OcrResultWindow result in ocrWindows.ToArray()) result.Close();
        if (host != null) {
            stopHost.Set();
            if (!host.WaitForExit(3000)) { Log("host_exit_timeout"); host.Kill(); host.WaitForExit(1000); }
            host.Dispose(); stopHost.Dispose(); startHost.Dispose();
        }
        icon.Visible = false; icon.Dispose(); appIcon.Dispose(); menu.Dispose(); timer.Dispose(); window.Dispose();
        Log("stopped"); base.ExitThreadCore();
    }
}

internal static class Program
{
    [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern IntPtr FindWindow(string cls, string title);
    [DllImport("user32.dll")] static extern bool PostMessage(IntPtr window, uint message, IntPtr w, IntPtr l);
    [STAThread] static int Main(string[] args) {
        Application.EnableVisualStyles(); Application.SetCompatibleTextRenderingDefault(false);
        try {
            if (args.Length > 0 && args[0] == "--self-test") { SelfTest(args[1]); return 0; }
            if (args.Length == 3 && args[0] == "--ocr-test") {
                try { OcrJob.Verify(args[1], args[2]); return 0; }
                catch (Exception error) { ScreenshotApp.WriteJson(args[2], new { passed = false, error = error.Message }); return 1; }
            }
            if (args.Length > 0 && args[0] == "--stop") { Send(TrayWindow.StopMessage); return 0; }
            bool owner;
            using (var mutex = new Mutex(true, "Local\\WxScreenshot.Tray", out owner)) {
                if (!owner) { Send(args.Length > 0 && args[0] == "--capture" ? TrayWindow.CaptureMessage : TrayWindow.NoticeMessage); return 0; }
                try {
                    string smoke = args.Length > 1 && args[0] == "--smoke" ? args[1] : null;
                    using (var app = new ScreenshotApp(smoke, args.Length > 0 && args[0] == "--capture")) Application.Run(app);
                } finally { mutex.ReleaseMutex(); }
            }
            return 0;
        } catch (Exception error) {
            ScreenshotApp.Log("fatal=" + error);
            MessageBox.Show(error.Message, "微信截图助手", MessageBoxButtons.OK, MessageBoxIcon.Error); return 1;
        }
    }
    static void Send(int command) {
        for (int n = 0; n < 20; ++n) {
            IntPtr target = FindWindow(null, TrayWindow.Caption);
            if (target != IntPtr.Zero) { PostMessage(target, (uint)command, IntPtr.Zero, IntPtr.Zero); return; }
            Thread.Sleep(25);
        }
    }
    static void Require(bool condition, string name) { if (!condition) throw new Exception("Self-test failed: " + name); }
    static void SelfTest(string output) {
        var state = new HotkeyState(); var altA = new Hotkey(1, 65);
        Require(!state.Update(65, true, altA), "plain A"); state.Update(65, false, altA);
        state.Update(0xa4, true, altA); Require(state.Update(65, true, altA), "Alt+A");
        Require(!state.Update(65, true, altA), "repeat suppressed"); state.Update(65, false, altA);
        Require(state.Update(65, true, altA), "second press"); state.Update(65, false, altA);
        state.Update(0xa2, true, altA); Require(!state.Update(65, true, altA), "extra Ctrl"); state.Update(65, false, altA);
        Require(state.Update(65, true, new Hotkey(3, 65)), "custom Ctrl+Alt+A"); state.Update(65, false, altA);
        state.Update(0x5b, true, altA); Require(!state.Update(65, true, new Hotkey(3, 65)), "extra Win");
        Require(!Hotkey.Valid(0, 65) && !Hotkey.Valid(4, 65) && Hotkey.Valid(6, 65), "modifier validation");
        string temporary = "WxScreenshot_Test_" + Guid.NewGuid().ToString("N");
        try { ScreenshotApp.WriteStartup(temporary, true); Require(ScreenshotApp.StartupEnabled(temporary), "startup written"); }
        finally { ScreenshotApp.WriteStartup(temporary, false); }
        Require(!ScreenshotApp.StartupEnabled(temporary), "startup removed");
        string dll = ScreenshotApp.FindDll(); string hash;
        using (var sha = SHA256.Create()) using (var file = File.OpenRead(dll)) hash = BitConverter.ToString(sha.ComputeHash(file)).Replace("-", "").ToLowerInvariant();
        ScreenshotApp.WriteJson(output, new { passed = true, shortcut_cases = 8, startup_roundtrip = true,
            installed_dll = dll, dll_sha256 = hash, weixin_running = ScreenshotApp.ClientRunning(),
            keyboard_input_generated = false, visual_review = false });
    }
}
