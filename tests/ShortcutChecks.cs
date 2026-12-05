using System;
using System.Runtime.InteropServices;

internal static class ShortcutChecks
{
    [StructLayout(LayoutKind.Sequential)]
    struct RegisteredDevice {
        internal ushort Page, Usage;
        internal uint Flags;
        internal IntPtr Target;
    }
    [DllImport("user32.dll")]
    static extern uint GetRegisteredRawInputDevices([Out] RegisteredDevice[] devices, ref uint count, uint size);
    static void Require(bool value, string name) {
        if (!value) throw new Exception(name);
    }
    static bool KeyboardRegistered() {
        uint count = 0, size = (uint)Marshal.SizeOf(typeof(RegisteredDevice));
        GetRegisteredRawInputDevices(null, ref count, size);
        if (count == 0) return false;
        var devices = new RegisteredDevice[count];
        Require(GetRegisteredRawInputDevices(devices, ref count, size) != uint.MaxValue, "read registrations");
        foreach (var device in devices)
            if (device.Page == 1 && device.Usage == 6 && (device.Flags & 0x100) != 0 && device.Target != IntPtr.Zero) return true;
        return false;
    }
    static bool Key(HotkeyState state, int key, int scan, int flags, Hotkey shortcut) {
        return KeyboardListener.UpdatePacket(state, new KeyboardListener.RawKeyboardPacket {
            Type = 1, VKey = (ushort)key, MakeCode = (ushort)scan, Flags = (ushort)flags
        }, shortcut);
    }
    static int Main() {
        try { Run(); return 0; }
        catch (Exception error) { Console.Error.WriteLine("FAIL: " + error.Message); return 1; }
    }
    static void Run() {
        var state = new HotkeyState(); var shortcut = new Hotkey(1, 65);
        Require(Marshal.SizeOf(typeof(KeyboardListener.RawKeyboardPacket)) == 40, "x64 packet layout");
        for (int attempt = 0; attempt < 100; ++attempt) {
            Key(state, 0x12, 0x38, 0, shortcut);
            Require(Key(state, 65, 0x1e, 0, shortcut), "repeat capture " + attempt);
            Require(!Key(state, 65, 0x1e, 0, shortcut), "held key repeat");
            Key(state, 65, 0x1e, 1, shortcut); Key(state, 0x12, 0x38, 1, shortcut);
        }
        Key(state, 0x12, 0x38, 0, shortcut); Key(state, 65, 0x1e, 0, shortcut);
        Key(state, 0x11, 0x1d, 0, shortcut); // Simulate missed releases across a desktop switch.
        state.ReleaseMissing(key => false);
        Key(state, 0x12, 0x38, 0, shortcut);
        Require(Key(state, 65, 0x1e, 0, shortcut), "recover missed release");
        Key(state, 65, 0x1e, 1, shortcut);
        Key(state, 0x12, 0x38, 2, shortcut); Key(state, 0x12, 0x38, 1, shortcut);
        Require(Key(state, 65, 0x1e, 0, shortcut), "right Alt stays pressed");
        state = new HotkeyState();
        Key(state, 0x11, 0x1d, 2, shortcut); Key(state, 0x12, 0x38, 0, shortcut);
        Require(!Key(state, 65, 0x1e, 0, shortcut), "extra Ctrl rejected");
        Key(state, 65, 0x1e, 1, shortcut);
        Require(Key(state, 65, 0x1e, 0, new Hotkey(3, 65)), "custom Ctrl+Alt+A");
        Require(!KeyboardRegistered(), "initial registration absent");
        for (int attempt = 0; attempt < 10; ++attempt) {
            using (var listener = new KeyboardListener(shortcut, delegate { })) {
                Require(listener.Installed && KeyboardRegistered(), "background registration " + attempt);
            }
            Require(!KeyboardRegistered(), "registration cleaned up " + attempt);
        }
        Console.WriteLine("PASS: 100 capture key sequences, repeat suppression, missed-release recovery, modifiers, 10 real Raw Input registration/disposal cycles. No input generated.");
    }
}
