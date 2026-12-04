"""Finalize the pinned static image after the translator's imports have been retired."""
import argparse
from collections import defaultdict
from pathlib import Path
import re
import sqlite3

from layout_ir import COMMENT, OPERATION, split_arguments
from port_globals import port_game_globals
from scan_layouts import BYTES, CPP, SCHEMA, SECTION, scan


STACK_GUARD_SLOT = ("swd", 0xdf494)


def rewrite_guard_loads(db, lifted):
    by_file = defaultdict(lambda: defaultdict(list))
    for file, line, operation, raw, origin, module, offset in db.execute("""
        SELECT f.file,m.line,m.operation,m.raw_address,m.origin,f.module,m.offset
        FROM memory m JOIN functions f USING(function)
        ORDER BY f.file,m.line,m.rowid
    """):
        guard = origin == "module" and (module, offset) == STACK_GUARD_SLOT
        if guard and operation != "LD32":
            raise ValueError(f"Unexpected stack guard access {operation} at {file}:{line}")
        by_file[file][line].append((operation, raw, guard))

    rewritten = 0
    updates = {}
    for file, lines in by_file.items():
        path = lifted / file
        source = path.read_text(encoding="utf-8").splitlines(keepends=True)
        changed = False
        for number, accesses in lines.items():
            if not any(guard for _, _, guard in accesses):
                continue
            line = source[number - 1]
            masked = COMMENT.sub(lambda match: " " * len(match[0]), line)
            macros = [match for match in OPERATION.finditer(masked)
                      if match[1] not in ("CALL", "CALLX", "SVC", "EXIT", "UNSUP")]
            for match, (operation, raw, guard) in reversed(list(zip(macros, accesses, strict=True))):
                if match[1] != operation:
                    raise ValueError(f"Changed operation at {file}:{number}")
                if not guard:
                    continue
                arguments = split_arguments(masked, match.end())
                if arguments != [raw]:
                    raise ValueError(f"Changed address at {file}:{number}")
                end = match.end()
                depth = 1
                while depth:
                    depth += (masked[end] == "(") - (masked[end] == ")")
                    end += 1
                reference = f"(B + {STACK_GUARD_SLOT[1]:#x}u) /* game stack canary */"
                line = line[:match.start()] + reference + line[end:]
                rewritten += 1
                changed = True
            source[number - 1] = line
        if changed:
            updates[path] = "".join(source)
    for path, source in updates.items():
        path.write_text(source, encoding="utf-8", newline="\n")
    if not rewritten:
        raise ValueError("No translated stack guard loads found")
    return rewritten


def clear_image_slots(image_path, bindings):
    """Remove the original placeholders while preserving the byte-run positions."""
    text = image_path.read_text(encoding="utf-8")
    sections = {match[1]: match for match in SECTION.finditer(text)}
    ranges = []
    for module in {module for module, _ in bindings}:
        words = {offset + byte for owner, offset in bindings if owner == module for byte in range(4)}
        for offset, key in BYTES.findall(sections[module + "_contents"][2]):
            match = sections[key]
            data = list(re.finditer(r"0x[0-9a-f]{2}\b", match[2]))
            start = int(offset, 16)
            for byte in words.intersection(range(start, start + len(data))):
                token = data[byte - start]
                if token[0] != "0x00":
                    ranges.append((match.start(2) + token.start(), match.start(2) + token.end()))
    chunks = []
    cursor = 0
    for start, end in sorted(ranges):
        chunks.extend((text[cursor:start], "0x00"))
        cursor = end
    chunks.append(text[cursor:])
    image_path.write_text("".join(chunks), encoding="utf-8", newline="\n")


def finalize_imports(lifted, image_path):
    with sqlite3.connect(":memory:") as db:
        db.executescript(SCHEMA)
        scan(db, image_path, lifted)
        module, offset = STACK_GUARD_SLOT
        remaining = list(db.execute("SELECT module, offset, addend, symbol, weak FROM imports"))
        if remaining != [(module, offset, 0, "__stack_chk_guard", 0)]:
            raise ValueError(f"Unconverted imports in the pinned image: {remaining}")
        # The old GOT entry becomes the canary word itself. The generated
        # address loads refer to the word directly and require no binding.
        rewritten = rewrite_guard_loads(db, lifted)
        retired_globals = port_game_globals(db, lifted, image_path)
        clear_image_slots(image_path, {STACK_GUARD_SLOT, *retired_globals})
        source = image_path.read_text(encoding="utf-8")
        declaration = ('[[maybe_unused]] constexpr StaticImport swd_imports[] = {\n'
                       '    {0xdf494, 0x0, "__stack_chk_guard", false},\n};\n\n')
        if source.count(declaration) != 1:
            raise ValueError("Expected only the pinned stack guard in the static import declaration")
        image_path.write_text(source.replace(declaration, ""), encoding="utf-8", newline="\n")
    print(f"0 import slots, {rewritten} direct stack canary address loads")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lifted", type=Path, default=CPP / "lifted")
    parser.add_argument("--image", type=Path, default=CPP / "static_images.cpp")
    args = parser.parse_args()
    finalize_imports(args.lifted, args.image)
