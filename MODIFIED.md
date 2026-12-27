# Modified files (December 2026)

## desktop-apps (recompiled; full diff in the package under source/desktop-apps.patch)
- win-linux/res/icons/app-icon_64.png
- win-linux/res/icons/desktopeditors.ico
- win-linux/res/icons/logo.svg
- win-linux/res/icons/logo_dark.png
- win-linux/res/icons/logo_dark.svg
- win-linux/res/icons/logo_dark@1.25x.png
- win-linux/res/icons/logo_dark@1.5x.png
- win-linux/res/icons/logo_dark@1.75x.png
- win-linux/res/icons/logo_light.png
- win-linux/res/icons/logo_light.svg
- win-linux/res/icons/logo_light@1.25x.png
- win-linux/res/icons/logo_light@1.5x.png
- win-linux/res/icons/logo_light@1.75x.png
- win-linux/res/styles/theme-night.json
- win-linux/res/styles/theme-white.json
- win-linux/src/cthemes.cpp
- win-linux/src/defines.h
- win-linux/src/prop/cmainwindowimpl.cpp
- win-linux/src/utils.cpp
- win-linux/src/version.h

## Changed in the packaged application (scripts/brand_runtime.py)
- index.html (name, start page logo, colours)
- editors/web-apps/apps/*/main/index*.html (accent and dark colours)
- bundled Qt 5.9 libraries and plugins removed; Ubuntu Qt 5.15 is used

## Tested on Ubuntu 24.04, virtual X display
Install; start screen; About; dark theme (start screen); open DOCX, XLSX, PPTX, PDF;
edit and save DOCX, XLSX, PPTX; default-application script.
Not tested: DOC/ODT/XLS/ODS/ODP, PDF export/editing/annotation, printing, charts,
presentation mode, cloud connections, a real desktop session.
