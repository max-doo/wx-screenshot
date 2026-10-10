using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Threading;
using System.Windows.Forms;
using System.Web.Script.Serialization;
class CheckOcrRetake {
    [DllImport("user32.dll")] static extern bool IsWindow(IntPtr handle);
    static Button FindAgain(Control parent) {
        foreach (Control child in parent.Controls) {
            if (child is Button && child.Text == "重新截图") return (Button)child;
            Button nested = FindAgain(child); if (nested != null) return nested;
        }
        return null;
    }
    [STAThread] static int Main(string[] args) {
        string root = @"D:\Project\wx-screenshot";
        Application.EnableVisualStyles();
        var asm = Assembly.LoadFrom(Path.Combine(root, @"dist\WxScreenshot\WxScreenshot.exe"));
        var type = asm.GetType("OcrResultWindow");
        Form result = null; IntPtr handle = IntPtr.Zero;
        bool callbackCalled = false, closedBeforeCallback = false, hiddenBeforeCallback = false, hwndGoneBeforeCallback = false;
        Action callback = delegate {
            callbackCalled = true; closedBeforeCallback = result.IsDisposed;
            hiddenBeforeCallback = !result.Visible; hwndGoneBeforeCallback = !IsWindow(handle);
        };
        result = (Form)Activator.CreateInstance(type, BindingFlags.Instance | BindingFlags.NonPublic,
            null, new object[] { null, callback }, null);
        type.GetMethod("SetResult", BindingFlags.Instance | BindingFlags.NonPublic).Invoke(result, new object[] { "重新截图关闭流程验证" });
        result.Show(); Application.DoEvents(); handle = result.Handle;
        FindAgain(result).PerformClick(); Application.DoEvents();
        var record = new { callback_called = callbackCalled, disposed_before_callback = closedBeforeCallback,
            hidden_before_callback = hiddenBeforeCallback, hwnd_gone_before_callback = hwndGoneBeforeCallback,
            input_generated = false, visual_review = false };
        File.WriteAllText(Path.Combine(root, "artifacts\\app\\ocr-retake-" + args[0] + ".json"), new JavaScriptSerializer().Serialize(record));
        result.Dispose(); return callbackCalled && closedBeforeCallback && hiddenBeforeCallback && hwndGoneBeforeCallback ? 0 : 1;
    }
}
