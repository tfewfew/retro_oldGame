"""Fold verified reads of the original read-only address slots."""

from collections import defaultdict
import re
import sqlite3
import struct

from bind_imports import STACK_GUARD_SLOT
from layout_ir import COMMENT, OPERATION, split_arguments
from port_exceptions import (EXCEPTION_SECTION_POOLS, EXCEPTION_SECTION_SLOTS, LEGACY_EXCEPTION_CODE,
                             LEGACY_RTTI_DATA, LEGACY_RTTI_SLOTS, NATIVE_EXCEPTIONS)
from port_files import port_file_scratch
from port_fx_callbacks import FX_CALLBACK_SLOTS, FX_TABLE_SLOT, port_fx_callbacks
from port_globals import BLIT_GLOBALS, port_blit_globals
from port_got_slots import (MOD_PATH_SLOT, port_mod_path_prefix, retired_callback_regions, retired_cursor_regions,
                            unused_got_regions)
from port_lookup_tables import LOOKUP_RETIRED_POOLS, TABLES
from port_menu_callbacks import port_menu_callbacks
from port_pixel_callbacks import CALLBACK_SLOTS, port_pixel_callbacks
from port_save_slots import TIMESTAMP_TEMPLATE, TIMESTAMP_TEMPLATE_ADDRESS
from port_scalar_globals import port_scalar_globals
from port_static_branches import port_static_branches, read_word
from scan_layouts import BYTES, SCHEMA, SECTION, catalog, scan
from source_inputs import SWD_GOT_END, SWD_GOT_START, write_changed


# These loads add the original GOT base to a literal that passes through a
# stack slot. Stores through other pointers prevent the general trace from
# carrying the literal to the load. Each offset was checked along its block.
STACK_GOT_LOADS = {
    # arlePak stores the GOT base at SP + 0x1c before choosing a packing mode.
    0x3114c: ("(r1 + r3)", 0xdf534),
    0x31174: ("(r7 + r1)", 0xdf538),
    0x3117c: ("(r7 + r2)", 0xdf53c),
    0x31308: ("(r1 + r3)", 0xdf534),
    0x3132e: ("(r7 + r0)", 0xdf538),
    0x31336: ("(r7 + r1)", 0xdf540),
    0x3133a: ("(r7 + r2)", 0xdf544),
    0x31358: ("(r7 + r3)", 0xdf53c),
    # Blit_PS_Normal spills the base at 0x33e66, after earlier uses of the slot.
    0x33e88: ("(r8 + r3)", 0xdf6c8),
    0x33e8e: ("(r8 + r2)", 0xdf698),
    0x33ea4: ("(r8 + r2)", 0xdf6cc),
    0x33eda: ("(r8 + r2)", 0xdf6d4),
    0x33ede: ("(r8 + r5)", 0xdf6d0),
    0x33f00: ("(r8 + r7)", 0xdf6d8),
    0x33fe2: ("(r8 + r12)", 0xdf6dc),
    # The shadow blitters keep DT_PLTGOT in r9 across the deque constructor.
    0x4229a: ("(r9 + r0)", 0xdf688),
    0x422c6: ("(r9 + r3)", 0xdf684),
    0x42a52: ("(r9 + r0)", 0xdf688),
    0x42a7c: ("(r9 + r3)", 0xdf684),
    0x6ec02: ("(r9 + r0)", 0xdfb08),  # MagicItemName
    0x6fef0: ("(r4 + r7)", 0xdfc58),  # ActiveMan
    0xb1d5c: ("(r4 + r0)", 0xe08e0),  # TotalProp
    # The opening script saves DT_PLTGOT at 0xc3d46 for the font setup.
    0xc44e6: ("(r8 + r2)", 0xdf7ac),  # SysWidth
    0xc44ea: ("(r8 + r3)", 0xdf7b0),  # SysHeight
    # The map frame saves r11 at 0xc9baa and restores it at 0xc9d9c.
    0xc9e7c: ("(r11 + r3)", 0xe0c0c),  # gMapLayCycle
    0xc9ea4: ("(r11 + r0)", 0xe0c10),  # mLayerInc
}
FONT_NAME_SLOTS = (0xe1a44, 0xe1a48)
UNUSED_CACHE_FILENAME_SLOT = 0xe6714
# These epilogues dereference the canary address saved in their own frame.
# The address trace drops caller-frame values across calls and aliased stores.
SAVED_CANARY_READS = frozenset((
    0x307c2, 0x30914, 0x4e14a, 0x506d0, 0x511da, 0x52b3e, 0x53b0c,
    0x73936, 0x73df8, 0x74174, 0x744e8, 0x74e5e, 0x761aa, 0x76470, 0x765c0,
    0x771e8, 0x774ac, 0x77d28, 0x78990, 0x78c98, 0x79004, 0x7968e, 0x79b06,
    0x79ef6, 0x98fc2, 0x9997a, 0x9b938, 0xb7490, 0xb9f04, 0xba358, 0xba900,
    0xc44fc, 0xc88c0, 0xc8fe2, 0xca946, 0xcce6c,
))


