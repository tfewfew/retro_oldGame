"""Record every GOT word in the pinned ARMv7 game and its current image value."""

import argparse
from collections import defaultdict
from dataclasses import dataclass
import json
from pathlib import Path
import sqlite3
import struct

from bind_imports import STACK_GUARD_SLOT
from elf_imports import content, entries, name, sections
from port_exceptions import EXCEPTION_SECTION_SLOTS, LEGACY_RTTI_SLOTS
from port_files import FILE_SCRATCH_BINDING, FILE_SCRATCH_SLOT
from port_fx_callbacks import fx_bindings
from port_globals import BLIT_GLOBALS, GLOBALS, ROLE_BUFFERS
from port_got_slots import CURSOR_BINDINGS, EXIT_DESTRUCTOR_POOLS, MOD_PATH_SLOT
from port_lookup_tables import TABLES
from port_menu_callbacks import menu_bindings, menu_function_bindings
from port_pixel_callbacks import PIXEL_CALLBACK_BINDINGS
from port_scalar_globals import SCALAR_GLOBALS
from scan_layouts import SCHEMA, catalog
from source_inputs import HERE, SWD_GOT_END, SWD_GOT_START, inputs, write_changed


GAME_LIBRARY = "libSWD3E.so"
CATALOG_NAME = "swd_got_slots.def"
RELOCATION_NAMES = {0: "NONE", 2: "ABS32", 21: "GLOB_DAT", 22: "JUMP_SLOT", 23: "RELATIVE"}
SYMBOL_KINDS = {1: "OBJECT", 2: "FUNCTION"}
EXISTING_NATIVE_DATA = {
    STACK_GUARD_SLOT[1]: "swd_stack_canary",
    0xdf4b4: "swd::random.cursor",
    0xdf4b8: "swd::random.pool",
    0xdf4bc: "swd::random.seed",
    0xdf4d8: "strings",
    0xdf8c8: "swd_tsw_streams",
    0xdf920: "swd_act_streams",
    0xe0240: "swd_fight_dialogue_stream",
    0xe03bc: "slots",
    0xe0c5c: "obb_entry",
}


@dataclass(frozen=True)
class GotSlot:
    offset: int
    relocation: str
    kind: str
    target: int
    size: int
    symbol: str


def read_original_got(elf):
    headers = sections(elf)
    string_section, = struct.unpack_from("<H", elf, 50)
    section_names = content(elf, headers[string_section])
    got = next(h for h in headers if name(section_names, h[0]) == ".got")
    if (got[3], got[3] + got[5]) != (SWD_GOT_START, SWD_GOT_END):
        raise ValueError("Unexpected bounds for the original Tianzhihen GOT")
    section_starts = {h[3]: name(section_names, h[0]) for h in headers if h[2] & 2 and h[5]}

    symtab = next(i for i, section in enumerate(headers) if section[1] == 11)
    strings = content(elf, headers[headers[symtab][6]])
    symbols = list(entries(content(elf, headers[symtab]), "IIIBBH"))
    by_address = defaultdict(list)
    for str_offset, value, size, info, _, defined in symbols:
        if str_offset and defined and info & 15 in SYMBOL_KINDS:
            by_address[value].append((SYMBOL_KINDS[info & 15], size, name(strings, str_offset)))
    relocations = {}
    for section in headers:
        if section[1] != 9 or section[6] != symtab:
            continue
        for offset, info in entries(content(elf, section), "II"):
            if SWD_GOT_START <= offset < SWD_GOT_END:
                if offset % 4 or offset in relocations:
                    raise ValueError(f"Unexpected GOT relocation at {offset:#x}")
                relocations[offset] = (info & 255, info >> 8)

    slots = {}
    for index, (word,) in enumerate(entries(content(elf, got), "I")):
        offset = SWD_GOT_START + 4 * index
        relocation, symbol_index = relocations.get(offset, (0, 0))
        if relocation == 0:
            kind, size, symbol = ("RAW" if word else "EMPTY"), 0, ""
            target = word
        elif relocation == 23:
            if symbol_index:
                raise ValueError(f"Relative GOT relocation has a symbol at {offset:#x}")
            target = word
            if named := by_address.get(target):
                kind, size, symbol = min(named, key=lambda item: item[2])
            elif target in section_starts:
                kind, size, symbol = "SECTION", 0, section_starts[target]
            else:
                executable = any(section[2] & 4 and section[3] <= (target & ~1) < section[3] + section[5]
                                 for section in headers)
                kind, size, symbol = ("CODE" if executable else "DATA"), 0, ""
        elif relocation in (2, 21, 22):
            str_offset, value, size, info, _, defined = symbols[symbol_index]
            target = value + (word if relocation == 2 else 0)
            symbol = name(strings, str_offset)
            if not defined:
                kind = "IMPORT"
            elif defined == 0xfff1:
                kind = "ABSOLUTE"
            else:
                kind = SYMBOL_KINDS.get(info & 15, "DATA")
        else:
            raise ValueError(f"Unsupported GOT relocation {relocation} at {offset:#x}")
        slots[offset] = GotSlot(offset, RELOCATION_NAMES[relocation], kind, target, size, symbol)
    return slots


