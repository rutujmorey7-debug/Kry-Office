# Building KRYOFFICE (Ubuntu 24.04, x86_64)

    sudo apt install build-essential git curl qtbase5-dev qtbase5-private-dev libqt5svg5-dev \
      libqt5x11extras5-dev qtmultimedia5-dev libgtk-3-dev libnotify-dev libcups2-dev libx11-dev \
      libxcb-shape0-dev libdbus-1-dev libglib2.0-dev-bin libssl-dev librsvg2-bin imagemagick
    scripts/build.sh

Needs about 5 GB of disk. Output: work/kryoffice_10.0.0-1kry1_amd64.deb
Install: screwos/install.sh work/kryoffice_10.0.0-1kry1_amd64.deb

## Windows x64 (portable)
Built by GitHub Actions (`.github/workflows/windows.yml`): Actions tab > latest "Windows build" run >
Artifacts > `KRYOFFICE-windows-x64-portable`. Unzip and run `KRYOFFICE.exe`, `KRY Writer.exe`,
`KRY Sheets.exe`, `KRY Slides.exe` or `KRY PDF.exe`. Keep all files together.
The executables are not code-signed, and no installer is produced.
Only the window program (`editors.exe`) and the launchers are built from source; engines and
editors come from the official 10.0.0 portable zip.
The start-up test opens each app and takes a screenshot (published on the `ci-logs` branch).
It does not test editing or saving.

## Windows installer
The same workflow builds `kryoffice-setup.exe` (artifact `kryoffice-setup`) from `installer/kryoffice.iss`.
It installs to Program Files, adds Start menu shortcuts and the Visual C++ runtime, and can list
KRYOFFICE under "Open with". Windows leaves the choice of default app to the user.
