"""Compose les captures Play Store (1080 x 1920) à partir des captures du téléphone."""
import os
import sys
from PIL import Image, ImageDraw, ImageFilter, ImageFont

SRC = sys.argv[1]          # dossier des captures brutes
PROJECT = sys.argv[2]      # racine du projet
OUT = os.path.join(PROJECT, "store", "screenshots")
FONTS = os.path.join(PROJECT, "assets", "fonts")

BG = (42, 30, 23)
CREAM = (246, 240, 230)
ORANGE = (227, 145, 59)
RING = (255, 255, 255, 16)
W, H = 1080, 1920

SHOTS = [
    ("5.jpg", False,
     {"fr": ("Le sens de votre nom", "Près de 700 noms et proverbes lega"),
      "en": ("The meaning of your name", "Nearly 700 Lega names and proverbs")}),
    ("4.jpg", True,
     {"fr": ("En trois langues", "Français · Kiswahili · English"),
      "en": ("In three languages", "French · Kiswahili · English")}),
    ("6.jpg", True,
     {"fr": ("Sens culturel et proverbes", "La mémoire des Balega, hors-ligne"),
      "en": ("Cultural meaning and proverbs", "Lega heritage, fully offline")}),
]


def fix_logo(im):
    """Efface la marque de 4 cercles (bug corrigé) et dessine la marque unique."""
    im = im.convert("RGB")
    px = im.load()
    box = (66, 582, 176, 668)
    mask = set()
    for y in range(box[1], box[3]):
        for x in range(box[0], box[2]):
            r, g, b = px[x, y]
            if r - b > 27 and r > 55:
                for dy in range(-3, 4):
                    for dx in range(-3, 4):
                        mask.add((x + dx, y + dy))
    # Le fond est un motif régulier (pas de 77 px) : on recopie le même motif
    # pris 7 périodes plus à droite, là où il n'y a ni texte ni marque.
    def err(shift):
        e = 0
        for y in range(box[1], box[3], 2):
            for x in range(box[0], box[2], 2):
                if (x, y) not in mask:
                    a, b = px[x, y], px[x + shift, y]
                    e += sum(abs(a[i] - b[i]) for i in range(3))
        return e
    shift = min(range(530, 550), key=err)
    for (x, y) in mask:
        px[x, y] = px[x + shift, y]
    # Marque unique, dessinée en 4x puis réduite (anticrénelage).
    s = 4
    size = 44
    mark = Image.new("RGBA", (size * s, size * s), (0, 0, 0, 0))
    d = ImageDraw.Draw(mark)
    c = size * s / 2
    r = 16.7 * s
    d.ellipse((c - r, c - r, c + r, c + r), outline=(237, 159, 93, 255), width=int(3.3 * s))
    dr = 5.3 * s
    d.ellipse((c - dr, c - dr, c + dr, c + dr), fill=(237, 159, 93, 255))
    mark = mark.resize((size, size), Image.LANCZOS)
    im.paste(mark, (116 - size // 2, 609 - size // 2), mark)
    return im


def font(name, size):
    return ImageFont.truetype(os.path.join(FONTS, name), size)


def fit(draw, text, name, size, max_w):
    while size > 30:
        f = font(name, size)
        if draw.textlength(text, font=f) <= max_w:
            return f
        size -= 2
    return font(name, size)


def pattern(canvas):
    layer = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    step = 78
    for row, y in enumerate(range(40, 470, int(step * 0.86))):
        off = step // 2 if row % 2 else 0
        for x in range(off - step, W + step, step):
            d.ellipse((x - 16, y - 16, x + 16, y + 16), outline=RING, width=3)
            d.ellipse((x - 5, y - 5, x + 5, y + 5), fill=RING)
    fade = Image.linear_gradient("L").resize((W, H)).point(lambda v: max(0, 255 - v * 4))
    layer.putalpha(Image.composite(layer.getchannel("A"), Image.new("L", layer.size, 0), fade))
    canvas.alpha_composite(layer)


def compose(raw, title, subtitle):
    canvas = Image.new("RGBA", (W, H), BG + (255,))
    pattern(canvas)
    d = ImageDraw.Draw(canvas)
    tf = fit(d, title, "Fraunces-Bold.ttf", 84, W - 120)
    d.text((W / 2, 205), title, font=tf, fill=CREAM, anchor="mm")
    sf = fit(d, subtitle, "Inter-Medium.ttf", 42, W - 140)
    d.text((W / 2, 300), subtitle, font=sf, fill=ORANGE, anchor="mm")

    phone = raw.crop((0, 92, raw.width, raw.height - 44))   # sans barre d'état ni barre de geste
    pw = 840
    phone = phone.resize((pw, round(phone.height * pw / phone.width)), Image.LANCZOS)
    x, y = (W - pw) // 2, 410
    radius = 54
    m = Image.new("L", phone.size, 0)
    ImageDraw.Draw(m).rounded_rectangle((0, 0, phone.width - 1, phone.height + radius), radius, fill=255)

    shadow = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle((x, y + 14, x + pw, H + 200), radius, fill=(0, 0, 0, 150))
    canvas.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(28)))
    border = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    ImageDraw.Draw(border).rounded_rectangle((x - 6, y - 6, x + pw + 6, H + 200), radius + 6,
                                             fill=(84, 66, 54, 255))
    canvas.alpha_composite(border)
    canvas.paste(phone, (x, y), m)
    return canvas.convert("RGB")


for lang in ("fr", "en"):
    os.makedirs(os.path.join(OUT, lang), exist_ok=True)
for i, (name, needs_fix, captions) in enumerate(SHOTS, 1):
    raw = Image.open(os.path.join(SRC, name)).convert("RGB")
    if needs_fix:
        raw = fix_logo(raw)
    for lang, (t, st) in captions.items():
        path = os.path.join(OUT, lang, f"{i}.png")
        compose(raw, t, st).save(path, optimize=True)
        print(path, os.path.getsize(path))
