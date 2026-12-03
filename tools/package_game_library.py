"""Pack game directories matching the APK's game library catalog."""
import argparse
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path, help="directory containing games/<game ID>/")
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    catalog_path = Path(__file__).resolve().parents[1] / "app/src/main/assets/game-library.json"
    catalog = json.loads(catalog_path.read_text(encoding="utf-8"))
    manifest = {key: catalog[key] for key in ("formatVersion", "libraryVersion")}
    manifest["games"] = {}
    archive_files = []
    for directory in sorted((args.directory / "games").iterdir()):
        if directory.name not in catalog["games"] or directory.is_symlink() or not directory.is_dir():
            parser.error(f"Unknown game directory: {directory}")
        files = {}
        for file in sorted(directory.rglob("*")):
            relative = file.relative_to(directory).as_posix()
            if file.is_symlink() or "\\" in relative or ":" in relative:
                parser.error(f"Unsupported game file path: {file}")
            archive_name = f"games/{directory.name}/{relative}"
            if file.is_file():
                files[relative] = file.stat().st_size
                archive_files.append((file, archive_name))
            elif file.is_dir() and not any(file.iterdir()):
                archive_files.append((file, archive_name + "/"))
        for required in catalog["games"][directory.name]:
            if not files.get(required, 0):
                parser.error(f"Missing game file: {directory / required}")
        manifest["games"][directory.name] = {"files": len(files), "bytes": sum(files.values())}
    if not archive_files:
        parser.error("At least one game is required")

    encoded_manifest = json.dumps(manifest, indent=2) + "\n"
    args.output.parent.mkdir(parents=True, exist_ok=True)
    staging = args.output.with_name(args.output.name + ".part")
    with staging.open("xb") as output:
        try:
            with ZipFile(output, "w", compression=ZIP_DEFLATED, compresslevel=1) as archive:
                archive.writestr("manifest.json", encoded_manifest)
                for file, name in archive_files:
                    archive.write(file, name)
        except BaseException:
            output.close()
            staging.unlink()
            raise
    staging.replace(args.output)
    (args.directory / "manifest.json").write_text(encoded_manifest, encoding="utf-8")


if __name__ == "__main__":
    main()
