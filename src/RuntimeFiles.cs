using System;
using System.IO;
using System.Reflection;
using System.Security.Cryptography;
using System.Threading;

// The tray program remains the entry executable, including for Windows startup.
// Only the three child executables are cached; no launcher process is needed.
internal static class RuntimeFiles
{
    internal static readonly string[] Names = { "WxScreenshotHost.exe", "WxOcr.exe", "WxOcrWorker.exe" };
    internal static string Folder {
        get {
#if SINGLE_FILE
            return Path.Combine(ScreenshotApp.DataRoot, "runtime");
#else
            return AppDomain.CurrentDomain.BaseDirectory;
#endif
        }
    }
    internal static string Hash(Stream stream) {
        using (var sha = SHA256.Create()) return BitConverter.ToString(sha.ComputeHash(stream)).Replace("-", "").ToLowerInvariant();
    }
    internal static void Ensure() {
#if SINGLE_FILE
        using (var gate = new Mutex(false, "Local\\WxScreenshot.RuntimeFiles")) {
            bool acquired = false;
            try {
                try { acquired = gate.WaitOne(10000); }
                catch (AbandonedMutexException) { acquired = true; }
                if (!acquired) throw new IOException("截图组件正在准备中，请稍后重试。");
                Directory.CreateDirectory(Folder);
                foreach (string name in Names) {
                    using (Stream embedded = Assembly.GetExecutingAssembly().GetManifestResourceStream("WxScreenshot.Payload." + name)) {
                        if (embedded == null) throw new IOException("单文件程序内的截图组件缺失，请重新获取完整 EXE。");
                        string expected = Hash(embedded), target = Path.Combine(Folder, name);
                        if (File.Exists(target)) {
                            using (Stream existing = File.OpenRead(target)) if (Hash(existing) == expected) continue;
                        }
                        // Fixed filenames prevent accumulating a directory per version.
                        // Replace atomically so interrupted writes leave the prior file intact.
                        string temporary = target + ".pending";
                        try {
                            embedded.Position = 0;
                            using (Stream output = new FileStream(temporary, FileMode.Create, FileAccess.Write, FileShare.None)) embedded.CopyTo(output);
                            using (Stream check = File.OpenRead(temporary))
                                if (Hash(check) != expected) throw new IOException("截图组件写入校验失败。");
                            if (File.Exists(target)) File.Replace(temporary, target, null);
                            else File.Move(temporary, target);
                        } catch (IOException error) {
                            throw new IOException("无法更新本机截图组件，请退出正在运行的截图助手后重试。目录：" + Folder, error);
                        } finally { if (File.Exists(temporary)) File.Delete(temporary); }
                    }
                }
            } finally { if (acquired) gate.ReleaseMutex(); }
        }
#endif
    }
}
