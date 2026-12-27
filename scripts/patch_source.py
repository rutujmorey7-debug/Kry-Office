#!/usr/bin/env python3
"""Apply KRYOFFICE changes to a desktop-apps checkout (run once on a clean tree)."""
import json, re, sys, pathlib
root = pathlib.Path(sys.argv[1])
def sub(f, a, b, count=1):
    p = root / f; s = p.read_text(encoding="utf-8")
    assert a in s, (f, a)
    p.write_text(s.replace(a, b, count), encoding="utf-8")
# Qt 5.15 / GTK build fixes
sub("win-linux/src/cthemes.cpp", "# include <gtk/gtk.h>", "# undef signals\n# include <gtk/gtk.h>")
sub("win-linux/src/cthemes.cpp", "# include <glib.h>", "# include <glib.h>\n# define signals Q_SIGNALS")
sub("win-linux/src/utils.cpp", "#include", "#include <QDesktopWidget>\n#include")
# identity
d = "win-linux/src/defines.h"
for a, b in [('APP_TITLE "ONLYOFFICE"', 'APP_TITLE "KRYOFFICE"'),
    ('APP_DATA_PATH "/onlyoffice/desktopeditors"', 'APP_DATA_PATH "/kryvonix/kryoffice"'),
    ('REG_GROUP_KEY "onlyoffice"', 'REG_GROUP_KEY "kryvonix"'),
    ('APP_MUTEX_NAME "asc:editors"', 'APP_MUTEX_NAME "kry:editors"'),
    ('DESKTOP_FILE_NAME "onlyoffice-desktopeditors"', 'DESKTOP_FILE_NAME "org.kryvonix.kryoffice"'),
    ('WINDOW_NAME "ONLYOFFICE"', 'WINDOW_NAME "KRYOFFICE"'),
    ('APP_SIMPLE_WINDOW_TITLE "ONLYOFFICE Editor"', 'APP_SIMPLE_WINDOW_TITLE "KRYOFFICE Editor"'),
    ('"http://www.onlyoffice.com"', '"https://kryvonix.in"'),
    ('"https://www.onlyoffice.com/en/download-desktop.aspx"', '"https://kryvonix.in"')]:
    sub(d, a, b)
v = "win-linux/src/version.h"
sub(v, '"Ascensio System SIA\\0"', '"KRYVONIX\\0"')
sub(v, '"www.onlyoffice.com\\0"', '"kryvonix.in\\0"')
sub(v, '"ONLYOFFICE Desktop Editors\\0"', '"KRYOFFICE\\0"')
sub(v, '"ONLYOFFICE\\0"', '"KRYOFFICE\\0"')
# About dialog: keep upstream copyright, state modification, licence and no warranty (AGPL s.5)
sub(v, '#define ABOUT_COPYRIGHT_STR         VER_LEGALCOPYRIGHT_STR',
    '#define ABOUT_COPYRIGHT_STR         "\u00a9 Ascensio System SIA " TO_STR(COPYRIGHT_YEAR) ". Modified by KRYVONIX, December 2026, from ONLYOFFICE Desktop Editors. GNU AGPL v3. No warranty."')
w = root / "win-linux/src/prop/cmainwindowimpl.cpp"
s = w.read_text(encoding="utf-8").replace('"ONLYOFFICE Desktop Editors"', '"KRYOFFICE"'); w.write_text(s, encoding="utf-8")
# colours
for name, vals in {
  "theme-night": {"window-background": "#080A0B", "text-normal": "#F0EEE7", "text-pretty": "#F0EEE7",
      "menu-background": "#14191C", "tooltip-background": "#14191C", "download-widget-background": "#14191C",
      "tab-active-background": "#14191C", "tab-default-active-background": "#14191C",
      "tab-simple-active-background": "#14191C", "tool-button-background": "#14191C",
      "border-control-focus": "#FF6A38"},
  "theme-white": {"border-control-focus": "#FF6A38"}}.items():
    p = root / f"win-linux/res/styles/{name}.json"; s = p.read_text(encoding="utf-8")
    for k, val in vals.items():
        s, n = re.subn(rf'("{re.escape(k)}"\s*:\s*)"[^"]*"', rf'\g<1>"{val}"', s)
        if not n: print("note: no key", k, "in", name)
    p.write_text(s, encoding="utf-8")
