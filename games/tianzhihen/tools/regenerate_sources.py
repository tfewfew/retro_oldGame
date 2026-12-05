"""Refresh the checked-in C sources from the supported ARMv7 game release."""
import argparse
import os
from pathlib import Path
from tempfile import TemporaryDirectory

from source_inputs import HERE, LIBRARIES, inputs, run, upstream, write_changed
from bind_imports import finalize_imports
from extract_static import BASES, generate_static
from got_catalog import GAME_LIBRARY, read_original_got, write_got_catalog
from port_android import port_android
from port_execution import port_execution
from port_static_references import port_static_references

DROIDLIFT = ("https://github.com/thedankest/droidlift.git", "71df8d4157b5ebb17cffc14230bff2dea5eb4a64")


def build_recompiler(droidlift, scratch, zig):
    tool = scratch / ("droidlift-recomp.exe" if os.name == "nt" else "droidlift-recomp")
    core = droidlift / "core/src"
    sources = droidlift / "recomp/src"
    cc = (zig, "cc") if zig else (os.environ.get("CC", "cc"),)
    cxx = (zig, "c++") if zig else (os.environ.get("CXX", "c++"),)
    objects = []
    for stem in ("game_patches", "patches_none"):
        obj = scratch / (stem + ".o")
        run(*cc, "-std=c11", "-O2", "-c", core / (stem + ".c"), "-o", obj)
        objects.append(obj)

    # Match upstream LP64 scores on Windows, where long is 32 bits.
    program = (sources / "program.cpp").read_text(encoding="utf-8")
    program = program.replace("long score[2]", "int64_t score[2]")
    program = program.replace("1L <<", "1LL <<").replace("long(r.n_", "int64_t(r.n_")
    fixed = scratch / "program.cpp"
    fixed.write_text(program, encoding="utf-8")
    other = sorted(file for file in sources.glob("*.cpp") if file.name != fixed.name)
    run(*cxx, "-std=c++20", "-O2", "-I", core, "-I", sources,
        *other, fixed, *objects, "-o", tool)
    return tool


def copy_sources(staged, droidlift, output):
    output.mkdir(parents=True, exist_ok=True)
    for file in staged.iterdir():
        if file.suffix in (".c", ".cpp", ".h", ".txt", ".def"):
            source = file.read_bytes().replace(b"\r\n", b"\n")
            write_changed(output / file.name, source.rstrip(b"\n") + b"\n")

    runtime = output / "runtime"
    runtime.mkdir(exist_ok=True)
    for name in ("rc_gen.h", "rc_runtime.h"):
        source = (HERE / "lifted/runtime" / name).read_bytes()
        write_changed(runtime / name, source)
    write_changed(runtime / "LICENSE", (droidlift / "LICENSE").read_bytes().replace(b"\r\n", b"\n"))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apk", type=Path, required=True)
    parser.add_argument("--upstream", type=Path, default=Path(".local/tianzhihen/upstream"))
    parser.add_argument("--output", type=Path, default=HERE / "lifted")
    parser.add_argument("--static-output", type=Path, default=HERE / "static_images.cpp")
    parser.add_argument("--zig", type=Path)
    args = parser.parse_args()
    if os.name == "nt" and not args.zig:
        parser.error("--zig is required on Windows")
    libraries = inputs(args.apk)
    droidlift = upstream(args.upstream.resolve(), "droidlift", *DROIDLIFT)
    with TemporaryDirectory() as directory:
        scratch = Path(directory)
        tool = build_recompiler(droidlift, scratch, args.zig.resolve() if args.zig else None)
        staged = scratch / "lifted"
        staged.mkdir()
        for name, (prefix, shards, _) in LIBRARIES.items():
            if name not in BASES:
                continue
            elf = scratch / name
            elf.write_bytes(libraries[name])
            run(tool, "--elf", elf, "--out", staged, "--prefix", prefix,
                "--soname", name, "--all", "--shards", shards)
        # The memory image masks bytes using the original translator's instruction census.
        generate_static(libraries, staged, args.static_output)
        for source in staged.iterdir():
            if source.suffix in (".c", ".h", ".txt"):
                data = source.read_bytes().replace(b"Derived from the game binary: never commit.",
                                                   b"Derived from the pinned ARMv7 ELF.", 1)
                write_changed(source, data)
        fixes = Path(__file__).with_name("lifted-fixes.patch").resolve()
        run("git", "-C", staged, "apply", "--ignore-space-change",
            "--exclude=image_*", "--exclude=mixer_*", "--exclude=smpeg_*", "--exclude=ttf_*", fixes)
        port_android(staged, args.static_output)
        finalize_imports(staged, args.static_output)
        port_execution(staged)
        got = read_original_got(libraries[GAME_LIBRARY])
        port_static_references(staged, args.static_output, got)
        write_got_catalog(got, args.static_output, staged)
        copy_sources(staged, droidlift, args.output)


if __name__ == "__main__":
    main()
