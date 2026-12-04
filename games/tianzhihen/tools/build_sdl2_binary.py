"""Rebuild the pinned SDL2 Android library that Tianzhihen imports."""
import argparse
import hashlib
import os
from pathlib import Path
import re
import tarfile
from urllib.request import urlretrieve

from build import CPP, NDK_VERSION, run


RELEASE = "SDL2-2.0.4"
URL = f"https://www.libsdl.org/release/{RELEASE}.tar.gz"
SOURCE_SHA256 = "da55e540bf6331824153805d58b590a29c39d2d506c6d02fa409aedeab21174b"
OUTPUT = CPP.parent / "jniLibs/arm64-v8a/libSDL2_tianzhihen.so"


def cmake_source(source):
    makefile = (source / "Android.mk").read_text(encoding="utf-8")
    source_list = makefile.split("LOCAL_SRC_FILES :=", 1)[1].split("LOCAL_CFLAGS", 1)[0]
    names = set()
    for pattern in re.findall(r"\$\(LOCAL_PATH\)/(src/[^)\s]+)", source_list):
        if pattern.startswith("src/test/"):
            continue
        names.update(path.relative_to(source.parent).as_posix()
                     for path in source.glob(pattern.removesuffix(".arm")))
    sources = "\n    ".join(sorted(names))
    return f"""cmake_minimum_required(VERSION 3.24)
project(tianzhihen_sdl2 LANGUAGES C)
add_library(SDL2_tianzhihen SHARED
    {sources}
)
target_include_directories(SDL2_tianzhihen PRIVATE {RELEASE}/include)
target_compile_definitions(SDL2_tianzhihen PRIVATE GL_GLEXT_PROTOTYPES)
target_compile_options(SDL2_tianzhihen PRIVATE -Wno-error=implicit-function-declaration
    -Wno-error=incompatible-function-pointer-types -Wno-error=int-conversion)
target_link_libraries(SDL2_tianzhihen PRIVATE dl GLESv1_CM GLESv2 log android m)
target_link_options(SDL2_tianzhihen PRIVATE -Wl,--no-undefined)
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("work", "ndk", "cmake", "ninja"):
        parser.add_argument("--" + option, required=True, type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    work, ndk = args.work.resolve(), args.ndk.resolve()
    if NDK_VERSION not in (ndk / "source.properties").read_text(encoding="utf-8"):
        parser.error(f"Android NDK {NDK_VERSION} is required")
    work.mkdir(parents=True, exist_ok=True)
    archive = work / f"{RELEASE}.tar.gz"
    if not archive.is_file():
        urlretrieve(URL, archive)
    if hashlib.sha256(archive.read_bytes()).hexdigest() != SOURCE_SHA256:
        parser.error(f"SDL2 source checksum does not match {archive}")
    with tarfile.open(archive, "r:gz") as release:
        release.extractall(work, filter="data")
    source = work / RELEASE
    android = source / "src/core/android/SDL_android.c"
    android.write_bytes(android.read_bytes().replace(b"Java_org_libsdl_app_", b"TianzhihenSDL_"))
    (work / "CMakeLists.txt").write_text(cmake_source(source), encoding="utf-8", newline="\n")
    build = work / "build"
    run(args.cmake.resolve(), "-S", work, "-B", build, "-G", "Ninja",
        f"-DCMAKE_MAKE_PROGRAM={args.ninja.resolve().as_posix()}",
        f"-DCMAKE_TOOLCHAIN_FILE={(ndk / 'build/cmake/android.toolchain.cmake').as_posix()}",
        "-DANDROID_ABI=arm64-v8a", "-DANDROID_PLATFORM=android-28", "-DCMAKE_BUILD_TYPE=Release")
    run(args.cmake.resolve(), "--build", build, "--target", "SDL2_tianzhihen", "--parallel",
        min(10, os.cpu_count() or 1))
    strip_name = "llvm-strip.exe" if os.name == "nt" else "llvm-strip"
    strip = next((ndk / "toolchains/llvm/prebuilt").glob("*/bin/" + strip_name))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    run(strip, "--strip-unneeded", "-o", args.output, build / OUTPUT.name)
    print(f"{args.output} SHA-256 {hashlib.sha256(args.output.read_bytes()).hexdigest()}")


if __name__ == "__main__":
    main()