def original_value(module, offset):
    if (module.name, offset) == STACK_GUARD_SLOT:
        return "swd_stack_canary"
    if offset == 0xe1a48:
        return "swd_game_offset(swd_default_font_name)"
    value = read_word(module.initial, offset, 4)
    if module.base <= value < module.base + module.size:
        target = value - module.base
        names = module.globals.get(target)
        label = f" /* {names[0]} */" if names and re.fullmatch(r"[A-Za-z_]\w*", names[0]) else ""
        return f"(B + {target:#x}u){label}"
    return f"{value:#x}u"


def fold_got_loads(db, module, lifted, check_stack_slots):
    by_file = defaultdict(lambda: defaultdict(list))
    stack_sites = set()
    canary_sites = set()
    for file, line, pc, op, raw, origin, offset in db.execute("""
        SELECT f.file, m.line, m.pc, m.operation, m.raw_address, m.origin, m.offset
        FROM memory m JOIN functions f USING(function)
        ORDER BY f.file, m.line, m.rowid
    """):
        value = None
        if check_stack_slots and pc in STACK_GOT_LOADS:
            operand, offset = STACK_GOT_LOADS[pc]
            if op != "LD32" or raw != operand:
                raise ValueError(f"Changed stack-derived address-table instruction at {pc:#x}")
            stack_sites.add(pc)
            origin = "module"
        if check_stack_slots and pc in SAVED_CANARY_READS:
            if op != "LD32" or not re.fullmatch(r"\(r\d+ \+ 0x0u\)", raw):
                raise ValueError(f"Changed saved-canary access at {pc:#x}")
            canary_sites.add(pc)
            origin, offset = "module", STACK_GUARD_SLOT[1]
        if origin == "module" and (SWD_GOT_START <= offset < SWD_GOT_END or offset in FONT_NAME_SLOTS):
            if op != "LD32" or offset % 4:
                raise ValueError(f"Unexpected access to the read-only address table at {file}:{line}")
            value = original_value(module, offset)
        by_file[file][line].append((op, raw, value))
    if check_stack_slots and stack_sites != STACK_GOT_LOADS.keys():
        raise ValueError("Missing stack-derived address-table instructions")
    if check_stack_slots and canary_sites != SAVED_CANARY_READS:
        raise ValueError("Missing saved-canary instructions")

    rewritten = 0
    for file, lines in by_file.items():
        path = lifted / file
        source = path.read_text(encoding="utf-8").splitlines(keepends=True)
        for number, accesses in lines.items():
            if not any(value is not None for _, _, value in accesses):
                continue
            line = source[number - 1]
            masked = COMMENT.sub(lambda match: " " * len(match[0]), line)
            macros = [m for m in OPERATION.finditer(masked)
                      if m[1] not in ("CALL", "CALLX", "SVC", "EXIT", "UNSUP")]
            for match, (op, operand, value) in reversed(list(zip(macros, accesses, strict=True))):
                if value is None:
                    continue
                address, = split_arguments(masked, match.end())
                if (match[1], address) != (op, operand):
                    raise ValueError(f"Changed address-table instruction at {file}:{number}")
                # The proven operand is pure arithmetic on registers. Do not
                # drop a nested load or any side effect when folding a read.
                if not re.fullmatch(r"[rB0-9a-fx+() <>*u-]+", address):
                    raise ValueError(f"Non-arithmetic address-table operand at {file}:{number}")
                depth = 1
                end = match.end()
                while depth:
                    depth += (masked[end] == "(") - (masked[end] == ")")
                    end += 1
                line = line[:match.start()] + value + line[end:]
                rewritten += 1
            source[number - 1] = line
        updated = "".join(source)
        if ("swd_stack_canary" in updated or "swd_default_font_name" in updated) and '#include "swd_runtime.h"' not in updated:
            updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_runtime.h"\n', 1)
        write_changed(path, updated.encode("utf-8"))
    return rewritten


