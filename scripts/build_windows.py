#!/usr/bin/env python3
"""Build portable KRYOFFICE for Windows x64. Run from a VS x64 prompt with Qt 5.15.2 qmake on PATH."""
import hashlib, os, pathlib, shutil, subprocess, sys, urllib.request, zipfile
import pefile

HERE = pathlib.Path(__file__).resolve().parent.parent
W = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else HERE / "work").resolve()
TAG = "v10.0.0.169"
URL = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v10.0.0/DesktopEditors_x64.zip"
SHA = "54979d04f1cdca56deb0c62e0356355a45f392cdb54f04f6b7e436b1f44c3605"

def run(*cmd, **kw):
    print("+", " ".join(map(str, cmd)), flush=True)
    subprocess.run([str(c) for c in cmd], check=True, **kw)

W.mkdir(parents=True, exist_ok=True)
for r in ("desktop-apps", "desktop-sdk", "core"):
    if not (W / r).exists():
        run("git", "-c", "core.autocrlf=false", "clone", "-q", "--depth", "1", "-b", TAG,
            f"https://github.com/ONLYOFFICE/{r}", W / r)

zp = W / "upstream.zip"
if not zp.exists():
    urllib.request.urlretrieve(URL, zp)
h = hashlib.sha256()
with open(zp, "rb") as f:
    for block in iter(lambda: f.read(1 << 20), b""):
        h.update(block)
if h.hexdigest() != SHA:
    sys.exit("upstream zip checksum mismatch: " + h.hexdigest())
stage = W / "KRYOFFICE"
shutil.rmtree(stage, ignore_errors=True)
zipfile.ZipFile(zp).extractall(stage)

# import libraries generated from the shipped DLLs
libdir = W / "core/build/lib/win_64"
libdir.mkdir(parents=True, exist_ok=True)
for name in ("PdfFile", "DjVuFile", "XpsFile", "OFDFile", "UnicodeConverter", "hunspell", "ooxmlsignature",
             "kernel", "kernel_network", "graphics", "ascdocumentscore", "qtascdocumentscore", "videoplayer"):
    dll = stage / f"{name}.dll"
    if not dll.exists():
        dll = stage / "converter" / f"{name}.dll"
    pe = pefile.PE(str(dll))
    lines = [f"LIBRARY {name}.dll", "EXPORTS"]
    for sym in pe.DIRECTORY_ENTRY_EXPORT.symbols:
        if not sym.name:
            continue
        sec = pe.get_section_by_rva(sym.address)
        data = sec is not None and not sec.Characteristics & 0x20000000  # not executable
        lines.append(sym.name.decode() + (" DATA" if data else ""))
    d = libdir / f"{name}.def"
    d.write_text("\n".join(lines) + "\n")
    run("lib", "/nologo", "/machine:x64", f"/def:{d}", f"/out:{libdir / (name + '.lib')}")

apps = W / "desktop-apps"
run("git", "-C", apps, "checkout", "-q", "--", ".")
run(sys.executable, HERE / "scripts/patch_source.py", apps)
for f in (HERE / "branding/icons").iterdir():
    shutil.copy(f, apps / "win-linux/res/icons" / f.name)

build = W / "build"
shutil.rmtree(build, ignore_errors=True)
build.mkdir()
env = dict(os.environ, PRODUCT_VERSION="10.0.0", BUILD_NUMBER="1")
run("qmake", apps / "win-linux/ASCDocumentEditor.pro", "CONFIG+=release", "CONFIG+=libvlc",
    "QMAKE_CXXFLAGS+=/utf-8", cwd=build, env=env)
run("nmake", "/NOLOGO", cwd=build, env=env)
exes = [p for d in (build, apps / "win-linux") for p in d.rglob("DesktopEditors.exe")]
if not exes:
    sys.exit("built DesktopEditors.exe not found")
shutil.copy(exes[0], stage / "editors.exe")

# upstream launcher and updater are not used
for f in ("DesktopEditors.exe", "updatesvc.exe"):
    (stage / f).unlink(missing_ok=True)
run(sys.executable, HERE / "scripts/brand_runtime.py", stage)
shutil.copy(HERE / "branding/windows/kryoffice.ico", stage / "app.ico")

for exe, ico, arg in (("KRYOFFICE", "kryoffice", ""), ("KRY Writer", "kryoffice-writer", "--new:word"),
                      ("KRY Sheets", "kryoffice-sheets", "--new:cell"),
                      ("KRY Slides", "kryoffice-slides", "--new:slide"), ("KRY PDF", "kryoffice-pdf", "")):
    t = W / "launch" / ico
    t.mkdir(parents=True, exist_ok=True)
    shutil.copy(HERE / "branding/windows" / f"{ico}.ico", t / "app.ico")
    (t / "app.rc").write_text('1 ICON "app.ico"\n')
    (t / "arg.h").write_text(f'#define LAUNCH_ARG L"{arg}"\n')
    run("rc", "/nologo", "app.rc", cwd=t)
    run("cl", "/nologo", "/O2", "/MT", "/FIarg.h", "/I.", HERE / "windows/launcher.c", "app.res",
        "user32.lib", f"/Fe:{stage / (exe + '.exe')}", "/link", "/SUBSYSTEM:WINDOWS", cwd=t)

for f in ("LICENSE", "3DPARTYLICENSE", "README.md", "MODIFIED.md"):
    shutil.copy(HERE / f, stage / f)
src = stage / "source"
src.mkdir(exist_ok=True)
(src / "desktop-apps.patch").write_bytes(subprocess.check_output(["git", "-C", str(apps), "diff"]))
print("built", stage)
