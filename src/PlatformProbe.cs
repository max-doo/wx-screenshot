using System;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Runtime.InteropServices;
using System.Text;
using System.Web.Script.Serialization;
using System.Windows.Forms;
using Microsoft.Win32;

// Platform feasibility probe only. There is deliberately no screenshot backend.
internal static class PlatformProbe
{
    const string RunKey = @"Software\Microsoft\Windows\CurrentVersion\Run";
    const string RunName = "WxScreenshotPlatformProbe";
    delegate IntPtr HookProc(int code, IntPtr message, IntPtr data);
    static readonly HookProc PassiveHook = delegate(int c, IntPtr m, IntPtr d) {
        return CallNextHookEx(IntPtr.Zero, c, m, d);
    };
    [DllImport("user32.dll", SetLastError = true)]
    static extern IntPtr SetWindowsHookEx(int id, HookProc proc, IntPtr module, uint thread);
    [DllImport("user32.dll", SetLastError = true)]
    static extern bool UnhookWindowsHookEx(IntPtr hook);
    [DllImport("user32.dll")]
    static extern IntPtr CallNextHookEx(IntPtr hook, int code, IntPtr message, IntPtr data);
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode)]
    static extern IntPtr GetModuleHandle(string module);
    [DllImport("user32.dll", SetLastError = true)]
    static extern bool RegisterHotKey(IntPtr window, int id, uint modifiers, uint key);
    [DllImport("user32.dll", SetLastError = true)]
    static extern bool UnregisterHotKey(IntPtr window, int id);

    static bool WeixinRunning()
    {
        foreach (string name in new [] { "Weixin", "WeChat" })
        {
            Process[] found = Process.GetProcessesByName(name);
            bool active = found.Length > 0;
            foreach (Process p in found) p.Dispose();
            if (active) return true;
        }
        return false;
    }

    static object Hotkey(uint modifiers, uint key, int id)
    {
        bool acquired = RegisterHotKey(IntPtr.Zero, id, modifiers | 0x4000, key);
        int error = acquired ? 0 : Marshal.GetLastWin32Error();
        bool released = !acquired || UnregisterHotKey(IntPtr.Zero, id);
        return new { registered = acquired, win32_error = error, released = released };
    }

    static object StartupRoundtrip()
    {
        // Unique temporary value; never overwrite an existing startup setting.
        string name = RunName + "_Temporary_" + Guid.NewGuid().ToString("N");
        bool written = false, readBack = false, removed = false;
        using (RegistryKey key = Registry.CurrentUser.CreateSubKey(RunKey))
        {
            string value = "\"" + Application.ExecutablePath + "\" --probe";
            try
            {
                key.SetValue(name, value, RegistryValueKind.String);
                written = true;
                readBack = String.Equals(key.GetValue(name) as string, value, StringComparison.Ordinal);
            }
            finally
            {
                key.DeleteValue(name, false);
                removed = key.GetValue(name) == null;
            }
        }
        return new { written = written, read_back = readBack, removed = removed,
                     real_logon_tested = false };
    }

    static void Save(string path, object value)
    {
        Directory.CreateDirectory(Path.GetDirectoryName(Path.GetFullPath(path)));
        File.WriteAllText(path, new JavaScriptSerializer().Serialize(value), new UTF8Encoding(false));
    }

    static void Probe(string output)
    {
        // This hook only forwards input and is removed before the probe returns.
        IntPtr hook = SetWindowsHookEx(13, PassiveHook, GetModuleHandle(null), 0);
        int hookError = hook == IntPtr.Zero ? Marshal.GetLastWin32Error() : 0;
        object spare = null;
        bool removed = false;
        try { spare = Hotkey(1 | 2 | 4, (uint)Keys.F11, 0x6711); }
        finally { if (hook != IntPtr.Zero) removed = UnhookWindowsHookEx(hook); }
        Save(output, new {
            observed_at = DateTimeOffset.Now.ToString("o"),
            weixin_running = WeixinRunning(),
            alt_a = Hotkey(1, (uint)Keys.A, 0x6712),
            passive_hook_installed = hook != IntPtr.Zero, passive_hook_error = hookError,
            spare_hotkey_while_passive_hook_installed = spare, passive_hook_removed = removed,
            startup = StartupRoundtrip(),
            screenshot_invoked = false,
            note = "Alt+A is a candidate default, not a verified current user setting. Error 1409 does not identify the owning app. No input was generated."
        });
    }

    static void Tray(string output, bool smoke)
    {
        var timer = new System.Windows.Forms.Timer { Interval = 3000 };
        using (var menu = new ContextMenuStrip())
        using (var icon = new NotifyIcon())
        {
            menu.Items.Add("可行性探针：未接入截图", null, null).Enabled = false;
            menu.Items.Add(WeixinRunning() ? "微信运行中：应交给微信" : "微信未运行：新版截图入口未验证", null, null).Enabled = false;
            var startup = new ToolStripMenuItem("开机自启");
            using (RegistryKey key = Registry.CurrentUser.OpenSubKey(RunKey))
                startup.Checked = key != null && key.GetValue(RunName) != null;
            startup.Click += delegate {
                try {
                    using (RegistryKey key = Registry.CurrentUser.CreateSubKey(RunKey)) {
                        if (startup.Checked) key.DeleteValue(RunName, false);
                        else key.SetValue(RunName, "\"" + Application.ExecutablePath + "\" --tray");
                        startup.Checked = key.GetValue(RunName) != null;
                    }
                } catch (Exception e) { MessageBox.Show(e.Message, "自启设置未保存"); }
            };
            menu.Items.Add(startup);
            menu.Items.Add("退出", null, delegate { Application.ExitThread(); });
            icon.Icon = SystemIcons.Application;
            icon.Text = "微信截图可行性探针（无截图后端）";
            icon.ContextMenuStrip = menu;
            icon.Visible = true;
            bool created = icon.Visible;
            timer.Tick += delegate { timer.Stop(); Application.ExitThread(); };
            if (smoke) timer.Start();
            Application.Run();
            timer.Dispose();
            icon.Visible = false;
            Save(output, new { observed_at = DateTimeOffset.Now.ToString("o"),
                 notify_icon_created = created, menu_items = menu.Items.Count,
                 startup_item_exists = true, auto_exit_seconds = smoke ? 3 : 0,
                 visual_review = false, screenshot_backend = false });
        }
    }

    [STAThread]
    static int Main(string[] args)
    {
        string mode = args.Length > 0 ? args[0] : "--probe";
        string output = args.Length > 1 ? args[1] : Path.Combine(AppDomain.CurrentDomain.BaseDirectory,
            mode == "--tray-smoke" ? "tray-smoke.json" : "platform-probe.json");
        try {
            Application.EnableVisualStyles();
            if (mode == "--tray-smoke" || mode == "--tray") Tray(output, mode == "--tray-smoke");
            else if (mode == "--probe") Probe(output);
            else throw new ArgumentException("Use --probe, --tray, or --tray-smoke [output.json]");
            return 0;
        } catch (Exception e) { Save(output, new { error = e.ToString() }); return 1; }
    }
}
