"""Run only our own bounded, version-locked child host. Never attach to Weixin."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
from datetime import datetime
import psutil

ROOT=Path(__file__).resolve().parents[1]
DLL=Path(r'D:\Program Files (x86)\Tencent\Weixin\4.1.13.65\Weixin.dll')
EXPECTED='8f7406a8a465e851ee10eaecccb572d0e5b4e00d480c770938c714c396097b74'

def weixin_pids():
    return sorted(p.info['pid'] for p in psutil.process_iter(['pid','name'])
                  if (p.info['name'] or '').lower() in ('weixin.exe','wechat.exe'))

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('mode',choices=['load','qapp','construct','start','construct-defaults','start-defaults'])
    parser.add_argument('--hold-seconds',type=int,default=2,choices=range(1,61),metavar='1..60')
    parser.add_argument('--require-client-closed',action='store_true')
    args=parser.parse_args()
    actual=hashlib.sha256(DLL.read_bytes()).hexdigest()
    if actual!=EXPECTED: raise SystemExit('DLL hash changed; do not execute stale private offsets.')
    work=ROOT/'artifacts/native/work'
    work.mkdir(parents=True,exist_ok=True)
    env=os.environ.copy()
    for name in ('APPDATA','LOCALAPPDATA','TEMP','TMP'):
        path=work/name.lower();path.mkdir(exist_ok=True);env[name]=str(path)
    before=weixin_pids()
    if args.require_client_closed and before:
        raise SystemExit('Weixin is still running. Exit Weixin from its tray menu, then retry. No client was closed by this script.')
    try:
        proc=subprocess.run([str(ROOT/'artifacts/native/NativeHost.exe'),str(DLL),args.mode,str(args.hold_seconds)],
            cwd=work,env=env,capture_output=True,timeout=args.hold_seconds+15)
        result={'exit_code':proc.returncode,'stdout':proc.stdout.decode('utf-8',errors='replace'),
                'stderr':proc.stderr.decode('utf-8',errors='replace'),'timeout':False}
    except subprocess.TimeoutExpired as e:
        result={'stdout':(e.stdout or b'').decode('utf-8',errors='replace'),
                'stderr':(e.stderr or b'').decode('utf-8',errors='replace'),'timeout':True}
    after=weixin_pids()
    result.update({'mode':args.mode,'hold_seconds':args.hold_seconds,'observed_at':datetime.now().astimezone().isoformat(),
        'dll_sha256':actual,'weixin_pids_before':before,'weixin_pids_after':after,
        'client_absent_at_both_snapshots':not before and not after,
        'note':'Own host only, no WeChatMain call; no existing-process injection or on-disk patch. Defaults modes temporarily patch six service dependencies in this child only. Client absence snapshots do not prove full feature acceptance.'})
    out=ROOT/f'artifacts/native/{args.mode}-result.json'
    encoded=json.dumps(result,ensure_ascii=False,indent=2)
    out.write_text(encoded,encoding='utf-8')
    history=ROOT/'artifacts/native/history';history.mkdir(exist_ok=True)
    (history/f'{datetime.now():%Y%m%d-%H%M%S}-{args.mode}.json').write_text(encoded,encoding='utf-8')
    print(json.dumps(result,ensure_ascii=True))
    sys.exit(124 if result['timeout'] else result['exit_code'])
