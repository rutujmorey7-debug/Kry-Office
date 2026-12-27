#!/bin/bash
# Build KRYOFFICE .deb on Ubuntu 24.04 x86_64. Usage: scripts/build.sh [workdir]
set -euo pipefail
HERE=$(cd "$(dirname "$0")/.." && pwd); W=$(realpath -m "${1:-$HERE/work}"); VER=10.0.0
mkdir -p "$W"; cd "$W"
for r in desktop-apps desktop-sdk core; do [ -d $r ] || git clone -q --depth 1 -b v$VER.169 https://github.com/ONLYOFFICE/$r; done
[ -f up.deb ] || curl -fL -o up.deb https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v$VER/onlyoffice-desktopeditors_amd64.deb
echo "2190edb4022a2ac2f6eee0f78815520f0e4ece1e8a1097c645a6f9b225c8b59c  up.deb" | sha256sum -c
rm -rf up stage build art; dpkg-deb -R up.deb up
# link the shell against the libraries shipped upstream
L=core/build/lib/linux_64; mkdir -p $L
for f in "$W"/up/opt/onlyoffice/desktopeditors/*.so* "$W"/up/opt/onlyoffice/desktopeditors/converter/*.so*; do ln -sf "$f" $L/; done
mkdir -p core/Common/3dParty/icu/linux_64/build
for l in uc data; do ln -sf /usr/lib/x86_64-linux-gnu/libicu$l.so.74 core/Common/3dParty/icu/linux_64/build/; done
python3 -I "$HERE/scripts/make_icons.py" art
git -C desktop-apps checkout -q -- .
python3 -I "$HERE/scripts/patch_source.py" desktop-apps
R=desktop-apps/win-linux/res/icons
cp art/logo_light.svg art/logo_dark.svg $R/
cp art/logo_light.svg $R/logo.svg
for s in "light:" "dark:"; do n=logo_${s%:}; for p in ":85" "@1.25x:106" "@1.5x:128" "@1.75x:149"; do rsvg-convert -w ${p#*:} art/$n.svg -o $R/$n${p%:*}.png; done; done
rsvg-convert -w 64 art/kryoffice.svg -o $R/app-icon_64.png
for n in 16 24 32 48 64 128 256; do rsvg-convert -w $n art/kryoffice.svg -o art/$n.png; done
convert art/16.png art/24.png art/32.png art/48.png art/64.png art/128.png art/256.png $R/desktopeditors.ico
export PRODUCT_VERSION=10.0.0 BUILD_NUMBER=1
mkdir build; (cd build; qmake ../desktop-apps/win-linux/ASCDocumentEditor.pro CONFIG+=release >qmake.log; make -j"$(nproc)" >make.log 2>&1) || { grep -E "error|Error" build/make.log | head; exit 1; }
BIN=$(find desktop-apps/win-linux/build -type f -name DesktopEditors -executable | head -1); test -n "$BIN"
# stage
S=$W/stage; A=$S/usr/share/kryoffice; mkdir -p $S/usr/share $S/usr/bin $S/usr/share/applications $S/usr/share/metainfo $S/usr/share/doc/kryoffice/source $S/DEBIAN
cp -a up/opt/onlyoffice/desktopeditors $A
install -m755 "$BIN" $A/DesktopEditors; strip $A/DesktopEditors
# bundled Qt is 5.9; the rebuilt shell needs the distribution Qt 5.15, so use that everywhere
rm -rf $A/libQt5*.so* $A/platforms $A/platformthemes $A/platforminputcontexts $A/imageformats $A/iconengines $A/mediaservice $A/playlistformats $A/printsupport $A/bearer $A/xcbglintegrations
python3 -I "$HERE/scripts/brand_runtime.py" $A
sed 's#/opt/onlyoffice/desktopeditors#/usr/share/kryoffice#g; s#onlyoffice-desktopeditors#kryoffice#g' up/usr/bin/onlyoffice-desktopeditors > $S/usr/bin/kryoffice
chmod 755 $S/usr/bin/kryoffice
cp "$HERE"/screwos/*.desktop $S/usr/share/applications/
MIME=$(sed -n 's/^MimeType=//p' up/usr/share/applications/onlyoffice-desktopeditors.desktop | sed 's#x-scheme-handler/oo-office;##')
sed -i "s#@MIME@#$MIME#" $S/usr/share/applications/org.kryvonix.kryoffice.desktop
cp "$HERE/screwos/org.kryvonix.kryoffice.metainfo.xml" $S/usr/share/metainfo/
for n in 16 24 32 48 64 128 256; do D=$S/usr/share/icons/hicolor/${n}x$n/apps; mkdir -p $D; for i in kryoffice kryoffice-writer kryoffice-sheets kryoffice-slides kryoffice-pdf; do rsvg-convert -w $n art/$i.svg -o $D/$i.png; done; done
cp up/usr/share/licenses/onlyoffice-desktopeditors/{LICENSE,3DPARTYLICENSE} $S/usr/share/doc/kryoffice/
cp "$HERE/README.md" "$HERE/BUILD.md" "$HERE/MODIFIED.md" $S/usr/share/doc/kryoffice/
git -C desktop-apps diff > $S/usr/share/doc/kryoffice/source/desktop-apps.patch
cp -r "$HERE/scripts" "$HERE/screwos" "$HERE/README.md" "$HERE/BUILD.md" "$HERE/MODIFIED.md" "$HERE/LICENSE" "$HERE/3DPARTYLICENSE" $S/usr/share/doc/kryoffice/source/
DEPS=$(sed -n 's/^Depends: //p' up/DEBIAN/control)
cat > $S/DEBIAN/control <<C
Package: kryoffice
Version: $VER-1kry1
Architecture: amd64
Maintainer: KRYVONIX <https://kryvonix.in>
Installed-Size: $(du -sk $S/usr | cut -f1)
Depends: $DEPS, libqt5core5t64, libqt5gui5t64, libqt5widgets5t64, libqt5network5t64, libqt5dbus5t64, libqt5printsupport5t64, libqt5svg5, libqt5x11extras5, libqt5multimedia5, libqt5multimediawidgets5, libqt5multimedia5-plugins, libnotify4
Section: editors
Priority: optional
Homepage: https://kryvonix.in
Description: KRYOFFICE office suite
 Documents, spreadsheets, presentations and PDF. A modified version of
 ONLYOFFICE Desktop Editors, licensed under the GNU AGPL v3.
C
printf '#!/bin/sh\nset -e\nupdate-desktop-database -q /usr/share/applications || true\ngtk-update-icon-cache -q -t /usr/share/icons/hicolor || true\n' > $S/DEBIAN/postinst; cp $S/DEBIAN/postinst $S/DEBIAN/postrm; chmod 755 $S/DEBIAN/post*
dpkg-deb --root-owner-group -Zxz -z6 --build $S kryoffice_${VER}-1kry1_amd64.deb