def omit_converted_data(image_path, lifted, regions):
    source = image_path.read_text(encoding="utf-8")
    sections = {section[1]: section for section in SECTION.finditer(source)}
    contents = sections["swd_contents"]
    symbols = sections["swd_exports"]
    converted = {byte for start, size in regions for byte in range(start, start + size)}
    references = BYTES.findall(contents[2])
    next_index = 1 + max(int(key.rsplit("_", 1)[1]) for _, key in references)
    declarations = []
    runs = []
    for literal_address, key in references:
        segment = sections[key]
        data = bytes.fromhex(" ".join(re.findall(r"0x([0-9a-f]{2})\b", segment[2])))
        address = int(literal_address, 16)
        if not any(data):
            continue
        removed = sorted(byte - address for byte in converted.intersection(range(address, address + len(data))))
        if not removed:
            declarations.append(segment[0])
            runs.append((address, key))
            continue

        start = 0
        fragment_key = key
        for end in [*removed, len(data)]:
            fragment = data[start:end]
            if any(fragment):
                rows = [", ".join(f"0x{byte:02x}" for byte in fragment[i:i + 24])
                        for i in range(0, len(fragment), 24)]
                declarations.append(f"constexpr std::uint8_t {fragment_key}[] = {{\n" + ",\n".join(rows) + "\n};")
                runs.append((address + start, fragment_key))
                fragment_key = f"swd_data_{next_index}"
                next_index += 1
            start = end + 1

    first = sections[references[0][1]].start()
    new_contents = "constexpr StaticBytes swd_contents[] = {\n"
    new_contents += "\n".join(f"    {{{address:#x}, {key}}}," for address, key in runs) + "\n};"
    symbol_marker = "// Symbol metadata for scan_layouts.py.\n[[maybe_unused]] "
    symbol_start = symbols.start() - len(symbol_marker)
    if source[symbol_start:symbols.start()] != symbol_marker:
        raise ValueError("Unexpected static symbol metadata")
    updated = (source[:first] + "\n\n".join(declarations) + "\n\n" + new_contents +
               source[contents.end():symbol_start] + source[symbols.end():].lstrip("\n"))
    write_changed(lifted / "swd_static_symbols.txt", (symbols[2] + "\n").encode("utf-8"))
    write_changed(image_path, updated.encode("utf-8"))


