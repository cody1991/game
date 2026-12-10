#!/usr/bin/env python3
"""Make compact, nearest-filtered battle sheets from the approved walk artwork."""
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1] / "assets" / "characters"
HEROES = ("landeng", "senguo", "shuangchi", "xiutuan", "shading", "momo", "xiaowei", "yaya")
FRAME = 32
for hero in HEROES:
    source = Image.open(ROOT / f"{hero}_walk.png").convert("RGBA")
    w, h = source.width // 4, source.height // 3
    sheet = Image.new("RGBA", (FRAME * 4, FRAME * 3))
    for row in range(3):
        for column in range(4):
            frame = source.crop((column * w, row * h, (column + 1) * w, (row + 1) * h))
            frame = frame.resize((FRAME, FRAME), Image.Resampling.LANCZOS)
            # Hard alpha gives a crisp pixel silhouette without dark translucent fringes.
            alpha = frame.getchannel("A").point(lambda a: 255 if a >= 128 else 0)
            frame.putalpha(alpha)
            bounds = alpha.getbbox()
            if bounds:
                # Align each pose around a common center and foot baseline.
                figure = frame.crop(bounds)
                if figure.height > 30:
                    figure = figure.resize((max(1, round(figure.width * 30 / figure.height)), 30), Image.Resampling.NEAREST)
                # A slightly broader silhouette fits the square, chunky battle style.
                figure = figure.resize((min(28, round(figure.width * 1.18)), figure.height), Image.Resampling.NEAREST)
                x = (FRAME - figure.width) // 2
                y = 30 - figure.height
                sheet.paste(figure, (column * FRAME + x, row * FRAME + y))
    sheet.save(ROOT / f"{hero}_pixel_walk.png", optimize=True)
