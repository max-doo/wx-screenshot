using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Threading;
using System.Windows.Forms;
using System.Web.Script.Serialization;
class CheckOcrIntegration {
    [DllImport("user32.dll")] static extern IntPtr GetForegroundWindow();
    static Button Again(Control parent) {
        foreach (Control child in parent.Controls) {
            if (child is Button && child.Text == "重新截图") return (Button)child;
            Button found = Again(child); if (found != null) return found;
        }
        return null;
    }
    static Form Result() {
        foreach (Form form in Application.OpenForms)
            if (form.GetType().Name == "OcrResultWindow") return form;
        return null;
    }
    [STAThread] static int Main(string[] args) {
        if (args.Length == 2 && args[0] == "--hold-source") {
            Console.WriteLine("ocr_image=" + args[1]); Console.Out.Flush();
            Thread.Sleep(750); return 0;
        }
        bool oldTempLayout = args.Length > 0 && args[0] == "--old-temp";
        bool firstOnly = args.Length > 0 && args[0] == "--first-only";
        bool handoffRace = args.Length > 0 && args[0] == "--handoff-race";
        string root = @"D:\Project\wx-screenshot";
        var asm = Assembly.LoadFrom(Path.Combine(root, @"dist\WxScreenshot\WxScreenshot.exe"));
        var type = asm.GetType("OcrJob");
        var cancelJob = Activator.CreateInstance(type, true);
        Exception canceled = null;
        var worker = new Thread(delegate() {
            try { type.GetMethod("Recognize", BindingFlags.Instance | BindingFlags.NonPublic).Invoke(cancelJob,
                new object[] { Path.Combine(root, @"artifacts\ocr\synthetic.png") }); }
            catch (TargetInvocationException error) { canceled = error.InnerException; }
        });
        bool childSeen = false, joined = false;
        // First-call checks must not warm up the OCR plugin through the
        // cancellation test before exercising the user's first selection.
        if (!firstOnly && !handoffRace) {
            worker.Start();
            for (int i = 0; i < 500 && worker.IsAlive; ++i) {
                Process[] children = Process.GetProcessesByName("WxOcrWorker");
                childSeen |= children.Length > 0; foreach (Process p in children) p.Dispose();
                if (childSeen) break; Thread.Sleep(10);
            }
            ((IDisposable)cancelJob).Dispose(); joined = worker.Join(5000);
        }
        else ((IDisposable)cancelJob).Dispose();
        Application.EnableVisualStyles();
        var appType = asm.GetType("ScreenshotApp");
        var app = (ApplicationContext)Activator.CreateInstance(appType, BindingFlags.Instance | BindingFlags.NonPublic,
            null, new object[] { null, false }, null);
        // Use the production environment and output receiver. Never copy or
        // rename the exported image before passing it to the application.
        ((System.Windows.Forms.Timer)appType.GetField("timer", BindingFlags.Instance | BindingFlags.NonPublic).GetValue(app)).Stop();
        string dll = (string)appType.GetMethod("FindDll", BindingFlags.Static | BindingFlags.NonPublic).Invoke(null, null);
        var info = (ProcessStartInfo)appType.GetMethod("CreateHostStartInfo", BindingFlags.Static | BindingFlags.NonPublic)
            .Invoke(null, new object[] { "\"" + dll + "\" feature-basic-defaults 1 ocr" });
        if (handoffRace) {
            // An owned test producer publishes the image, then deliberately
            // stays alive to expose the output-versus-process-exit race.
            string raceImage = Path.Combine(info.EnvironmentVariables["TEMP"], "handoff-" + Guid.NewGuid().ToString("N") + ".png");
            File.Copy(Path.Combine(root, @"artifacts\ocr\synthetic.png"), raceImage);
            info.FileName = Application.ExecutablePath;
            info.Arguments = "--hold-source \"" + raceImage + "\"";
        }
        if (oldTempLayout) {
            string tmp = Path.Combine(info.WorkingDirectory, "tmp"); Directory.CreateDirectory(tmp);
            info.EnvironmentVariables["TMP"] = tmp;
        }
        string nativePath = null;
        bool imageExistedAtHandoff = false, buttonEnabled = false, signalDispatched = false;
        MethodInfo receiver = appType.GetMethod("HandleHostOutput", BindingFlags.Instance | BindingFlags.NonPublic);
        var native = new Process { StartInfo = info };
        native.OutputDataReceived += delegate(object sender, DataReceivedEventArgs message) {
            string line = message.Data;
            if (line == null) return;
            if (line.Contains("ocr_toolbar_button_present=1 disabled=0")) buttonEnabled = true;
            if (line == "ocr_toolbar_signal_dispatched=1") signalDispatched = true;
            if (line.StartsWith("ocr_image=")) { nativePath = line.Substring(10); imageExistedAtHandoff = File.Exists(nativePath); }
            receiver.Invoke(app, new object[] { line, native });
        };
        native.ErrorDataReceived += delegate { };
        native.Start(); native.BeginOutputReadLine(); native.BeginErrorReadLine();
        if (handoffRace) ((System.Windows.Forms.Timer)appType.GetField("timer", BindingFlags.Instance | BindingFlags.NonPublic).GetValue(app)).Start();
        bool windowSeen = false, completed = false, sourceExitedBeforeWindow = false, foregroundOnFirstShow = false,
            outputReceivedWhileSourceAlive = false;
        var deadline = DateTime.UtcNow.AddSeconds(15);
        while (DateTime.UtcNow < deadline && !completed) {
            Application.DoEvents();
            if (nativePath != null && !native.HasExited) outputReceivedWhileSourceAlive = true;
            foreach (Form form in Application.OpenForms) {
                if (form.GetType().Name != "OcrResultWindow") continue;
                if (!windowSeen) {
                    sourceExitedBeforeWindow = native.HasExited;
                    foregroundOnFirstShow = GetForegroundWindow() == form.Handle;
                    windowSeen = true;
                }
                var text = (TextBox)form.GetType().GetField("text", BindingFlags.Instance | BindingFlags.NonPublic).GetValue(form);
                completed = !text.ReadOnly;
            }
            if (oldTempLayout && nativePath != null && native.HasExited) { Application.DoEvents(); break; }
            Thread.Sleep(10);
        }
        if (!native.WaitForExit(3000)) native.Kill();
        native.WaitForExit(); int nativeExit = native.ExitCode; native.Dispose();
        bool completedClosed = false, requestDeferred = false, completedRequested = false,
            runningSeen = false, runningClosed = false, runningRequested = false, canceledImageDeleted = false,
            recaptureStarted = false, noResultDuringCapture = false, prewarmedBeforeRetake = false, noEarlyCapture = true;
        long retakeSignalMs = -1;
        if (!oldTempLayout && !firstOnly && !handoffRace && completed) {
            var appTimer = (System.Windows.Forms.Timer)appType.GetField("timer", BindingFlags.Instance | BindingFlags.NonPublic).GetValue(app);
            FieldInfo ready = appType.GetField("hostReady", BindingFlags.Instance | BindingFlags.NonPublic);
            // Exercise the fastest path: the native host is already waiting
            // while the OCR result is still visible.
            appTimer.Start(); deadline = DateTime.UtcNow.AddSeconds(5);
            while (DateTime.UtcNow < deadline && !(bool)ready.GetValue(app)) { Application.DoEvents(); Thread.Sleep(5); }
            prewarmedBeforeRetake = (bool)ready.GetValue(app); appTimer.Stop();
            FieldInfo pending = appType.GetField("pending", BindingFlags.Instance | BindingFlags.NonPublic);
            Form resultForm = Result();
            Again(resultForm).PerformClick();
            completedClosed = resultForm.IsDisposed && !resultForm.Visible && Result() == null;
            requestDeferred = !(bool)pending.GetValue(app);
            Application.DoEvents(); completedRequested = (bool)pending.GetValue(app);
            pending.SetValue(app, false);

            string busyImage = Path.Combine(info.EnvironmentVariables["TEMP"], "retake-" + Guid.NewGuid().ToString("N") + ".png");
            File.Copy(Path.Combine(root, @"artifacts\ocr\synthetic.png"), busyImage);
            appType.GetMethod("OpenOcr", BindingFlags.Instance | BindingFlags.NonPublic).Invoke(app, new object[] { busyImage });
            resultForm = Result();
            deadline = DateTime.UtcNow.AddSeconds(5);
            while (DateTime.UtcNow < deadline && !runningSeen) {
                Application.DoEvents();
                Process[] children = Process.GetProcessesByName("WxOcrWorker");
                var textBox = (TextBox)resultForm.GetType().GetField("text", BindingFlags.Instance | BindingFlags.NonPublic).GetValue(resultForm);
                runningSeen = children.Length > 0 && textBox.ReadOnly;
                foreach (Process p in children) p.Dispose();
                if (!runningSeen) Thread.Sleep(5);
            }
            var retakeClock = Stopwatch.StartNew();
            Again(resultForm).PerformClick();
            runningClosed = resultForm.IsDisposed && !resultForm.Visible && Result() == null;
            Application.DoEvents(); runningRequested = (bool)pending.GetValue(app);
            MethodInfo tick = appType.GetMethod("Tick", BindingFlags.Instance | BindingFlags.NonPublic);
            FieldInfo active = appType.GetField("captureActive", BindingFlags.Instance | BindingFlags.NonPublic);
            appType.GetMethod("RequestScreenshot", BindingFlags.Instance | BindingFlags.NonPublic).Invoke(app, new object[] { false });
            while (retakeClock.ElapsedMilliseconds < 300) {
                tick.Invoke(app, null); Application.DoEvents();
                if ((bool)active.GetValue(app)) noEarlyCapture = false;
                Thread.Sleep(5);
            }
            deadline = DateTime.UtcNow.AddSeconds(5);
            while (DateTime.UtcNow < deadline && File.Exists(busyImage)) { Application.DoEvents(); Thread.Sleep(10); }
            canceledImageDeleted = !File.Exists(busyImage);

            string logPath = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), @"WxScreenshot\app.log");
            int logOffset = File.ReadAllText(logPath).Length;
            appTimer.Start();
            deadline = DateTime.UtcNow.AddSeconds(10);
            while (DateTime.UtcNow < deadline && !recaptureStarted) {
                Application.DoEvents();
                string log = File.ReadAllText(logPath);
                recaptureStarted = log.Length > logOffset && log.Substring(logOffset).Contains("capture_started request_ms=");
                if (log.Length > logOffset) {
                    var signal = System.Text.RegularExpressions.Regex.Match(log.Substring(logOffset), @"capture_signal request_ms=(\d+)");
                    if (signal.Success) retakeSignalMs = Int64.Parse(signal.Groups[1].Value);
                }
                if (!recaptureStarted) Thread.Sleep(10);
            }
            noResultDuringCapture = recaptureStarted && Result() == null;
        }
        app.ExitThread(); app.Dispose(); Thread.Sleep(200);
        int remaining = 0;
        foreach (string name in new[] { "WxOcr", "WxOcrWorker", "WxScreenshotHost" }) {
            Process[] found = Process.GetProcessesByName(name); remaining += found.Length;
            foreach (Process p in found) p.Dispose();
        }
        var result = new { cancel_child_observed = childSeen, cancellation_completed = joined && canceled is OperationCanceledException,
            native_selection_result_window = windowSeen, native_selection_recognition_completed = completed,
            temporary_image_deleted = nativePath != null && !File.Exists(nativePath), remaining_owned_workers = remaining,
            host_exit = nativeExit, exported_image_existed_at_handoff = imageExistedAtHandoff,
            ocr_button_enabled = buttonEnabled, ocr_button_signal_dispatched = signalDispatched,
            temp_equals_tmp = info.EnvironmentVariables["TEMP"] == info.EnvironmentVariables["TMP"],
            completed_result_closed_on_retake = completedClosed, retake_request_deferred_until_close = requestDeferred,
            completed_result_requested_retake = completedRequested, running_ocr_observed = runningSeen,
            running_result_closed_on_retake = runningClosed, running_result_requested_retake = runningRequested,
            canceled_retake_image_deleted = canceledImageDeleted, native_recapture_started = recaptureStarted,
            no_ocr_result_window_during_recapture = noResultDuringCapture,
            host_prewarmed_while_result_visible = prewarmedBeforeRetake, no_capture_in_first_300ms = noEarlyCapture,
            retake_signal_request_ms = retakeSignalMs,
            first_call_only = firstOnly, ocr_warmup_performed = !firstOnly && !handoffRace,
            source_exited_before_result_window = sourceExitedBeforeWindow,
            result_foreground_on_first_show = foregroundOnFirstShow,
            delayed_source_exit_test = handoffRace, output_received_while_source_alive = outputReceivedWhileSourceAlive,
            old_temp_layout = oldTempLayout, image_copied_before_handoff = false, input_generated = false };
        string output = oldTempLayout ? @"artifacts\app\ocr-handoff-before.json" : firstOnly ?
            @"artifacts\app\ocr-first-call-" + args[1] + ".json" : handoffRace ? @"artifacts\app\ocr-handoff-exit-race.json" : @"artifacts\app\ocr-retake-integration.json";
        File.WriteAllText(Path.Combine(root, output), new JavaScriptSerializer().Serialize(result));
        if (oldTempLayout) { if (nativePath != null) File.Delete(nativePath); return imageExistedAtHandoff && !windowSeen && nativeExit == 0 ? 0 : 1; }
        if (handoffRace) return outputReceivedWhileSourceAlive && sourceExitedBeforeWindow && completed && remaining == 0 &&
            nativeExit == 0 && nativePath != null && !File.Exists(nativePath) ? 0 : 1;
        if (firstOnly) return buttonEnabled && signalDispatched && imageExistedAtHandoff && completed && sourceExitedBeforeWindow &&
            foregroundOnFirstShow && remaining == 0 && nativeExit == 0 && nativePath != null && !File.Exists(nativePath) ? 0 : 1;
        return childSeen && joined && canceled is OperationCanceledException && buttonEnabled && signalDispatched && imageExistedAtHandoff &&
            completed && completedClosed && requestDeferred && completedRequested && runningSeen && runningClosed && runningRequested &&
            canceledImageDeleted && recaptureStarted && noResultDuringCapture && prewarmedBeforeRetake && noEarlyCapture && retakeSignalMs >= 350 &&
            remaining == 0 && nativeExit == 0 && nativePath != null && !File.Exists(nativePath) ? 0 : 1;
    }
}