def write_got_catalog(slots, image_path, lifted):
    native_bindings = {**fx_bindings(slots), **menu_bindings(slots), **PIXEL_CALLBACK_BINDINGS, **CURSOR_BINDINGS,
                       **EXISTING_NATIVE_DATA,
                       FILE_SCRATCH_SLOT: FILE_SCRATCH_BINDING,
                       **{slot: fields[1] for slot, fields in BLIT_GLOBALS.items()},
                       **{slot: f"swd_game_state.{fields[0].split('.')[0]}"
                          for slot, (_, _, fields, _, _) in GLOBALS.items()},
                       **{slot: fields[2] for slot, fields in ROLE_BUFFERS.items()},
                       **{slot: f"swd_lookup_{table}" if table else "crc32"
                          for _, _, slot, table, _, _ in TABLES}}
    menu_functions = menu_function_bindings(lifted)
    with sqlite3.connect(":memory:") as db:
        db.executescript(SCHEMA)
        module = catalog(db, image_path, lifted)["swd"]
    rows = [
        "// Generated from the pinned ARMv7 ELF and the checked-in game image.",
        "// SWD_GOT_SLOT(slot, relocation, kind, original_target, symbol_size, symbol, image_word)",
        "// Internal targets are original module offsets. SECTION names come from the ELF section headers.",
        "// An empty symbol marks an unidentified target or an empty slot.",
        "// image_word is the current initialized value. A zero does not encode access counts.",
        "// A native binding records a verified direct C/C++ reference.",
        "// A removed binding records the reason the old reference was eliminated.",
        "",
    ]
    for offset, slot in slots.items():
        word = int.from_bytes(bytes(module.initial.get(offset + i, 0) for i in range(4)), "little")
        symbol = json.dumps(slot.symbol, ensure_ascii=True)
        binding = ""
        if word == 0:
            native = native_bindings.get(offset) or SCALAR_GLOBALS.get(slot.symbol)
            if not native and slot.kind == "FUNCTION":
                native = menu_functions.get(slot.target)
            if native:
                binding = f" // native: {native}"
            elif offset in EXIT_DESTRUCTOR_POOLS:
                binding = " // removed: ELF exit registration"
            elif offset == MOD_PATH_SLOT:
                binding = " // removed: empty GetModPath prefix"
            elif slot.kind == "SECTION" and offset in (*EXCEPTION_SECTION_SLOTS, *LEGACY_RTTI_SLOTS):
                binding = " // removed: ARM exception runtime"
        rows.append(f"SWD_GOT_SLOT({offset:#08x}, {slot.relocation}, {slot.kind}, "
                    f"{slot.target:#010x}, {slot.size:#x}, {symbol}, {word:#010x}){binding}")
    write_changed(lifted / CATALOG_NAME, ("\n".join(rows) + "\n").encode("utf-8"))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apk", required=True, type=Path)
    parser.add_argument("--image", default=HERE / "static_images.cpp", type=Path)
    parser.add_argument("--lifted", default=HERE / "lifted", type=Path)
    args = parser.parse_args()
    write_got_catalog(read_original_got(inputs(args.apk)[GAME_LIBRARY]), args.image, args.lifted)
