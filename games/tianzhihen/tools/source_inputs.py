from pathlib import Path
import hashlib
import os
import subprocess
from zipfile import ZipFile

HERE = Path(__file__).resolve().parents[1] / "src/main/cpp"
SWD_GOT_START = 0xdf474
SWD_GOT_END = 0xe1000
SWD_GOT_BASE = 0xe0cd8  # DT_PLTGOT in the pinned ARMv7 ELF.


LIBRARIES = {
    "libSDL2_image.so": ("image", 6, "9f36b16619ac6377b6b38ede88aba8efd63dfb373f1dc660f736554f892caf54"),
    "libSDL2_mixer.so": ("mixer", 6, "da416d9e2684702d91ef82179d9c5a520f3e3e6f6f04c5ce23d65fff395f8975"),
    "libSDL2_ttf.so": ("ttf", 6, "98bc9ecbeec03bc7f53a4038ec7266673e81171147ede13ce9d324cedc76fc10"),
    "libSWD3E.so": ("swd", 32, "5bd067a0a2c791fdc70cd4983c017be26e21955a6fdaa6c6a29c702f96837ef8"),
    "libsmpeg2.so": ("smpeg", 6, "f9c23f29db22b14e4cf90fd1eb767aa5e69f781ee51055eed255e637b0ab764d"),
}


def run(*args, **kwargs):
    return subprocess.run([str(arg) for arg in args], check=True, **kwargs)


def upstream(cache, name, origin, revision, submodules=False):
    path = cache / name
    path.mkdir(parents=True, exist_ok=True)
    git = ("git", "-C", path)
    if not (path / ".git").exists():
        run(*git, "init", "--quiet")
        run(*git, "remote", "add", "origin", origin)
    remote = run(*git, "remote", "get-url", "origin", capture_output=True, text=True)
    if remote.stdout.strip() != origin:
        raise ValueError(f"Unexpected origin in {path}")
    head = subprocess.run([*map(str, git), "rev-parse", "HEAD"], capture_output=True, text=True)
    if head.returncode != 0:
        run(*git, "fetch", "--depth", "1", "origin", revision)
        run(*git, "checkout", "--detach", revision)
    elif head.stdout.strip() != revision:
        raise ValueError(f"Unexpected revision in {path}")
    if submodules:
        status = run(*git, "submodule", "status", "--recursive", capture_output=True, text=True)
        if any(line.startswith(("-", "+", "U")) for line in status.stdout.splitlines()):
            run(*git, "submodule", "update", "--init", "--recursive", "--depth", "1")
    return path


def inputs(apk):
    with ZipFile(apk) as archive:
        libraries = {name: archive.read("lib/armeabi-v7a/" + name) for name in LIBRARIES}
    for name, data in libraries.items():
        if hashlib.sha256(data).hexdigest() != LIBRARIES[name][2]:
            raise ValueError(f"{name} does not match the supported ARMv7 game release")
    return libraries


def write_changed(path, data):
    if not path.exists() or path.read_bytes() != data:
        path.write_bytes(data)
