"""Run our own bounded, hash-locked screenshot host; never attach to Weixin."""
import argparse
from datetime import datetime
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time
import psutil

ROOT = Path(__file__).resolve().parents[1]
INSTALL = Path(r'D:\Program Files (x86)\Tencent\Weixin')
SUPPORTED_VERSION = '4.1.15.53'
EXPECTED = '88eabf78f961e0abe26b397521b05f4ba6cd752727fb9db74a2b3f660b0400f2'


def weixin_pids():
    return sorted(p.info['pid'] for p in psutil.process_iter(['pid', 'name'])
                  if (p.info['name'] or '').lower() in ('weixin.exe', 'wechat.exe'))


def installed_dll():
    candidates = [p for p in INSTALL.glob('*/Weixin.dll')
                  if re.fullmatch(r'\d+(?:\.\d+){3}', p.parent.name)]
    if not candidates:
        raise RuntimeError(f'找不到微信核心组件：{INSTALL}。请检查微信安装位置。')
    return max(candidates, key=lambda p: tuple(map(int, p.parent.name.split('.'))))


def clipboard_image_evidence():
    """Read only bitmap metadata after this host has copied an image and exited."""
    import ctypes
    from ctypes import wintypes as w
    u = ctypes.WinDLL('user32', use_last_error=True)
    k = ctypes.WinDLL('kernel32', use_last_error=True)
    g = ctypes.WinDLL('gdi32', use_last_error=True)
    u.GetClipboardData.argtypes = [w.UINT]
    u.GetClipboardData.restype = w.HANDLE
    k.GlobalLock.argtypes = [w.HGLOBAL]
    k.GlobalLock.restype = w.LPVOID
    k.GlobalUnlock.argtypes = [w.HGLOBAL]
    k.GlobalSize.argtypes = [w.HGLOBAL]
    k.GlobalSize.restype = ctypes.c_size_t
    u.GetDC.argtypes = [w.HWND]
    u.GetDC.restype = w.HDC
    u.ReleaseDC.argtypes = [w.HWND, w.HDC]
    g.GetDIBits.argtypes = [w.HDC, w.HBITMAP, w.UINT, w.UINT, w.LPVOID, w.LPVOID, w.UINT]
    g.GetDIBits.restype = ctypes.c_int
    result = {'sequence': u.GetClipboardSequenceNumber(), 'bitmap_available': bool(u.IsClipboardFormatAvailable(2))}
    # Clipboard history/watchers may briefly hold the clipboard immediately
    # after our host exits. Retry the read; never replace another app's data.
    for attempt in range(10):
        if u.OpenClipboard(None):
            break
        time.sleep(0.05)
    else:
        return dict(result, error='Clipboard is busy', win32_error=ctypes.get_last_error())
    try:
        handle = u.GetClipboardData(17)  # CF_DIBV5, image data rather than an advertised format.
        pointer = k.GlobalLock(handle) if handle else None
        if pointer:
            try:
                header = (ctypes.c_int32 * 3).from_address(pointer)
                result.update(header_size=header[0], width=header[1], height=abs(header[2]),
                              allocated_bytes=k.GlobalSize(handle))
            finally:
                k.GlobalUnlock(handle)
        else:
            result['error'] = 'Clipboard image could not be read after host exit'
        # Ask Windows to read the actual clipboard HBITMAP, not just its header.
        # This exercises the system bitmap consumer without automating another app.
        width, height = result.get('width', 0), result.get('height', 0)
        if 0 < width <= 32768 and 0 < height <= 32768 and width * height <= 100_000_000:
            import struct
            info = ctypes.create_string_buffer(40)
            struct.pack_into('<IiiHHIIiiII', info, 0, 40, width, height, 1, 32, 0, width * height * 4, 0, 0, 0, 0)
            pixels = ctypes.create_string_buffer(width * height * 4)
            bitmap = u.GetClipboardData(2)
            dc = u.GetDC(None)
            try:
                result['windows_bitmap_read_rows'] = g.GetDIBits(dc, bitmap, 0, height, pixels, info, 0) if bitmap and dc else 0
            finally:
                if dc:
                    u.ReleaseDC(None, dc)
    finally:
        u.CloseClipboard()
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('mode', choices=['load', 'qapp', 'construct', 'start', 'construct-defaults', 'start-defaults', 'select-defaults', 'copy-defaults', 'edit-defaults', 'feature-defaults', 'copy-basic-defaults', 'edit-basic-defaults', 'feature-basic-defaults'])
    parser.add_argument('--feature', choices=['ocr', 'long', 'save', 'pin', 'translate', 'ai', 'aimosaic', 'qrcode', 'cancel'], default='')
    parser.add_argument('--tool', choices=['rectangle', 'ellipse', 'arrow', 'pen', 'mosaic', 'text', 'undo'], default='rectangle')
    parser.add_argument('--hold-seconds', type=int, default=2, choices=range(1, 61), metavar='1..60')
    parser.add_argument('--require-client-closed', action='store_true')
    parser.add_argument('--dll', type=Path, help='Override the discovered DLL; the same hash check always applies.')
    parser.add_argument('--host', type=Path, help='Use a different build of our host, with the same DLL hash guard.')
    args = parser.parse_args()
    before = weixin_pids()
    result = {'exit_code': 2, 'stdout': '', 'stderr': '', 'timeout': False,
              'mode': args.mode, 'feature': args.feature, 'tool': args.tool, 'hold_seconds': args.hold_seconds,
              'observed_at': datetime.now().astimezone().isoformat(),
              'supported_version': SUPPORTED_VERSION, 'weixin_pids_before': before}
    try:
        dll = args.dll or installed_dll()
        result['dll_path'] = str(dll)
        if not dll.is_file():
            raise RuntimeError(f'微信组件不存在：{dll}。可能已随微信更新移除。')
        actual = hashlib.sha256(dll.read_bytes()).hexdigest()
        result['dll_sha256'] = actual
        if actual != EXPECTED:
            raise RuntimeError(f'微信组件不兼容：检测到 {dll.parent.name}，当前仅适配 {SUPPORTED_VERSION} 的已验证文件。已停止调用，需重新适配。')
        if args.require_client_closed and before:
            raise RuntimeError('微信仍在运行，请通过微信托盘菜单退出后重试。本程序不会关闭微信。')
        host = (args.host or ROOT / 'artifacts/native/NativeHost.exe').resolve()
        if not host.is_file():
            raise RuntimeError(f'截图宿主不存在：{host}。请先运行 scripts\\build-native.cmd。')
        work = ROOT / 'artifacts/native/work'
        work.mkdir(parents=True, exist_ok=True)
        env = os.environ.copy()
        env.setdefault('WX_SCREENSHOT_OCR_DLL', str(Path(os.environ.get('APPDATA', '')) /
            'Tencent/xwechat/XPlugin/Plugins/WeChatOcr/8096/extracted/wxocr.dll'))
        for name in ('APPDATA', 'LOCALAPPDATA', 'TEMP', 'TMP'):
            path = work / name.lower()
            path.mkdir(exist_ok=True)
            env[name] = str(path)
        print(f'已校验微信 {SUPPORTED_VERSION}，正在运行原生截图宿主。', flush=True)
        if args.mode.startswith('start'):
            print(f'截图界面最多保留 {args.hold_seconds} 秒。可尝试框选、编辑、复制，或按 Esc 取消。', flush=True)
        tool_id = {'rectangle': 1, 'ellipse': 2, 'arrow': 4, 'pen': 16, 'mosaic': 256, 'text': 128, 'undo': 1024}[args.tool]
        proc = subprocess.run([str(host), str(dll), args.mode, str(args.hold_seconds), args.feature, str(tool_id)],
                              cwd=work, env=env, capture_output=True, timeout=args.hold_seconds + 15)
        result.update(exit_code=proc.returncode, stdout=proc.stdout.decode('utf-8', errors='replace'),
                      stderr=proc.stderr.decode('utf-8', errors='replace'))
        if not proc.returncode and 'stage=persist-clipboard' in result['stdout']:
            clip = clipboard_image_evidence()
            result['clipboard_after_host_exit'] = clip
            sizes = re.findall(r'pixmap_offset=108 width=([1-9]\d*) height=([1-9]\d*)', result['stdout'])
            expected_size = tuple(map(int, sizes[-1])) if sizes else None
            if ((clip.get('width'), clip.get('height')) != expected_size or
                    clip.get('allocated_bytes', 0) <= clip.get('header_size', 0) or
                    clip.get('windows_bitmap_read_rows', 0) != clip.get('height')):
                result.update(exit_code=8, error='截图宿主已退出，但剪贴板中未读到完整输出图像。')
        if not proc.returncode and args.mode in ('copy-defaults', 'edit-defaults', 'copy-basic-defaults', 'edit-basic-defaults') and args.tool != 'text' and 'stage=persist-clipboard' not in result['stdout']:
            result.update(exit_code=8, error='复制验证没有取得已固化的剪贴板图像。')
        if proc.returncode:
            result['error'] = f'截图宿主启动或运行失败，退出码 {proc.returncode}。详情已写入日志。'
        elif args.mode.startswith('start') and not (
                'stage=start-returned' in result['stdout'] and
                re.search(r'pixmap_offset=e8 width=[1-9]\d* height=[1-9]\d*', result['stdout']) and
                re.search(r'visible_own_window_count=[1-9]\d*', result['stdout'])):
            result.update(exit_code=5, error='宿主已退出，但没有取得截图窗口及图像证据。详情已写入日志。')
    except subprocess.TimeoutExpired as error:
        result.update(exit_code=124, timeout=True, error='截图宿主超时，已终止本次测试进程。',
                      stdout=(error.stdout or b'').decode('utf-8', errors='replace'),
                      stderr=(error.stderr or b'').decode('utf-8', errors='replace'))
    except (OSError, RuntimeError) as error:
        result['error'] = str(error)
    after = weixin_pids()
    result.update(weixin_pids_after=after, client_absent_at_both_snapshots=not before and not after,
                  note='Own host only; no WeChatMain call, injection or on-disk patch. Defaults modes adapt service dependencies in this child and initialize native screenshot styles. Select/copy/edit probes set own object state and call native methods without mouse/key automation. Clipboard evidence, when present, is read after host exit; physical UI interaction remains unverified.')
    name = f'{args.mode}-{args.feature}' if args.feature else args.mode
    if args.mode in ('edit-defaults', 'edit-basic-defaults') and args.tool != 'rectangle':
        name += '-' + args.tool
    out = ROOT / f'artifacts/native/{name}-result.json'
    out.parent.mkdir(parents=True, exist_ok=True)
    encoded = json.dumps(result, ensure_ascii=False, indent=2)
    out.write_text(encoded, encoding='utf-8')
    history = out.parent / 'history'
    history.mkdir(exist_ok=True)
    (history / f'{datetime.now():%Y%m%d-%H%M%S-%f}-{name}.json').write_text(encoded, encoding='utf-8')
    if result.get('clipboard_after_host_exit'):
        print('宿主退出后的剪贴板图像：' + json.dumps(result['clipboard_after_host_exit'], ensure_ascii=False))
    if result['stdout']:
        print(result['stdout'], end='')
    if result['stderr']:
        print(result['stderr'], file=sys.stderr, end='')
    if result.get('error'):
        print(f"失败：{result['error']}", file=sys.stderr)
    else:
        print('宿主运行完成。此结果不代表框选、编辑和复制已通过手动验收。')
    print(f'本次日志：{out}')
    return result['exit_code']


if __name__ == '__main__':
    sys.exit(main())
