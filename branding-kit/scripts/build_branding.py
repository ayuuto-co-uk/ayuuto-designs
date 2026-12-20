#!/usr/bin/env python3
"""
Ayuuto Branding Asset Compiler
Rebuilds all PNG, JPEG (Light & Dark), and multi-resolution favicon.ico files
from the SVG source-of-truth files in ../svg/.

Usage:
  pip install cairosvg pillow
  # Ensure Space Grotesk (Regular, Medium, Bold) from https://fonts.google.com/specimen/Space+Grotesk
  # is installed in your OS fonts directory for exact wordmark glyph rendering.
  python3 scripts/build_branding.py
"""
import io
from pathlib import Path
import cairosvg
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SVG_DIR = ROOT / "svg"
PNG_DIR = ROOT / "png"
JPG_DIR = ROOT / "jpeg"
ICO_DIR = ROOT / "ico"

for d in (PNG_DIR, JPG_DIR, ICO_DIR):
    d.mkdir(parents=True, exist_ok=True)

LIGHT_BG  = (255, 255, 255) # #FFFFFF
DARK_BG   = (11, 22, 34)    # #0B1622
SOMALI_BG = (65, 143, 222)  # #418FDE

def svg_to_pil(svg_path: Path, width: int, height: int) -> Image.Image:
    png_bytes = cairosvg.svg2png(url=str(svg_path), output_width=width, output_height=height)
    return Image.open(io.BytesIO(png_bytes)).convert("RGBA")

def save_jpeg(rgba_img: Image.Image, bg_rgb: tuple, out_path: Path):
    canvas = Image.new("RGB", rgba_img.size, bg_rgb)
    canvas.paste(rgba_img, mask=rgba_img.split()[3])
    canvas.save(out_path, "JPEG", quality=95, subsampling=0)

if __name__ == "__main__":
    fav_256 = svg_to_pil(SVG_DIR / "ayuuto-favicon.svg", 256, 256)
    for s in (16, 32, 48, 64):
        svg_to_pil(SVG_DIR / "ayuuto-favicon.svg", s, s).save(PNG_DIR / f"favicon-{s}x{s}.png", "PNG")
    fav_256.save(ICO_DIR / "favicon.ico", format="ICO", sizes=[(16, 16), (32, 32), (48, 48), (64, 64)])
    print("Compiled favicon.ico and favicon PNGs from svg/ayuuto-favicon.svg.")