def legacy_rtti_regions(module):
    def retired_target(offset):
        entry = offset & ~1
        return offset in LEGACY_RTTI_DATA or (entry in LEGACY_EXCEPTION_CODE and entry not in NATIVE_EXCEPTIONS)

    slots = {offset for offset in module.initial if offset % 4 == 0 and
             offset not in LEGACY_RTTI_DATA and offset not in LEGACY_EXCEPTION_CODE and
             retired_target(read_word(module.initial, offset, 4) - module.base)}
    if slots != set(LEGACY_RTTI_SLOTS):
        raise ValueError(f"Unexpected external references to old RTTI: {sorted(map(hex, slots))}")
    return {
        (LEGACY_RTTI_DATA.start, len(LEGACY_RTTI_DATA)),
        (LEGACY_EXCEPTION_CODE.start, LEGACY_EXCEPTION_CODE.stop - LEGACY_EXCEPTION_CODE.start),
        *((slot, 4) for slot in slots),
    }


def port_static_references(lifted, image_path, got):
    with sqlite3.connect(":memory:") as db:
        db.executescript(SCHEMA)
        module = catalog(db, image_path, lifted)["swd"]
    jump_tables = port_static_branches(lifted, module.initial)
    regions = jump_tables | legacy_rtti_regions(module)
    regions.update(retired_cursor_regions(module, got))
    regions.update((slot, 4) for slot in (*FONT_NAME_SLOTS, UNUSED_CACHE_FILENAME_SLOT,
                                         *CALLBACK_SLOTS, STACK_GUARD_SLOT[1],
                                         *EXCEPTION_SECTION_SLOTS, *EXCEPTION_SECTION_POOLS))
    for _, address, slot, _, _, data_format in TABLES:
        regions.update(((address, struct.calcsize("<" + data_format)), (slot, 4)))
    for pool, value in LOOKUP_RETIRED_POOLS.items():
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Changed lookup table displacement at {pool:#x}")
        regions.add((pool, 4))
    timestamp = (TIMESTAMP_TEMPLATE_ADDRESS, len(TIMESTAMP_TEMPLATE))
    if read_word(module.initial, *timestamp) != int.from_bytes(TIMESTAMP_TEMPLATE, "little"):
        raise ValueError("Unexpected save timestamp template")
    regions.add(timestamp)
    port_pixel_callbacks(lifted)
    folded = 0
    while True:
        with sqlite3.connect(":memory:") as db:
            db.executescript(SCHEMA)
            scan(db, image_path, lifted, trace_got_frames=True)
            rewritten = fold_got_loads(db, module, lifted, check_stack_slots=folded == 0)
            if not rewritten:
                got_regions = unused_got_regions(module, lifted)
                regions.update(got_regions)
                native_slots = {*BLIT_GLOBALS, FX_TABLE_SLOT, *FX_CALLBACK_SLOTS}
                verify_retired_regions(db, regions | {(slot, 4) for slot in native_slots})
                regions.update(port_blit_globals(db, module, lifted))
                regions.update(port_fx_callbacks(db, module, lifted, got))
                regions.update(port_menu_callbacks(db, module, lifted, got))
                port_mod_path_prefix(module, lifted, got[MOD_PATH_SLOT].target)
                retired_callbacks = retired_callback_regions(module, lifted, got)
                verify_retired_regions(db, retired_callbacks)
                regions.update(retired_callbacks)
        if not rewritten:
            break
        folded += rewritten
    regions.update(port_file_scratch(lifted, module, got))
    regions.update(port_scalar_globals(lifted, image_path, module, got))
    omit_converted_data(image_path, lifted, regions)
    print(f"{len(jump_tables)} jump tables lowered to native cases, {folded} read-only address loads folded")
    print(f"{len(got_regions)} unused address table words omitted")


def verify_retired_regions(db, regions):
    for offset, size in sorted(regions):
        access = db.execute("""
            SELECT function, pc FROM memory
            WHERE origin = 'module' AND offset + width > ? AND offset < ? LIMIT 1
        """, (offset, offset + size)).fetchone()
        if access:
            raise ValueError(f"Retired static data at {offset:#x} still accessed by {access}")
