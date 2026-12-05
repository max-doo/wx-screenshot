using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Web.Script.Serialization;

// Read-only checks against installed candidates. No component copies or input.
internal static class CompatibilityChecks
{
    static readonly List<string> passed = new List<string>();
    static void Check(bool value, string name) {
        if (!value) throw new Exception(name);
        passed.Add(name); Console.WriteLine("PASS " + name);
    }
    static bool Rejects(Action action) {
        try { action(); return false; } catch (IOException) { return true; }
    }
    static void VerifyHost(string host, string dll, int expected) {
        var info = new ProcessStartInfo(host, "\"" + dll + "\" verify-basic 1") {
            UseShellExecute = false, CreateNoWindow = true, RedirectStandardOutput = true, RedirectStandardError = true
        };
        using (var process = Process.Start(info)) {
            string output = process.StandardOutput.ReadToEnd() + process.StandardError.ReadToEnd();
            process.WaitForExit();
            Check(process.ExitCode == expected && !output.Contains("stage=load-library"), "native guard exit=" + expected);
        }
    }
    static int Main(string[] args) {
        var none = new string[0];
        string oldCore = args[0], newCore = args[1], plugin = args[2], host = args[3], report = args[4];
        string installed = Path.Combine(oldCore, "Weixin.dll");
        long size = new FileInfo(installed).Length;
        DateTime modified = File.GetLastWriteTimeUtc(installed);
        try {
            Check(CompatibleRuntime.FindCapture(new[] { newCore, oldCore }) == installed, "newer unknown build does not hide compatible installed core");
            Check(CompatibleRuntime.FindCapture(new[] { oldCore }) == installed, "returns original installed DLL path");
            Check(Rejects(() => CompatibleRuntime.FindCapture(new[] { newCore })), "unknown-only core rejected");
            Check(Rejects(() => CompatibleRuntime.FindCapture(none)), "no source means unavailable without retained copy");
            Check(CompatibleRuntime.FindCapture(new[] { Path.Combine(oldCore, "missing"), oldCore }) == installed, "missing candidate skipped");
            var ocr = CompatibleRuntime.FindOcr(new[] { newCore, oldCore }, new[] { plugin });
            Check(ocr.Plugin == Path.Combine(plugin, "wxocr.dll"), "OCR uses original installed plugin");
            Check(ocr.BridgeFolder == newCore, "unchanged bridge selected directly from newer installation");
            Check(Rejects(() => CompatibleRuntime.FindOcr(none, new[] { plugin })), "missing bridge disables OCR");
            Check(Rejects(() => CompatibleRuntime.FindOcr(new[] { newCore }, none)), "missing plugin disables OCR");
            Check(CompatibleRuntime.FindCapture(new[] { oldCore }) == installed, "OCR failure does not disable basic capture");
            Check(CompatibleRuntime.FindOcr(new[] { newCore }, new[] { oldCore, plugin }).Plugin == ocr.Plugin, "invalid plugin candidate skipped and OCR independent of screenshot core");
            VerifyHost(host, installed, 0);
            VerifyHost(host, Path.Combine(newCore, "Weixin.dll"), 10);
            Check(new FileInfo(installed).Length == size && File.GetLastWriteTimeUtc(installed) == modified, "installation unchanged");
            File.WriteAllText(report, new JavaScriptSerializer().Serialize(new {
                passed = true, checks = passed, capture_dll = installed, ocr_dll = ocr.Plugin,
                bridge_directory = ocr.BridgeFolder, component_files_copied = false, dll_executed = false
            }));
            return 0;
        } catch (Exception error) {
            File.WriteAllText(report, new JavaScriptSerializer().Serialize(new { passed = false, checks = passed, error = error.ToString() }));
            Console.Error.WriteLine(error); return 1;
        }
    }
}
