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

concepts = [
 ('01', 'Origin', 'Die alte Kontur, präziser und kräftiger.', INK,
  contour(LIME, 13)),
 ('02', 'Essential', 'Der alte Blitz als ruhige Vollfläche.', BLUE,
  path(ROUND, WHITE)),
 ('03', 'Contour', 'Off-White und Schwarz, ohne Ablenkung.', WHITE,
  contour(INK, 15, ROUND)),
 ('04', 'Highlight', 'Ein Lichtstrich erinnert an das Original.', INK,
  contour(LIME, 12) +
  f'<path d="M105 119 135 67" stroke="{WHITE}" stroke-width="5" stroke-linecap="round"/>'),
 ('05', 'Seal', 'Der Heritage-Blitz als negatives Siegel.', LIME,
  f'<circle cx="128" cy="128" r="94" fill="{INK}"/>' +
  scale(path(ROUND, LIME), .82, 23, 23)),
 ('06', 'Soft Frame', 'Ein ruhiger Rahmen für den schmalen Blitz.', PURPLE,
  f'<rect x="58" y="28" width="140" height="200" rx="64" fill="{WHITE}"/>' +
  scale(path(ROUND, PURPLE), .80, 26, 26)),
 ('07', 'Open', 'Die vertraute Kontur mit bewusster Öffnung.', ORANGE,
  f'<path d="M145 77 157 38 84 140H111L99 218 162 111H135" fill="none" stroke="{INK}" stroke-width="14" stroke-linejoin="round" stroke-linecap="round"/>'),
 ('08', 'Fold', 'Kontur und Fläche treffen sich an der Schulter.', PINK,
  contour(INK, 11) + path('M157 38 135 111H162L126 172 135 111H105Z', INK)),
 ('09', 'Inset', 'Der schlanke Blitz als klarer Negativraum.', BLUE,
  f'<rect x="43" y="28" width="170" height="200" rx="45" fill="{WHITE}"/>' +
  scale(path(ROUND, BLUE), .88, 15, 15)),
 ('10', 'Signature', 'Breitere Kontur, reduzierte Lichtspur.', INK,
  contour(LIME, 19, ROUND) +
  f'<path d="M107 120 133 75" stroke="{WHITE}" stroke-width="6" stroke-linecap="round"/>'),
]

def svg(body, w, h, title):
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" role="img"><title>{html.escape(title)}</title>{body}</svg>'

def text(x, y, value, size=16, color=WHITE, weight=400, spacing=0):
    return f'<text x="{x}" y="{y}" font-family="Lato, sans-serif" font-size="{size}" font-weight="{weight}" letter-spacing="{spacing}" fill="{color}">{html.escape(value)}</text>'

for folder in ['svg', 'png']:
    (ROOT / folder).mkdir(exist_ok=True)
board = f'<rect width="1720" height="1230" fill="{INK}"/>'
board += text(60, 56, 'LENGE / ICON EXPLORATIONS / 36', 14, LIME, 700, 3)
board += text(56, 119, 'OLD SOUL. NEW ENERGY.', 48, WHITE, 900)
board += text(60, 154, 'Der alte Lenge-Blitz. Neu gezeichnet, konsequent reduziert.', 19, '#A9A9AE')
board += text(60, 194, 'HERITAGE: schlanke Kontur / steile Spitze / lange untere Flanke', 14, LIME, 700)
board += text(60, 219, 'APPLE-PRINZIPIEN: eine Silhouette / präzise Radien / viel Ruhe — kein Apple-Zeichen', 14, '#A9A9AE')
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
    # Small previews use the identical vector composition, not a simplified redraw.
    for size, offset in [(60, 0), (32, 82)]:
        board += f'<g transform="translate({x+offset} {y+317}) scale({size/256})" clip-path="url(#{cid})">{body}</g>'
    board += text(x+137, y+346, '60 / 32 px', 13, '#A9A9AE')
board += f'<path d="M60 1135H1660" stroke="{WHITE}" stroke-opacity=".16"/>'
board += text(60, 1171, 'APP-ICON STUDIES  /  Flat color · No type · No gradients', 15, '#A9A9AE')
board += text(60, 1198, 'Entwurfsrunde — keine finale Auswahl oder App-Integration. Kleine Vorschauen: 60 / 32 px im Originalboard.', 14, '#A9A9AE')
source = svg(board, 1720, 1230, 'Lenge – zehn minimalistische Blitz-Icons')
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
