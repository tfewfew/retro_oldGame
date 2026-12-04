"""Build the in-tree Tianzhihen native sources for Android ARM64."""
import argparse
import hashlib
import os
from pathlib import Path
import subprocess

CPP = Path(__file__).resolve().parents[1] / "src/main/cpp"
NDK_VERSION = "29.0.14206865"


def run(*args):
    subprocess.run([str(arg) for arg in args], check=True)


def write_changed(path, data):
    if not path.exists() or path.read_bytes() != data:
        path.write_bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("work", "assets", "jni", "ndk", "cmake", "ninja"):
        parser.add_argument("--" + option, required=True, type=Path)
    args = parser.parse_args()
    for key, path in vars(args).items():
        setattr(args, key, path.resolve())
    version = args.ndk / "source.properties"
    if not version.is_file() or NDK_VERSION not in version.read_text(encoding="utf-8"):
        raise ValueError(f"Android NDK {NDK_VERSION} is required: {args.ndk}")

    toolchain_key = hashlib.sha256(str(args.ndk).encode("utf-8")).hexdigest()[:10]
    build = args.work / f"source-arm64-{toolchain_key}"
    run(args.cmake, "-S", CPP, "-B", build, "-G", "Ninja",
        f"-DCMAKE_MAKE_PROGRAM={args.ninja.as_posix()}",
        f"-DCMAKE_TOOLCHAIN_FILE={(args.ndk / 'build/cmake/android.toolchain.cmake').as_posix()}",
        "-DANDROID_ABI=arm64-v8a", "-DANDROID_PLATFORM=android-28", "-DANDROID_STL=c++_static",
        "-DCMAKE_BUILD_TYPE=Release")
    run(args.cmake, "--build", build, "--target", "swd3e_aot", "--parallel",
        min(10, os.cpu_count() or 1))

    destination = args.jni / "arm64-v8a" / "libswd3e_aot.so"
    destination.parent.mkdir(parents=True, exist_ok=True)
    strip_name = "llvm-strip.exe" if os.name == "nt" else "llvm-strip"
    strip = next((args.ndk / "toolchains/llvm/prebuilt").glob("*/bin/" + strip_name))
    run(strip, "--strip-unneeded", "-o", destination, build / destination.name)

    # Remove the package emitted by older builds when reusing a build directory.
    (args.assets / "swd3e-guest.zip").unlink(missing_ok=True)
    notices = args.assets / "tianzhihen-licenses"
    notices.mkdir(parents=True, exist_ok=True)
    for filename in ("Bionic-NOTICE.txt", "Boost-LICENSE.txt"):
        (notices / filename).unlink(missing_ok=True)
    for filename, source in {
        "Armbat-LICENSE.txt": CPP / "armbat/LICENSE",
        "Armbat-NOTICE.txt": CPP / "armbat/NOTICE",
        "droidlift-LICENSE.txt": CPP / "lifted/runtime/LICENSE",
        "SDL2-LICENSE.txt": CPP / "third_party/sdl2/LICENSE.txt",
    }.items():
        write_changed(notices / filename, source.read_bytes())


if __name__ == "__main__":
    main()
