"""Render the ten lightning studies. Requires cairosvg and Pillow (design-only)."""
from pathlib import Path
import html
import cairosvg
from PIL import Image

ROOT = Path(__file__).resolve().parent
INK, WHITE = '#0E0E10', '#FAFAF7'
BLUE, PINK, ORANGE, LIME, PURPLE = '#2F5BFF', '#FF3D8B', '#FF7A1A', '#B6F23A', '#8B5CFF'
BOLT = 'M145 38 65 140H116L99 218 194 105H139Z'
def path(d, fill):
    return f'<path d="{d}" fill="{fill}"/>'

# Each mark is drawn on the same 256-unit canvas; exports have no baked-in corner mask.
concepts = [
 ('01', 'Strike', 'Der direkte, breite Signature-Blitz.', BLUE,
  path('M139 38H174L143 103H193L105 218 117 144H64Z', WHITE)),
 ('02', 'Soft Power', 'Weiche Kanten. Harte Energie.', PINK,
  path('M147 39Q153 33 158 39Q161 42 159 49L140 105H181Q193 105 185 117L111 213Q105 221 100 216Q97 213 99 206L115 146H77Q65 146 72 135Z', INK)),
 ('03', 'Blackout', 'Blitz als Aussparung in einer Scheibe.', LIME,
  f'<circle cx="128" cy="128" r="94" fill="{INK}"/>' +
  f'<g transform="translate(30 27) scale(.77)">{path(BOLT, LIME)}</g>'),
 ('04', 'L / Volt', 'Ein L mit elektrischer Silhouette.', PURPLE,
  path('M104 40H155L123 103H171L137 163H198L170 207H62L97 139H64Z', WHITE)),
 ('05', 'Split', 'Zwei Farben. Ein einziger Blitz.', INK,
  path('M145 38 65 140H116L121 119H146L194 105H139Z', BLUE) +
  path('M121 119H182L99 218 116 140Z', LIME)),
 ('06', 'Orbit', 'Ein kräftiger Ring bündelt den Impuls.', BLUE,
  f'<circle cx="128" cy="128" r="86" fill="none" stroke="{LIME}" stroke-width="20"/>' +
  f'<g transform="translate(35 29) scale(.74)">{path(BOLT, WHITE)}</g>'),
 ('07', 'Flash', 'Breiter, nach vorne gerichteter Impuls.', ORANGE,
  path('M140 49 51 137H113L94 207 208 101H142L166 49Z', INK)),
 ('08', 'Fault', 'Ein Blitz durchbricht den Farbblock.', PURPLE,
  path('M51 49H205V207H51Z', WHITE) +
  path('M144 49H176L133 110H169L91 207H69L110 140H79Z', PURPLE)),
 ('09', 'Pulse', 'Ein Blitz mit zwei kurzen Impulslinien.', PINK,
  f'<g transform="translate(25 25) scale(.8)">{path(BOLT, INK)}</g>' +
  path('M38 117H65V135H38Z M191 117H218V135H191Z', INK)),
 ('10', 'Monolith', 'Ein kompakter Blitz mit flachen Enden.', INK,
  path('M126 43H180L147 100H191L130 213H80L108 150H65Z', LIME)),
]

def svg(body, w, h, title):
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" role="img"><title>{html.escape(title)}</title>{body}</svg>'

def text(x, y, value, size=16, color=WHITE, weight=400, spacing=0):
    return f'<text x="{x}" y="{y}" font-family="Lato, sans-serif" font-size="{size}" font-weight="{weight}" letter-spacing="{spacing}" fill="{color}">{html.escape(value)}</text>'

for folder in ['svg', 'png']:
    (ROOT / folder).mkdir(exist_ok=True)
board = f'<rect width="1720" height="1160" fill="{INK}"/>'
board += text(60, 56, 'LENGE / ICON EXPLORATIONS / 35', 14, LIME, 700, 3)
board += text(56, 119, 'ONE BOLT. TEN IDENTITIES.', 48, WHITE, 900)
board += text(60, 154, 'Klare Silhouetten. Fette Formen. Eure Farben. Keine Effekte.', 19, '#A9A9AE')
for i, (num, name, desc, bg, mark) in enumerate(concepts):
    slug = f'{num}-{name.lower().replace(" / ", "-").replace(" ", "-")}'
    body = f'<rect width="256" height="256" fill="{bg}"/>{mark}'
    source = svg(f'<g transform="scale(4)">{body}</g>', 1024, 1024, f'Lenge – {name}')
    (ROOT / 'svg' / f'{slug}.svg').write_text(source)
    cairosvg.svg2png(bytestring=source.encode(), write_to=str(ROOT / 'png' / f'{slug}.png'))
    x, y = 60 + (i % 5) * 326, 206 + (i // 5) * 442
    cid = f'mask{num}'
    board += f'<defs><clipPath id="{cid}"><rect width="256" height="256" rx="57"/></clipPath></defs>'
    board += f'<g transform="translate({x} {y})"><g clip-path="url(#{cid})">{body}</g><rect x=".5" y=".5" width="255" height="255" rx="57" fill="none" stroke="{WHITE}" stroke-opacity=".12"/></g>'
    board += text(x, y+292, f'{num} / {name}', 23, WHITE, 900)
    # Small previews use the identical vector composition, not a simplified redraw.
    for size, offset in [(60, 0), (32, 82)]:
        board += f'<g transform="translate({x+offset} {y+317}) scale({size/256})" clip-path="url(#{cid})">{body}</g>'
    board += text(x+137, y+346, '60 / 32 px', 13, '#A9A9AE')
board += f'<path d="M60 1075H1660" stroke="{WHITE}" stroke-opacity=".16"/>'
board += text(60, 1111, 'APP-ICON STUDIES  /  Flat color · No type · No gradients', 15, '#A9A9AE')
board += text(60, 1138, 'Entwurfsrunde — keine finale Auswahl oder App-Integration. Kleine Vorschauen: 60 / 32 px im Originalboard.', 14, '#A9A9AE')
source = svg(board, 1720, 1160, 'Lenge – zehn minimalistische Blitz-Icons')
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
