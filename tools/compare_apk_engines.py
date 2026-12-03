import argparse
import hashlib
import re
import sys
from collections import defaultdict
from pathlib import Path
from zipfile import BadZipFile, ZipFile

NATIVE_LIBRARY = re.compile(r"lib/([^/]+)/([^/]+\.so)")
ROOT = Path(__file__).resolve().parents[1]


def fingerprint(stream):
    digest = hashlib.sha256()
    for block in iter(lambda: stream.read(1024 * 1024), b""):
        digest.update(block)
    return digest.hexdigest()


def module_libraries():
    for group in ("engines", "games"):
        for library in sorted((ROOT / group).glob("*/src/main/jniLibs/*/*.so")):
            with library.open("rb") as stream:
                yield (library.parent.name, library.name), fingerprint(stream), str(library.relative_to(ROOT))


def apk_libraries(path):
    with ZipFile(path) as archive:
        for entry in sorted(archive.infolist(), key=lambda item: item.filename):
            match = NATIVE_LIBRARY.fullmatch(entry.filename)
            if match:
                with archive.open(entry) as stream:
                    yield match.groups(), fingerprint(stream)


def main():
    parser = argparse.ArgumentParser(
        description="Compare native libraries from local APKs with project modules and one another."
    )
    parser.add_argument("apk", type=Path, nargs="+")
    args = parser.parse_args()

    known = defaultdict(dict)
    for key, digest, owner in module_libraries():
        known[key][digest] = owner

    for path in args.apk:
        print(path)
        count = 0
        try:
            for key, digest in apk_libraries(path):
                abi, name = key
                versions = known[key]
                if digest in versions:
                    status = f"identical to {versions[digest]}"
                elif versions:
                    status = "same filename and ABI, different bytes"
                else:
                    status = "new filename or ABI"
                print(f"  {abi}/{name}  {digest}  {status}")
                versions.setdefault(digest, str(path))
                count += 1
        except (OSError, BadZipFile) as error:
            parser.exit(1, f"{error}\n")
        if not count:
            print("  No native libraries found.")


if __name__ == "__main__":
    sys.exit(main())
