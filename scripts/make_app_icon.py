"""Draw a small crop-frame icon for the local tray app (build-time only)."""
from pathlib import Path
from PIL import Image, ImageDraw

root = Path(__file__).resolve().parents[1]
icon = Image.new('RGBA', (128, 128), (0, 0, 0, 0))
draw = ImageDraw.Draw(icon)
draw.rounded_rectangle((4, 4, 124, 124), radius=26, fill='#148047')
for points in (((32, 53), (32, 32), (53, 32)), ((75, 32), (96, 32), (96, 53)),
               ((96, 75), (96, 96), (75, 96)), ((53, 96), (32, 96), (32, 75))):
    draw.line(points, fill='white', width=9)
target = root / 'artifacts/app/app.ico'
target.parent.mkdir(parents=True, exist_ok=True)
icon.save(target, sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128)])
