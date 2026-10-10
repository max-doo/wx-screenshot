"""Adapt only the OCR worker executable path in a task-local source copy."""
from pathlib import Path

root = Path(__file__).resolve().parents[1]
source = root / 'artifacts/references/wechat-ocr/src/wechatocr.cpp'
out = root / 'artifacts/ocr'
out.mkdir(exist_ok=True)
text = source.read_text(encoding='utf8')
old = 'exe = std::move(exe2);'
if text.count(old) != 1:
    raise SystemExit('Reference source changed; review the worker launch adaptation.')
text = text.replace(old, 'exe = _wgetenv(L"WX_OCR_PROBE_WORKER");')
(out / 'wechatocr-probe.cpp').write_text(text, encoding='utf8')
