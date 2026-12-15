"""Render the ten lightning studies. Requires cairosvg and Pillow (design-only)."""
from pathlib import Path
import html
import cairosvg
from PIL import Image

ROOT = Path(__file__).resolve().parent
INK, WHITE = '#0E0E10', '#FAFAF7'
BLUE, PINK, ORANGE, LIME, PURPLE = '#2F5BFF', '#FF3D8B', '#FF7A1A', '#B6F23A', '#8B5CFF'
# The tall, asymmetric six-corner silhouette follows the legacy Lenge bolt:
# long descending left stem, short right shoulder, steep upper point.
BOLT = 'M157 38 135 111H162L99 218 111 140H84Z'
ROUND = 'M151 40Q158 30 156 43L136 111H155Q168 111 161 123L105 215Q97 227 99 212L110 140H91Q79 140 86 128Z'
def path(d, fill):
    return f'<path d="{d}" fill="{fill}"/>'
def contour(color, width=12, d=BOLT):
    return f'<path d="{d}" fill="none" stroke="{color}" stroke-width="{width}" stroke-linejoin="round" stroke-linecap="round"/>'
def scale(mark, amount, x, y):
    return f'<g transform="translate({x} {y}) scale({amount})">{mark}</g>'

def line(d, color, width):
    return f'<path d="{d}" fill="none" stroke="{color}" stroke-width="{width}" stroke-linecap="round" stroke-linejoin="round"/>'

# All variants start from round-36 Origin: same canvas, palette, placement and
# 13-unit rounded contour, unless the caption explicitly names the one change.
concepts = [
 ('01', 'Soft Elbow', 'Weichere rechte Schulter', INK,
  contour(LIME, 13, 'M157 38 135 111H155Q163 111 159 118L99 218 111 140H84Z')),
 ('02', 'Bold', 'Kontur 15 statt 13', INK,
  contour(LIME, 15)),
 ('03', 'Precision', 'Abgeschrägte statt runde Ecken', INK,
  f'<path d="{BOLT}" fill="none" stroke="{LIME}" stroke-width="13" stroke-linejoin="bevel"/>'),
 ('04', 'Upper Break', 'Kurze Öffnung oben rechts', INK,
  line('M149 65 157 38 84 140H111L99 218 162 111H135L143 85', LIME, 13)),
 ('05', 'Lower Break', 'Kurze Öffnung unten links', INK,
  line('M105 180 99 218 162 111H135L157 38 84 140H111L108 160', LIME, 13)),
 ('06', 'Light Trace', 'Eine feine weiße Lichtspur', INK,
  contour(LIME, 13) + line('M109 116 133 76', WHITE, 4)),
 ('07', 'Inner Echo', 'Ein kurzer Lime-Strich innen', INK,
  contour(LIME, 13) + line('M128 139 117 161', LIME, 4)),
 ('08', 'Shoulder Cut', 'Kleiner schwarzer Schulter-Schnitt', INK,
  contour(LIME, 13) +
  f'<path d="M143 103 151 119H157L149 103Z" fill="{INK}"/>'),
 ('09', 'Long Shoulder', 'Rechte Schulter um 6 verlängert', INK,
  contour(LIME, 13, 'M157 38 135 111H168L99 218 111 140H84Z')),
 ('10', 'Short Tail', 'Untere Spitze um 10 gekürzt', INK,
  contour(LIME, 13, 'M157 38 135 111H162L101 208 111 140H84Z')),
]

def svg(body, w, h, title):
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" role="img"><title>{html.escape(title)}</title>{body}</svg>'

def text(x, y, value, size=16, color=WHITE, weight=400, spacing=0):
    return f'<text x="{x}" y="{y}" font-family="Lato, sans-serif" font-size="{size}" font-weight="{weight}" letter-spacing="{spacing}" fill="{color}">{html.escape(value)}</text>'

for folder in ['svg', 'png']:
    (ROOT / folder).mkdir(exist_ok=True)
