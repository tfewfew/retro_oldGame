"""Bind fileIO path callers to the native path buffers."""

import re

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


FILE_PATHS_SLOT = 0xdf4cc
FILE_PATHS_BINDING = "swd_file_paths"
MAPPING_PATH_SLOT = 0xe0a5c
MAPPING_PATH_BINDING = "swd_file_paths->mapping"

RECEIVER = re.compile(r"\(B \+ 0x194a08u\) /\* FileIO \*/")
DISPLACEMENT = re.compile(r"^  /\*[0-9a-f]+\*/ /\* =([0-9a-f]+) \*/ r\d+ = 0xffffe7f4u;\n", re.M)
PC_RELATIVE_LOADS = {
    (0x2fcf8, 0x2fcfa), (0x4d838, 0x4d83a), (0x4fcb4, 0x4fcc8),
    (0x99006, 0x9900a), (0x99550, 0x99570), (0x9968c, 0x996a2),
    (0x9974c, 0x99754), (0x997f6, 0x997fa), (0x9dc4a, 0x9dc52),
    (0x9f270, 0x9f2a2), (0xa2458, 0xa245e), (0xa3e14, 0xa3e18),
    (0xa676c, 0xa6774), (0xae9b0, 0xae9d8), (0xb91b6, 0xb91ba),
    (0xb94a2, 0xb94a6), (0xb9500, 0xb9504), (0xb9562, 0xb956e),
    (0xba684, 0xba69a), (0xbcbda, 0xbcbde), (0xbd02a, 0xbd02e),
    (0xcf09c, 0xcf0a6), (0xcf50e, 0xcf512), (0xcf742, 0xcf746),
    (0xcf7c4, 0xcf7c8),
}
INDIRECT_RECEIVERS = {
    "swd_funcs_006.c": {0x4dc5e: "r4 = swd_game_offset(swd_file_paths->working);"},
    "swd_funcs_009.c": {0x5b5bc: "r0 = swd_game_offset(swd_file_paths->working);"},
    "swd_funcs_011.c": {0x697f2: "r0 = swd_game_offset(swd_file_paths->working);"},
    "swd_funcs_020.c": {
        0x9bcf4: "r0 = swd_game_offset(swd_file_paths->working);",
        0x9bd0e: "r0 = swd_game_offset(swd_file_paths->working);",
    },
}

PATH_DIRECTORIES = {
    0xcfd88: ("r6", "r4", "main"),
    0xcfdb6: ("r0", "r4", "actions"),
    0xcfdcc: ("r0", "r4", "music"),
    0xcfdda: ("r0", "r4", "resources"),
    0xcfde8: ("r0", "r4", "video"),
    0xcfdfc: ("r7", "r4", "language"),
    0xcfe20: ("r5", "r4", "cache"),
    0xcfe38: ("r5", "r4", "saves"),
    0xcfe46: ("r0", "r4", "settings"),
    0xcfe80: ("r8", "r4", "language"),
    0xd0012: ("r1", "r4", "main"),
    0xd003c: ("r1", "r0", "main"),
    0xd006e: ("r1", "r4", "main"),
    0xd00be: ("r1", "r4", "language"),
    0xd012e: ("r1", "r4", "cache"),
    0xd014e: ("r1", "r0", "cache"),
    0xd0206: ("r1", "r4", "settings"),
    0xd0232: ("r1", "r4", "music"),
    0xd0282: ("r1", "r4", "resources"),
    0xd030a: ("r1", "r4", "video"),
    0xd035a: ("r1", "r4", "actions"),
    0xd03ba: ("r1", "r4", "main"),
}


def port_file_paths(lifted, module, got):
    entry = got[FILE_PATHS_SLOT]
    if entry.symbol != "FileIO" or entry.size != 0x3c01 or read_word(module.initial, entry.target, entry.size):
        raise ValueError("Unexpected FileIO path storage")
    regions = {(FILE_PATHS_SLOT, 4), (entry.target, entry.size)}
    pending = PC_RELATIVE_LOADS.copy()
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        updated = RECEIVER.sub("swd_game_offset(swd_file_paths->working)", source)
        edits = INDIRECT_RECEIVERS.get(path.name, {}).copy()
        for start, end in sorted(pending):
            match = re.search(rf"^  /\*{start:x}\*/ /\* =([0-9a-f]+) \*/ r\d+ = 0x([0-9a-f]+)u;$", source, re.M)
            if match is None:
                continue
            base = re.search(rf"^  /\*{end:x}\*/ (r\d+) = \1 \+ \(B \+ 0x([0-9a-f]+)u\);$", source, re.M)
            pool, value = (int(part, 16) for part in match.groups())
            if base is None or int(base[2], 16) + value != FILE_PATHS_SLOT:
                raise ValueError(f"Changed FileIO path at {start:#x}")
            if read_word(module.initial, pool, 4) != value:
                raise ValueError(f"Changed FileIO address literal at {pool:#x}")
            edits.update({start: "", end: ""})
            regions.add((pool, 4))
            pending.remove((start, end))
        for match in DISPLACEMENT.finditer(source):
            pool = int(match[1], 16)
            if read_word(module.initial, pool, 4) != (FILE_PATHS_SLOT - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Changed FileIO GOT displacement at {pool:#x}")
            regions.add((pool, 4))
        updated = DISPLACEMENT.sub("", updated)

        if path.name == "swd_funcs_030.c":
            edits.update({
                pc: f"{dest} = swd_game_offset(((SwdFilePaths*)(m + {receiver}))->{field});"
                for pc, (dest, receiver, field) in PATH_DIRECTORIES.items()
            })
            edits.update({
                0xcfd70: "",
                0xcfd76: "((SwdFilePaths*)(m + r0))->separator = (char)r2;",
            })
        if edits:
            updated = replace_instructions(updated, edits)
        if updated != source:
            includes = "".join(f'#include "{header}"\n' for header in ("swd_files.h", "swd_runtime.h")
                               if f'#include "{header}"' not in updated)
            updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + includes, 1)
            write_changed(path, updated.encode("utf-8"))
    if pending:
        raise ValueError(f"Missing FileIO receivers: {sorted(pending)}")
    return regions


def port_mapping_path(lifted, module, got):
    record = got[MAPPING_PATH_SLOT]
    pool = 0xba640
    if (record.symbol != "MappingFile" or record.size != 1024 or
            read_word(module.initial, record.target, record.size) or
            read_word(module.initial, pool, 4) != (MAPPING_PATH_SLOT - SWD_GOT_BASE) & 0xffffffff):
        raise ValueError("Unexpected mapping file path storage")
    aliases = {address for address in module.initial
               if read_word(module.initial, address, 4) == module.base + record.target}
    if aliases != {MAPPING_PATH_SLOT}:
        raise ValueError("Unexpected mapping file path aliases")
    path = lifted / "swd_funcs_026.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xba58a, 0xba598, 0xba5c8), ""),
        0xba59c: "swd_file_paths->mapping[0] = '\\0';",
        0xba5cc: "r14 = B + 0xba5d1u; swd_text_copy(swd_file_paths->mapping, "
                 "(const char*)swd_game_pointer(m, r1));",
    })
    write_changed(path, source.encode("utf-8"))
    return {(MAPPING_PATH_SLOT, 4), (record.target, record.size), (pool, 4)}
