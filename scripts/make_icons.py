#!/usr/bin/env python3
"""Generate KRYOFFICE SVG artwork."""
import pathlib, sys
out = pathlib.Path(sys.argv[1]); out.mkdir(parents=True, exist_ok=True)
K = 'M16 12h9v15L39 12h12L35 29.5 52 49H40L25 31.5V49h-9z'
def icon(tag=None, col="#FF6A38"):
    badge = f'<rect x="34" y="40" width="28" height="22" rx="6" fill="#F0EEE7"/><text x="48" y="56" font-family="DejaVu Sans" font-size="14" font-weight="bold" text-anchor="middle" fill="#14191C">{tag}</text>' if tag else ''
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="64" height="64" viewBox="0 0 64 64"><rect width="64" height="64" rx="14" fill="#14191C"/><path fill="{col}" d="{K}"/>{badge}</svg>'
(out/"kryoffice.svg").write_text(icon())
for n, t in [("writer","W"),("sheets","S"),("slides","P"),("pdf","PDF")]:
    (out/f"kryoffice-{n}.svg").write_text(icon(t))
for n, col in [("logo_light","#14191C"),("logo_dark","#F0EEE7")]:
    (out/f"{n}.svg").write_text(f'<svg xmlns="http://www.w3.org/2000/svg" width="85" height="20" viewBox="0 0 85 20"><text x="0" y="15" font-family="DejaVu Sans" font-size="12" font-weight="bold" textLength="84" lengthAdjust="spacingAndGlyphs" fill="{col}"><tspan fill="#FF6A38">KRY</tspan>OFFICE</text></svg>')
