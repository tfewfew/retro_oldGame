"""Generate ARMv7-to-C sources and build the Android ARM64 game library."""
import argparse
import hashlib
import io
import os
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from elf_imports import audit_table

HERE = Path(__file__).resolve().parent
ARMBAT = ("https://github.com/dima-xd/armbat.git", "cd8aa37bfc243ec54274f57b70b1607cfedc0193")
DROIDLIFT = ("https://github.com/thedankest/droidlift.git", "71df8d4157b5ebb17cffc14230bff2dea5eb4a64")
NDK_VERSION = "29.0.14206865"

LIBRARIES = {
    "libSDL2.so": ("sdl", 12, "e531c99bac667971ebc1c73e92036d526294ec4503a510d5ced2f1879defc39b"),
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


def overlay(armbat, work):
    patch = HERE / "armbat.patch"
    source = work / ("armbat-" + hashlib.sha256(patch.read_bytes()).hexdigest()[:16])
    if not source.exists():
        with TemporaryDirectory(dir=work) as staging:
            copy = Path(staging) / "armbat"
            shutil.copytree(armbat, copy, ignore=shutil.ignore_patterns(".git"))
            env = dict(os.environ, GIT_CEILING_DIRECTORIES=str(staging))
            run("git", "apply", "--ignore-space-change", patch, cwd=copy, env=env)
            copy.replace(source)
    return source


def build_recompiler(droidlift, work, zig):
    tool = work / ("droidlift-recomp.exe" if os.name == "nt" else "droidlift-recomp")
    if tool.exists():
        return tool
    core = droidlift / "core/src"
    source = droidlift / "recomp/src"
    with TemporaryDirectory(dir=work) as scratch:
        scratch = Path(scratch)
        cc = (zig, "cc") if zig else (os.environ.get("CC", "cc"),)
        cxx = (zig, "c++") if zig else (os.environ.get("CXX", "c++"),)
        objects = []
        for stem in ("game_patches", "patches_none"):
            obj = scratch / (stem + ".o")
            run(*cc, "-std=c11", "-O2", "-c", core / (stem + ".c"), "-o", obj)
            objects.append(obj)
        # Match the upstream LP64 scores on Windows, where long is 32 bits.
        program = (source / "program.cpp").read_text(encoding="utf-8")
        program = program.replace("long score[2]", "int64_t score[2]")
        program = program.replace("1L <<", "1LL <<").replace("long(r.n_", "int64_t(r.n_")
        fixed = scratch / "program.cpp"
        fixed.write_text(program, encoding="utf-8")
        other = sorted(file for file in source.glob("*.cpp") if file.name != fixed.name)
        run(*cxx, "-std=c++20", "-O2", "-I", core, "-I", source,
            *other, fixed, *objects, "-o", scratch / tool.name)
        (scratch / tool.name).replace(tool)
    return tool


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


def generate(libraries, tool, work, assets):
    generated = work / "generated"
    generated.mkdir(exist_ok=True)
    with TemporaryDirectory(dir=work) as staging:
        staging = Path(staging)
        for name, (prefix, shards, _) in LIBRARIES.items():
            path = staging / name
            path.write_bytes(libraries[name])
            run(tool, "--elf", path, "--out", staging, "--prefix", prefix,
                "--soname", name, "--all", "--shards", shards)
        for file in staging.iterdir():
            if file.suffix in (".c", ".h", ".txt"):
                write_changed(generated / file.name, file.read_bytes())
    write_changed(generated / "swd-imports.inc", audit_table(libraries).encode("ascii"))
    # The guest linker needs the ARM32 data, relocations and fallback code.
    # Android's loader never loads these entries as application libraries.
    buffer = io.BytesIO()
    with ZipFile(buffer, "w", ZIP_DEFLATED) as payload:
        for name, data in libraries.items():
            entry = ZipInfo("lib/armeabi-v7a/" + name)
            payload.writestr(entry, data, compress_type=ZIP_DEFLATED)
    assets.mkdir(parents=True, exist_ok=True)
    write_changed(assets / "swd3e-guest.zip", buffer.getvalue())
    return generated


def main():
    parser = argparse.ArgumentParser()
    for option in ("apk", "upstream", "work", "assets", "jni", "ndk", "cmake", "ninja"):
        parser.add_argument("--" + option, required=True, type=Path)
    parser.add_argument("--zig", type=Path)
    args = parser.parse_args()
    for key, path in vars(args).items():
        if path is not None:
            setattr(args, key, path.resolve())
    version = args.ndk / "source.properties"
    if not version.is_file() or NDK_VERSION not in version.read_text(encoding="utf-8"):
        raise ValueError(f"Android NDK {NDK_VERSION} is required: {args.ndk}")
    if os.name == "nt" and args.zig is None:
        raise ValueError("Specify Zig 0.15.2 using retro.swdZig on Windows")
    libraries = inputs(args.apk)
    args.work.mkdir(parents=True, exist_ok=True)
    droidlift = upstream(args.upstream, "droidlift", *DROIDLIFT)
    armbat = overlay(upstream(args.upstream, "armbat", *ARMBAT, submodules=True), args.work)
    tool = build_recompiler(droidlift, args.work, args.zig)
    generated = generate(libraries, tool, args.work, args.assets)
    notices = args.assets / "tianzhihen-licenses"
    notices.mkdir(exist_ok=True)
    for name, source in {
        "Armbat-LICENSE.txt": armbat / "LICENSE",
        "Armbat-NOTICE.txt": armbat / "NOTICE",
        "Bionic-NOTICE.txt": armbat / "runtime/sysroot/NOTICE",
        "Boost-LICENSE.txt": armbat / "third_party/boost/LICENSE_1_0.txt",
        "droidlift-LICENSE.txt": droidlift / "LICENSE",
    }.items():
        write_changed(notices / name, source.read_bytes())
    toolchain_key = hashlib.sha256(str(args.ndk).encode("utf-8")).hexdigest()[:10]
    build = args.work / ("android-" + toolchain_key)
    run(args.cmake, "-S", HERE, "-B", build, "-G", "Ninja",
        f"-DCMAKE_MAKE_PROGRAM={args.ninja.as_posix()}",
        f"-DCMAKE_TOOLCHAIN_FILE={(args.ndk / 'build/cmake/android.toolchain.cmake').as_posix()}",
        "-DANDROID_ABI=arm64-v8a", "-DANDROID_PLATFORM=android-28", "-DANDROID_STL=c++_static",
        "-DCMAKE_BUILD_TYPE=Release", f"-DPython3_EXECUTABLE={Path(sys.executable).as_posix()}",
        f"-DSWD_ARMBAT={armbat.as_posix()}", f"-DSWD_DROIDLIFT={droidlift.as_posix()}",
        f"-DSWD_GENERATED={generated.as_posix()}")
    run(args.cmake, "--build", build, "--target", "swd3e_aot", "--parallel",
        min(10, os.cpu_count() or 1))
    destination = args.jni / "arm64-v8a" / "libswd3e_aot.so"
    destination.parent.mkdir(parents=True, exist_ok=True)
    strip_name = "llvm-strip.exe" if os.name == "nt" else "llvm-strip"
    strip = next((args.ndk / "toolchains/llvm/prebuilt").glob("*/bin/" + strip_name))
    run(strip, "--strip-unneeded", "-o", destination, build / destination.name)


if __name__ == "__main__":
    main()
