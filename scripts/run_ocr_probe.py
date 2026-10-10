"""Bounded local OCR research using synthetic text and an isolated account environment."""
from datetime import datetime
import hashlib
import json
import os
from pathlib import Path
import subprocess
import time
import psutil
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'artifacts/ocr'
OUT.mkdir(exist_ok=True)
plugin = Path(os.environ['APPDATA']) / 'Tencent/xwechat/XPlugin/Plugins/WeChatOcr/8096/extracted/wxocr.dll'
runtime = Path(r'D:\Program Files (x86)\Tencent\Weixin\4.1.15.53')
work = OUT / 'work'
work.mkdir(exist_ok=True)
env = os.environ.copy()
for name in ('APPDATA', 'LOCALAPPDATA', 'TEMP', 'TMP'):
    path = work / name.lower()
    path.mkdir(exist_ok=True)
    env[name] = str(path)
env['WX_OCR_PROBE_WORKER'] = str(OUT / 'OcrWorkerProbe.exe')
im = Image.new('RGB', (1100, 260), 'white')
d = ImageDraw.Draw(im)
font = ImageFont.truetype('C:/Windows/Fonts/msyh.ttc', 44)
d.text((30, 30), '微信截图独立调用测试', font=font, fill='black')
d.text((30, 110), 'Offline OCR 2026 123456', font=font, fill='black')
im.save(OUT / 'synthetic.png')

def client_pids():
    return [p.pid for p in psutil.process_iter(['name'])
            if (p.info['name'] or '').lower() in ('weixin.exe', 'wechat.exe')]

result = {'observed_at': datetime.now().astimezone().isoformat(),
          'client_pids_before': client_pids(), 'ocr_dll': str(plugin),
          'ocr_sha256': hashlib.sha256(plugin.read_bytes()).hexdigest(),
          'account_environment': 'isolated task APPDATA and LOCALAPPDATA; explicit model folder only',
          'network_condition': 'socket,WSASocketA,WSASocketW denied in own OCR worker; no machine-wide network changes'}
if result['client_pids_before']:
    raise SystemExit('请先退出微信；探针不会关闭微信。')
stdout_file = (work / 'stdout.log').open('wb')
stderr_file = (work / 'stderr.log').open('wb')
proc = subprocess.Popen([str(OUT / 'OcrProbe.exe'), str(plugin), str(runtime), str(OUT / 'synthetic.png')],
                        cwd=work, env=env, stdout=stdout_file, stderr=stderr_file)
seen = {}
connections = set()
deadline = time.monotonic() + 20
while proc.poll() is None and time.monotonic() < deadline:
    try:
        for child in psutil.Process(proc.pid).children(recursive=True):
            seen[child.pid] = {'pid': child.pid, 'name': child.name(), 'cmdline': child.cmdline()}
            connections.update(str(c) for c in child.net_connections(kind='inet'))
    except psutil.Error:
        pass
    time.sleep(.05)
if proc.poll() is None:
    for child in psutil.Process(proc.pid).children(recursive=True):
        child.kill()
    proc.kill()
    result['timeout'] = True
proc.wait()
stdout_file.close()
stderr_file.close()
out, err = (work / 'stdout.log').read_bytes(), (work / 'stderr.log').read_bytes()
result.update(exit_code=proc.returncode, stdout=out.decode('utf8', 'replace'),
              stderr=err.decode('utf8', 'replace'), children=list(seen.values()),
              observed_worker_inet_connections=sorted(connections), client_pids_after=client_pids())
lines = [line for line in result['stdout'].splitlines() if line.startswith('ocr_result=')]
if lines:
    result['recognition'] = json.loads(lines[-1].split('=', 1)[1])
    texts = [line['text'] for line in result['recognition']['ocr_response']]
    result['expected_text_matched'] = '微信截图独立调用测试' in texts and 'Offline OCR 2026 123456' in texts
encoded = json.dumps(result, ensure_ascii=False, indent=2)
(OUT / 'result.json').write_text(encoded, encoding='utf8')
(OUT / f'{datetime.now():%Y%m%d-%H%M%S}-result.json').write_text(encoded, encoding='utf8')
print(result['stdout'])
print(json.dumps({k: v for k, v in result.items() if k not in ('stdout', 'stderr', 'recognition')}, ensure_ascii=False, indent=2))
raise SystemExit(0 if result.get('expected_text_matched') and not result.get('timeout') else 1)