board = f'<rect width="1720" height="1230" fill="{INK}"/>'
board += text(60, 56, 'LENGE / ICON ORIGIN / DETAIL STUDIES / 37', 14, LIME, 700, 3)
board += text(56, 119, 'SAME ORIGIN. SMALL SHIFTS.', 48, WHITE, 900)
board += text(60, 154, 'Zehn Detailvarianten deines Favoriten. Lime auf Schwarz bleibt gesetzt.', 19, '#A9A9AE')
board += text(60, 194, 'KONSTANT: schlanke Silhouette / Position / Größe / Lime #B6F23A / Schwarz #0E0E10', 14, LIME, 700)
board += text(60, 219, 'PRO VARIANTE: ein gezielter Eingriff — keine neue Stilrichtung', 14, '#A9A9AE')
board += f'<g transform="translate(1550 20) scale(.31)"><rect width="256" height="256" rx="57" fill="{INK}" stroke="{WHITE}" stroke-opacity=".2"/>{contour(LIME, 13)}</g>'
board += text(1515, 120, 'BASIS: ORIGIN / R36', 12, '#A9A9AE', 700)
for i, (num, name, desc, bg, mark) in enumerate(concepts):
    slug = f'{num}-{name.lower().replace(" / ", "-").replace(" ", "-")}'
    body = f'<rect width="256" height="256" fill="{bg}"/>{mark}'
    source = svg(f'<g transform="scale(4)">{body}</g>', 1024, 1024, f'Lenge – {name}')
    (ROOT / 'svg' / f'{slug}.svg').write_text(source)
    cairosvg.svg2png(bytestring=source.encode(), write_to=str(ROOT / 'png' / f'{slug}.png'))
    x, y = 60 + (i % 5) * 326, 260 + (i // 5) * 442
    cid = f'mask{num}'
    board += f'<defs><clipPath id="{cid}"><rect width="256" height="256" rx="57"/></clipPath></defs>'
    board += f'<g transform="translate({x} {y})"><g clip-path="url(#{cid})">{body}</g><rect x=".5" y=".5" width="255" height="255" rx="57" fill="none" stroke="{WHITE}" stroke-opacity=".12"/></g>'
    board += text(x, y+292, f'{num} / {name}', 23, WHITE, 900)
    board += text(x, y+315, desc, 13, '#A9A9AE')
    # Small previews use the identical vector composition, not a simplified redraw.
    for size, offset in [(60, 0), (32, 82)]:
        board += f'<g transform="translate({x+offset} {y+337}) scale({size/256})" clip-path="url(#{cid})">{body}</g>'
    board += text(x+137, y+369, '60 / 32 px', 13, '#A9A9AE')
board += f'<path d="M60 1135H1660" stroke="{WHITE}" stroke-opacity=".16"/>'
board += text(60, 1171, 'APP-ICON STUDIES  /  Flat color · No type · No gradients', 15, '#A9A9AE')
board += text(60, 1198, 'Entwurfsrunde — keine finale Auswahl oder App-Integration. Kleine Vorschauen: 60 / 32 px im Originalboard.', 14, '#A9A9AE')
source = svg(board, 1720, 1230, 'Lenge – zehn Detailvarianten von Origin')
(ROOT / 'overview.svg').write_text(source)
cairosvg.svg2png(bytestring=source.encode(), write_to=str(ROOT / 'overview.png'))
# A monochrome sheet isolates silhouette from palette for review.
mono = f'<rect width="1380" height="630" fill="{WHITE}"/>' + text(40, 46, 'LENGE / SILHOUETTE CHECK', 22, INK, 900)
for i, (num, name, desc, bg, mark) in enumerate(concepts):
    # Map every non-background color to ink; background-colored cutouts stay white.
    import re
    mark = re.sub(r'#[0-9A-Fa-f]{6}', lambda m: WHITE if m[0] == bg else INK, mark)
    x, y = 40 + i%5*268, 80+i//5*268
    mono += f'<g transform="translate({x} {y}) scale(.75)">{mark}</g>' + text(x, y+220, f'{num} / {name}', 16, INK, 700)
(ROOT / 'silhouettes.svg').write_text(svg(mono, 1380, 630, 'Lenge – einfarbige Silhouettenprüfung'))
cairosvg.svg2png(bytestring=(ROOT / 'silhouettes.svg').read_bytes(), write_to=str(ROOT / 'silhouettes.png'))
for p in (ROOT / 'png').glob('*.png'):
    with Image.open(p) as im:
        assert im.size == (1024, 1024) and im.convert("RGBA").getextrema()[3] == (255, 255), p
assert len(list((ROOT / 'png').glob('*.png'))) == 10
print('Rendered and checked: 10 opaque 1024px icons + overview + monochrome sheet.')
