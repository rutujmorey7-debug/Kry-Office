# Building KRYOFFICE (Ubuntu 24.04, x86_64)

    sudo apt install build-essential git curl qtbase5-dev qtbase5-private-dev libqt5svg5-dev \
      libqt5x11extras5-dev qtmultimedia5-dev libgtk-3-dev libnotify-dev libcups2-dev libx11-dev \
      libxcb-shape0-dev libdbus-1-dev libglib2.0-dev-bin libssl-dev librsvg2-bin imagemagick
    scripts/build.sh

Needs about 5 GB of disk. Output: work/kryoffice_10.0.0-1kry1_amd64.deb
Install: screwos/install.sh work/kryoffice_10.0.0-1kry1_amd64.deb
