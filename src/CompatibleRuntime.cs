using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Web.Script.Serialization;
using Microsoft.Win32;

// Compatibility describes the files used by our private entry points, rather
// than the version of the installed WeChat application. Unknown code is never
// admitted by directory name, and the native host still checks its own hash.
internal static class CompatibleRuntime
{
    internal sealed class FileSpec {
        public string path { get; set; }
        public string sha256 { get; set; }
        public long bytes { get; set; }
        public string capability { get; set; }
    }
    internal sealed class Profile {
        public string id { get; set; }
        public FileSpec[] files { get; set; }
    }
    internal sealed class OcrSelection {
        internal string Plugin, BridgeFolder;
    }
    sealed class Stamp {
        internal long Size, Written;
        internal string Hash;
    }
    static readonly Profile profile = ReadProfile();
    static readonly Dictionary<string, Stamp> checkedFiles = new Dictionary<string, Stamp>(StringComparer.OrdinalIgnoreCase);
    static readonly object sync = new object();
    internal static string CaptureDll() { return FindCapture(InstallationFolders()); }
    internal static OcrSelection Ocr() { return FindOcr(InstallationFolders(), PluginFolders()); }

    static Profile ReadProfile() {
        using (Stream input = Assembly.GetExecutingAssembly().GetManifestResourceStream("WxScreenshot.Compatibility"))
        using (var reader = new StreamReader(input))
            return new JavaScriptSerializer().Deserialize<Profile>(reader.ReadToEnd());
    }
    internal static void Invalidate() { lock (sync) checkedFiles.Clear(); }
    static bool Matches(string path, FileSpec spec) {
        try {
            var file = new FileInfo(path);
            if (!file.Exists || file.Length != spec.bytes) return false;
            Stamp stamp;
            if (checkedFiles.TryGetValue(path, out stamp) && stamp.Size == file.Length &&
                stamp.Written == file.LastWriteTimeUtc.Ticks && stamp.Hash == spec.sha256) return true;
            string hash;
            using (Stream input = File.OpenRead(path)) hash = RuntimeFiles.Hash(input);
            if (hash != spec.sha256) return false;
            checkedFiles[path] = new Stamp { Size = file.Length, Written = file.LastWriteTimeUtc.Ticks, Hash = hash };
            return true;
        } catch (IOException) { return false; }
        catch (UnauthorizedAccessException) { return false; }
    }
    static string FindFile(FileSpec spec, IEnumerable<string> sourceFolders) {
        foreach (string folder in sourceFolders) {
            string source = Path.Combine(folder, Path.GetFileName(spec.path));
            if (Matches(source, spec)) return source;
        }
        throw new IOException("本机微信安装目录中没有已验证的兼容组件：" + Path.GetFileName(spec.path) +
            "。请确认组件仍存在，或更新截图助手以适配当前版本。");
    }
    internal static string FindCapture(IEnumerable<string> coreFolders) {
        lock (sync) {
            foreach (FileSpec file in profile.files) if (file.capability == "capture") return FindFile(file, coreFolders);
            throw new IOException("截图组件适配清单缺失。");
        }
    }
    internal static OcrSelection FindOcr(IEnumerable<string> coreFolders, IEnumerable<string> ocrFolders) {
        lock (sync) {
            foreach (string folder in ocrFolders) {
                bool complete = true;
                foreach (FileSpec file in profile.files) if (file.path.StartsWith("ocr\\", StringComparison.Ordinal) &&
                    !Matches(Path.Combine(folder, Path.GetFileName(file.path)), file)) { complete = false; break; }
                if (!complete) continue;
                foreach (FileSpec file in profile.files) if (file.path == @"core\mmmojo_64.dll")
                    return new OcrSelection { Plugin = Path.Combine(folder, "wxocr.dll"),
                        BridgeFolder = Path.GetDirectoryName(FindFile(file, coreFolders)) };
            }
            throw new IOException("本机没有完整且已验证的微信 OCR 组件与模型（8096）。基础截图仍可使用。");
        }
    }
    static void AddVersions(List<string> folders, string root) {
        try {
            if (!Directory.Exists(root)) return;
            var versions = new List<string>();
            foreach (string dir in Directory.GetDirectories(root)) {
                Version value;
                if (Version.TryParse(Path.GetFileName(dir), out value)) versions.Add(dir);
            }
            versions.Sort((a, b) => new Version(Path.GetFileName(b)).CompareTo(new Version(Path.GetFileName(a))));
            folders.AddRange(versions);
            folders.Add(root); // Also supports InstallPath already pointing at a version folder.
        } catch (IOException) { } catch (UnauthorizedAccessException) { }
    }
    internal static IEnumerable<string> InstallationFolders() {
        var roots = new List<string>();
        foreach (RegistryKey hive in new[] { Registry.CurrentUser, Registry.LocalMachine })
            foreach (string name in new[] { @"Software\Tencent\Weixin", @"Software\WOW6432Node\Tencent\Weixin" }) {
                try {
                    using (RegistryKey key = hive.OpenSubKey(name)) {
                        string path = key == null ? null : key.GetValue("InstallPath") as string;
                        if (!String.IsNullOrWhiteSpace(path)) roots.Add(path.Trim('"'));
                    }
                } catch (System.Security.SecurityException) { } catch (UnauthorizedAccessException) { }
            }
        roots.Add(@"D:\Program Files (x86)\Tencent\Weixin");
        roots.Add(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles), @"Tencent\Weixin"));
        roots.Add(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86), @"Tencent\Weixin"));
        var folders = new List<string>();
        foreach (string root in roots) AddVersions(folders, root);
        return new HashSet<string>(folders, StringComparer.OrdinalIgnoreCase);
    }
    static IEnumerable<string> PluginFolders() {
        var folders = new List<string>();
        string root = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
            @"Tencent\xwechat\XPlugin\Plugins\WeChatOcr");
        try {
            // Plugin build folders use integer names such as 8096, not System.Version.
            if (Directory.Exists(root)) foreach (string version in Directory.GetDirectories(root))
                folders.Add(Path.Combine(version, "extracted"));
        } catch (IOException) { } catch (UnauthorizedAccessException) { }
        return folders;
    }
}
