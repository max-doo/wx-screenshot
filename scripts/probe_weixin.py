"""Read-only audit of the installed Windows Weixin screenshot entry points.

Requires pefile and psutil. Does not load/execute Tencent DLLs or read chat data.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import winreg
from datetime import datetime

import pefile
import psutil


def install_path():
    with winreg.OpenKey(winreg.HKEY_CURRENT_USER, r"Software\Tencent\Weixin") as key:
        return Path(winreg.QueryValueEx(key, "InstallPath")[0])


def audit(root):
    files = []
    signals = []
    screenshot = re.compile(r"screenshot|screenshoter|prscrn|weshot|capture.?screen", re.I)
    for path in sorted(root.rglob("*")):
        if path.suffix.lower() not in (".exe", ".dll"):
            continue
        pe = pefile.PE(str(path), fast_load=True)
        pe.parse_data_directories(directories=[0, 1])
        exports = [s.name.decode("ascii", errors="replace") if s.name else "#" + str(s.ordinal)
                   for s in getattr(getattr(pe, "DIRECTORY_ENTRY_EXPORT", None), "symbols", [])]
        files.append({
            "path": str(path), "bytes": path.stat().st_size,
            "machine": hex(pe.FILE_HEADER.Machine), "export_count": len(exports),
            "screenshot_named_exports": [s for s in exports if screenshot.search(s)],
            "imports": [s.dll.decode("ascii", errors="replace")
                        for s in getattr(pe, "DIRECTORY_ENTRY_IMPORT", [])],
        })
        if path.name.lower() == "weixin.dll":
            data = path.read_bytes()
            strings = set(m.group().decode("ascii", errors="replace")
                          for m in re.finditer(rb"[ -~]{6,250}", data))
            signals.append({
                "path": str(path), "sha256": hashlib.sha256(data).hexdigest(),
                "all_exports": exports,
                "screenshot_strings": sorted(s for s in strings if screenshot.search(s)),
                "shortcut_key_symbol_found": "gScreenshotShortcutKey" in strings,
                "note": "Strings indicate components only; they do not establish callable ABI or initialization requirements.",
            })
        pe.close()
    processes = []
    for proc in psutil.process_iter(["pid", "name", "exe"]):
        try:
            if (proc.info["name"] or "").lower() in ("weixin.exe", "wechat.exe"):
                processes.append(proc.info)
        except (psutil.AccessDenied, psutil.NoSuchProcess):
            pass
    return {
        "observed_at": datetime.now().astimezone().isoformat(),
        "installation": str(root), "files": files,
        "legacy_prscrn_found": any(Path(f["path"]).name.lower() == "prscrn.dll" for f in files),
        "core_signals": signals, "wechat_processes": processes,
        "scope": "Installed executable files only; no process memory, account data, UI, DLL execution or client modification.",
        "interpretation": "No named screenshot export means the old direct-export route is unavailable here. It does not prove that reverse engineering a private entry point is impossible.",
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", type=Path)
    parser.add_argument("--output", type=Path, default=Path("artifacts/weixin-audit.json"))
    args = parser.parse_args()
    result = audit(args.root or install_path())
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps({"report": str(args.output.resolve()), "files": len(result["files"]),
                      "prscrn_found": result["legacy_prscrn_found"],
                      "screenshot_named_exports": sum(len(f["screenshot_named_exports"]) for f in result["files"]),
                      "main_process_count": len(result["wechat_processes"])}, ensure_ascii=False))
