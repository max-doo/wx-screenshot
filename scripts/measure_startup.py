"""Measure our native host using its own events; no keyboard/mouse automation."""
import argparse
import ctypes
from ctypes import wintypes as w
import json
import os
from pathlib import Path
import queue
import subprocess
import threading
import time
import uuid

import psutil

ROOT = Path(__file__).resolve().parents[1]
DLL = Path(r'D:\Program Files (x86)\Tencent\Weixin\4.1.15.53\Weixin.dll')
k = ctypes.WinDLL('kernel32', use_last_error=True)
k.CreateEventW.argtypes = [w.LPVOID, w.BOOL, w.BOOL, w.LPCWSTR]
k.CreateEventW.restype = w.HANDLE
k.SetEvent.argtypes = [w.HANDLE]
k.CloseHandle.argtypes = [w.HANDLE]


def measure(host, standby):
    mode = 'standby-basic' if standby else 'interactive-basic'
    stop_name, start_name = ['Local\\WxScreenshot.Bench.' + uuid.uuid4().hex for _ in range(2)]
    stop = k.CreateEventW(None, True, False, stop_name)
    start = k.CreateEventW(None, False, False, start_name)
    if not stop or not start:
        raise ctypes.WinError(ctypes.get_last_error())
    work = ROOT / 'artifacts/app/benchmark-work'
    work.mkdir(parents=True, exist_ok=True)
    env = os.environ.copy()
    for name in ('APPDATA', 'LOCALAPPDATA', 'TEMP', 'TMP'):
        path = work / name.lower()
        path.mkdir(exist_ok=True)
        env[name] = str(path)
    launched = time.perf_counter()
    requested = launched if not standby else None
    events = queue.Queue()
    lines = []
    proc = subprocess.Popen([str(host), str(DLL), mode, '0', stop_name, start_name],
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                            cwd=work, env=env, creationflags=subprocess.CREATE_NO_WINDOW)

    def collect():
        for raw in proc.stdout:
            text = raw.decode('utf-8', errors='replace').strip()
            if text:
                lines.append(text)
                events.put((time.perf_counter(), text))
        events.put((time.perf_counter(), 'EOF'))

    reader = threading.Thread(target=collect, daemon=True)
    reader.start()
    result = {'mode': mode, 'keyboard_input_generated': False, 'visual_review': False}
    try:
        deadline = launched + 12
        while time.perf_counter() < deadline:
            observed, text = events.get(timeout=max(0.01, deadline - time.perf_counter()))
            if text == 'stage=worker-ready':
                result['prepare_ms'] = round((observed - launched) * 1000, 1)
                result['standby_working_set_bytes'] = psutil.Process(proc.pid).memory_info().rss
                # A short idle period also checks that standby does not capture.
                time.sleep(0.2)
                requested = time.perf_counter()
                k.SetEvent(start)
            if text == 'stage=start-returned':
                result['request_to_start_return_ms'] = round((observed - requested) * 1000, 1)
            if text == 'visible_own_window_count=1':
                result['request_to_window_evidence_ms'] = round((observed - requested) * 1000, 1)
                break
            if text == 'EOF':
                raise RuntimeError('Host exited before producing screenshot evidence')
        else:
            raise TimeoutError('Host did not start a screenshot')
    finally:
        k.SetEvent(stop)
        try:
            proc.wait(timeout=5)
        except subprocess.TimeoutExpired:
            proc.kill()
            proc.wait()
        reader.join(timeout=2)
        k.CloseHandle(start)
        k.CloseHandle(stop)
    result.update(exit_code=proc.returncode, stdout='\n'.join(lines))
    if proc.returncode or (standby and 'standby_visible_windows=0 standby_screenshot_constructed=0' not in result['stdout']):
        raise RuntimeError(json.dumps(result, ensure_ascii=False))
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--samples', type=int, default=3, choices=range(1, 6))
    args = parser.parse_args()
    if any((p.info['name'] or '').lower() in ('weixin.exe', 'wechat.exe', 'wxscreenshothost.exe')
           for p in psutil.process_iter(['name'])):
        raise RuntimeError('Exit Weixin and our tray app before this isolated benchmark')
    results = [measure(ROOT / 'artifacts/app/cold/WxScreenshotHost.exe', False)]
    results += [measure(ROOT / 'dist/WxScreenshot/WxScreenshotHost.exe', True) for _ in range(args.samples)]
    output = ROOT / 'artifacts/app/startup-performance.json'
    output.write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding='utf-8')
    print(json.dumps([{k: v for k, v in row.items() if k != 'stdout'} for row in results], indent=2))


if __name__ == '__main__':
    main()
