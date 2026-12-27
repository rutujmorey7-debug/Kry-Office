#!/usr/bin/env python3
"""Brand the prebuilt web UI inside a staged app directory."""
import sys, re, pathlib
app = pathlib.Path(sys.argv[1])
MARK = '<path fill="currentColor" d="M10 4h9v15L33 4h12L29 21.5 46 41H34L19 23.5V41h-9z"/>'
css = """<style id="kry-theme">
body, body[class*="theme-"]{--background-accent-button:#FF6A38!important;--highlight-accent-button-hover:#ff825a!important;
--highlight-accent-button-pressed:#e4582a!important;--background-primary-button:#FF6A38!important;
--highlight-primary-button-hover:#ff825a!important;--highlight-primary-button-pressed:#e4582a!important}
body.theme-type-dark, .theme-type-dark body{--background-normal:#14191C!important;--background-toolbar:#14191C!important;
--background-action-panel:#080A0B!important;--background-tabbar:#080A0B!important;--text-normal:#F0EEE7!important}
</style>"""
p = app / "index.html"; s = p.read_text(encoding="utf-8")
s = s.replace("ONLYOFFICE Desktop Editors", "KRYOFFICE").replace("<title>ONLYOFFICE Documents</title>", "<title>KRYOFFICE</title>")
s, n = re.subn(r'(<symbol[^>]*id="idx-logo"[^>]*>).*?(</symbol>)', lambda m: m[1] + MARK + m[2], s, flags=re.S)
assert n == 1, "start page logo not found"
s = s[::-1].replace("</body>"[::-1], (css + "</body>")[::-1], 1)[::-1]
p.write_text(s, encoding="utf-8")
for f in (app / "editors/web-apps/apps").glob("*/main/index*.html"):
    t = f.read_text(encoding="utf-8")
    if "</body>" in t: f.write_text(t.replace("</body>", css + "</body>"), encoding="utf-8")
