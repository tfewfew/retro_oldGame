"""Store cFILE's SDL_RWops pointer in the object and call it directly."""

import re

from layout_ir import COMMENT
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


FILE_IMPORTS = {0xe0ec4: "IMG_Load_RW"}
REMOVED_FILE_ENTRIES = (0x2abac, 0x4c7a8, 0x4fbec)
FILE_SCRATCH_SLOT = 0xdf4c0
FILE_SCRATCH_BINDING = "swd_file_scratch"
FILE_RECEIVERS = {
    0xdf4ec: ("RoleHandle", "swd_role_file"),
    0xdf4f4: ("lmfHandle", "swd_lmf_file"),
    0xdf4f8: ("cacheHandle", None),
    0xdf4fc: ("PathHandle", "swd_path_file"),
    0xdf500: ("TalkHandle", "swd_talk_file"),
    0xdf504: ("PixelMapping", "swd_pixel_mapping_file"),
    0xdf508: ("Capture", None),
    0xdf50c: ("MechuAni", "swd_mechu_animation_file"),
    0xe0b5c: ("tFile", None),
}

# Each displacement below is followed by a folded load of its receiver.
FILE_RECEIVER_SETUPS = {
    0x30e5e, 0x30f5e, 0x53faa, 0x54924, 0x998e2, 0xb92fa, 0xb9306, 0xb932e,
    0xb933a, 0xb98aa, 0xba22e, 0xba566, 0xbab0e, 0xbad3e, 0xbb3f8, 0xbb5f0,
    0xbd232, 0xbe828, 0xbe924, 0xbed4e, 0xc788c, 0xc799a, 0xca4b0, 0xcd3da,
    0xcd3fc, 0xcd436, 0xceb2c, 0xd14d6, 0xd172a, 0xd1856, 0xd18de,
}
FILE_RECEIVER_PC_RELATIVES = {
    0xba4dc: (0xba524, 0xba4e6, 0xdf4f4), 0xba516: (0xba528, 0xba520, 0xdf4f4),
    0xbcb7c: (0xbcbb0, 0xbcb8a, 0xdf500), 0xbcbc6: (0xbcc74, 0xbcbd2, 0xdf500),
    0xbd032: (0xbd07c, 0xbd04c, 0xdf4f4),
}
FILE_RECEIVER_ADDS = {0xba4e2, 0xba51c, 0xbcb86, 0xbcbce, 0xbd046, 0xbd048}


def port_file_receivers(lifted, module, got):
    regions = set()
    targets = {}
    for slot, (symbol, receiver) in FILE_RECEIVERS.items():
        record = got[slot]
        if record.symbol != symbol or record.size != 0x7c or read_word(module.initial, record.target, record.size):
            raise ValueError(f"Unexpected cFILE receiver storage for {symbol}")
        if receiver:
            targets[record.target] = receiver
        regions.update(((slot, 4), (record.target, record.size)))
    for pool, base, slot in FILE_RECEIVER_PC_RELATIVES.values():
        if read_word(module.initial, pool, 4) != slot - base:
            raise ValueError(f"Unexpected cFILE receiver displacement at {pool:#x}")
        regions.add((pool, 4))

    sites = re.compile(r"^  /\*([0-9a-f]+)\*/ (.*)$", re.M)
    loads = re.compile(r"/\* =([0-9a-f]+) \*/ r\d+ = (0x[0-9a-f]+)u;")
    folded = re.compile(r"(r\d+) = \(B \+ (0x[0-9a-f]+)u\)\s*;")
    displacements = {(slot - SWD_GOT_BASE) & 0xffffffff for slot in FILE_RECEIVERS}
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        edits = {}
        for match in sites.finditer(source):
            pc, statement = int(match[1], 16), match[2]
            if pc in FILE_RECEIVER_SETUPS:
                load = loads.fullmatch(statement)
                if load is None or int(load[2], 16) not in displacements:
                    raise ValueError(f"Unexpected cFILE receiver instruction at {pc:#x}")
                regions.add((int(load[1], 16), 4))
                edits[pc] = ""
            elif pc in FILE_RECEIVER_PC_RELATIVES or pc in FILE_RECEIVER_ADDS:
                edits[pc] = ""
            elif pc == 0xd1734:
                edits[pc] = "r3 = swd_pixel_mapping_file->field_78;"
            elif load := folded.fullmatch(COMMENT.sub("", statement)):
                if receiver := targets.get(int(load[2], 16)):
                    edits[pc] = f"{load[1]} = swd_game_offset({receiver});"
        if edits:
            source = replace_instructions(source, edits)
            if '#include "swd_files.h"' not in source:
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_files.h"\n', 1)
            write_changed(path, source.encode("utf-8"))
    return regions

# Both cFILE paths passed the same scratch buffer through argument registers.
# The pathname and format now go to native C functions using that array.
FILE_SCRATCH_EDITS = {
    0x2e978: ("r6 = 0xb0b42u;", ""),
    0x2e97a: ("r6 = r6 + (B + 0x2e97eu);", ""),
    0x2e97c: ("r6 = (B + 0xe6798u) ;", ""),
    0x2e980: ("r0 = r6;", ""),
    0x2e982: ("r14 = B + 0x2e987u; CALL(swd_f_0002bf48, B + 0x2bf49u, B + 0x2e987u);",
              "r14 = B + 0x2e987u; swd_copy_selected_obb_entry(swd_file_scratch, sizeof(swd_file_scratch));"),
    0x2e986: ("r0 = r6;", ""),
    0x2e988: ("{ r14 = B + 0x2e98du; r0 = (uint32_t)swd_text_length((const char*)swd_game_pointer(m, r0)); }",
              "r14 = B + 0x2e98du; r0 = (uint32_t)strlen(swd_file_scratch);"),
    0x2e992: ("r1 = r6;", ""),
    0x2e996: ("{ r14 = B + 0x2e99bu; r0 = swd_game_offset(swd_text_copy((char*)swd_game_pointer(m, r0), "
              "(const char*)swd_game_pointer(m, r1))); }",
              "r14 = B + 0x2e99bu; r0 = swd_game_offset(swd_text_copy((char*)swd_game_pointer(m, r0), "
              "swd_file_scratch));"),
    0x2e99e: ("r0 = r6;", ""),
    0x2e9a8: ("r14 = B + 0x2e9adu; r0 = (uint32_t)swd_format_output((char*)swd_game_pointer(m, r0), "
              '"%s len=%ld off=%ld", swd_format_string((const char*)swd_game_pointer(m, r2)), '
              "(long)(int32_t)r3, (long)(int32_t)LD32(sp));",
              "r14 = B + 0x2e9adu; r0 = (uint32_t)snprintf(swd_file_scratch, sizeof(swd_file_scratch), "
              '"%s len=%ld off=%ld", swd_format_string((const char*)swd_game_pointer(m, r2)), '
              "(long)(int32_t)r3, (long)(int32_t)LD32(sp));"),
    0x2e9ae: ("r1 = r6;", ""),
    0x2e9b2: ("r14 = B + 0x2e9b7u; CALL(swd_f_0002baec, B + 0x2baedu, B + 0x2e9b7u);",
              "r14 = B + 0x2e9b7u; r0 = swd_debug_log((const char*)swd_game_pointer(m, r0), swd_file_scratch);"),
    0x2ea3a: ("r6 = 0xb0a7eu;", ""),
    0x2ea3e: ("r6 = r6 + (B + 0x2ea42u);", ""),
    0x2ea40: ("r6 = (B + 0xe6798u) ;", ""),
    0x2ea46: ("r0 = r6;", ""),
    0x2ea48: ("r14 = B + 0x2ea4du; r0 = (uint32_t)swd_format_output((char*)swd_game_pointer(m, r0), "
              '"MappingSize = %d", (int32_t)r2);',
              "r14 = B + 0x2ea4du; r0 = (uint32_t)snprintf(swd_file_scratch, sizeof(swd_file_scratch), "
              '"MappingSize = %d", (int32_t)r2);'),
    0x2ea4e: ("r1 = r6;", ""),
    0x2ea52: ("r14 = B + 0x2ea57u; CALL(swd_f_0002baec, B + 0x2baedu, B + 0x2ea57u);",
              "r14 = B + 0x2ea57u; r0 = swd_debug_log((const char*)swd_game_pointer(m, r0), swd_file_scratch);"),
}


def port_file_scratch(lifted, module, got):
    record = got[FILE_SCRATCH_SLOT]
    target = record.target
    aliases = {address for address in module.initial if read_word(module.initial, address, 4) == module.base + target}
    if (record.symbol != "txttemp" or record.size != 1024 or aliases != {FILE_SCRATCH_SLOT}
            or read_word(module.initial, target, record.size)):
        raise ValueError("Unexpected cFILE scratch storage")
    pools = {0x2e9b8: 0x2e97e, 0x2eb30: 0x2ea42}
    for address, pc in pools.items():
        if read_word(module.initial, address, 4) + pc != FILE_SCRATCH_SLOT:
            raise ValueError(f"Unexpected cFILE scratch address at {address:#x}")
    path = lifted / "swd_funcs_000.c"
    source = path.read_text(encoding="utf-8")
    code = COMMENT.sub("", source)
    for pc, (expected, _) in FILE_SCRATCH_EDITS.items():
        original = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)
        if original is None or COMMENT.sub("", original[1]).strip() != expected:
            raise ValueError(f"Changed cFILE scratch instruction at {pc:#x}")
    if len(re.findall(rf"\b0x{target:x}u\b", code)) != 2:
        raise ValueError("Unexpected cFILE scratch register aliases")
    update = replace_instructions(source, {pc: replacement for pc, (_, replacement) in FILE_SCRATCH_EDITS.items()})
    write_changed(path, update.encode("utf-8"))
    return {(target, record.size), (FILE_SCRATCH_SLOT, 4), *((address, 4) for address in pools)}

FILE_CHANGES = {
    0x2e754: {
        0x2e75c: "swd_store_stream(m + r4, NULL);",
        0x2e78a: "",
    },
    0x2e790: {
        0x2e798: "swd_store_stream(m + r4, NULL);",
        0x2e79c: "swd_store_file_mapping(m + r4, NULL, 0); swd_store_file_view(m + r4, NULL);",
    },
    0x2e7b0: {
        0x2e7bc: "swd_close_cfile(m + r4);",
        0x2e7c0: "swd_store_file_mapping(m + r4, NULL, 0); swd_store_file_view(m + r4, NULL);",
    },
    0x2e7dc: {
        0x2e7f0: "swd_store_file_view(m + r4, NULL);",
        0x2e7f8: "",
        0x2e7fa: "swd_release_file_view(m + r4); r0 = 0;",
    },
    0x2e810: {
        0x2e820: "r3 = swd_file_mapping(m + r0) != NULL;",
        0x2e836: "swd_unmap_disk_file(swd_file_mapping(m + r4), swd_file_mapping_size(m + r4));\n"
                 "swd_store_file_mapping(m + r4, NULL, 0); ST32(r4 + 0x74u, UINT32_MAX);",
        0x2e838: "",
    },
    0x2e864: {
        0x2e86c: "r0 = swd_load_stream(m + r4) != NULL;",
        0x2e870: "swd_close_cfile(m + r4);",
    },
    0x2e880: {
        0x2e880: "SDL_RWops* stream = swd_load_stream(m + r0);\n"
                 "r0 = stream ? (uint32_t)swd_file_size(stream) : 0;",
        0x2e882: "",
        0x2e886: "EXIT(r14);",
    },
    0x2e88c: {
        0x2e88e: "r3 = r0;",
        0x2e890: "if (!swd_load_stream(m + r3)) goto L_2e8c4;",
        0x2e8b8: "r0 = (uint32_t)swd_seek_file(swd_load_stream(m + r0), 0, RW_SEEK_END);",
        0x2e8c4: "r0 = 0;",
    },
    0x2e8cc: {
        0x2e8d2: "r0 = swd_load_stream(m + r0) != NULL;",
        0x2e8de: "swd_close_cfile(m + r4);",
        0x2e900: "SDL_RWops* disk = swd_open_file(r6, r8, r7);\n"
                 "swd_store_stream(m + r4, disk);\n"
                 "r0 = disk != NULL;",
        0x2e904: "",
        0x2e92e: "",
        0x2e930: "r0 = (uint32_t)swd_seek_file(swd_load_stream(m + r4), 0, RW_SEEK_SET);",
        0x2e964: "SDL_RWops* archive = swd_open_file(r6, r8, r7);\n"
                 "swd_store_stream(m + r4, archive);\n"
                 "r0 = archive != NULL;",
        0x2e968: "",
    },
    0x2e9c4: {
        0x2e9cc: "r0 = swd_load_stream(m + r4) != NULL;",
        0x2e9d8: "r0 = (uint32_t)swd_close_cfile(m + r4);",
        0x2e9f8: "",
    },
    0x2ea0c: {
        0x2ea30: "r3 = swd_load_stream(m + r0) != NULL;",
        **dict.fromkeys((0x2ea68, 0x2ea6a, 0x2ea6c, 0x2ea6e, 0x2ea70, 0x2ea72, 0x2ea76,
                         0x2ea78, 0x2ea7a, 0x2ea7c, 0x2ea80, 0x2ea84, 0x2ea86, 0x2ea88, 0x2ea8a,
                         0x2ea8c, 0x2ea8e, 0x2ea92, 0x2ea94, 0x2ea96, 0x2ea98, 0x2ea9a, 0x2ea9c,
                         0x2ea9e, 0x2eaa0, 0x2eaa2), ""),
        0x2eaa4: "{ size_t size; int descriptor;\n"
                 "void* mapping = swd_map_disk_file(swd_load_stream(m + r4), &size, &descriptor);\n"
                 "ST32(r4 + 0x74u, (uint32_t)descriptor);\n"
                 "if (descriptor < 0) goto L_2eaea;\n"
                 "swd_store_file_mapping(m + r4, mapping, size);\n"
                 "ST32(r4 + 0x8u, (uint32_t)size); r0 = mapping ? 1u : UINT32_MAX; r6 = 0; }",
        0x2eaac: "",
        0x2eab0: "swd_store_file_view(m + r4, swd_file_mapping(m + r4));",
        0x2eab8: "", 0x2eaba: "",
        # The mapping flag at 0x79 drives the mapping lifetime.
        0x2eabe: "",
        0x2eb28: "",
    },
    0x2eb50: {
        0x2eb54: "r0 = swd_load_stream(m + r0) != NULL;",
        0x2eb72: "r0 = (uint32_t)swd_store_transfer_count(swd_read_file(swd_load_stream(m + r4), "
                 "swd_game_pointer(m, r1), r2), swd_game_pointer(m, r3));",
    },
    0x2eb94: {
        0x2eb98: "r0 = swd_load_stream(m + r0) != NULL;",
        0x2ebb6: "r0 = (uint32_t)swd_store_transfer_count(swd_write_file(swd_load_stream(m + r4), "
                 "swd_game_pointer(m, r1), r2), swd_game_pointer(m, r3));",
    },
    0x2ebd8: {
        0x2ebdc: "r3 = swd_load_stream(m + r0) != NULL;",
        0x2ec0c: "",
        0x2ec14: "r0 = (uint32_t)swd_store_transfer_count(swd_write_file(swd_load_stream(m + r4), "
                 "swd_game_pointer(m, r1), r2), swd_game_pointer(m, r3));",
    },
    0x2ec3c: {
        0x2ec40: "r5 = swd_load_stream(m + r0) != NULL;",
        0x2ec56: "r0 = (uint32_t)swd_seek_file(swd_load_stream(m + r6), (int32_t)r1, (int32_t)r3);",
    },
    0x2eca8: {
        0x2ecca: "", 0x2ecd0: "",
        0x2ecd6: "swd_store_file_view(m + r4, swd_game_pointer(m, r0));",
        0x2ecde: "",
        0x2ed02: "r0 = swd_game_offset(swd_file_mapping_view(m + r4, r6, r5));",
        0x2ed04: "", 0x2ed06: "", 0x2ed08: "", 0x2ed0a: "", 0x2ed14: "",
        0x2ed18: "r0 = swd_file_view(m + r4) != NULL;",
        0x2ed1c: "swd_release_file_view(m + r4); r0 = 0;",
        0x2ed22: "",
        0x2ed30: "swd_store_file_view(m + r4, swd_game_pointer(m, r0));",
        0x2ed3a: "r1 = swd_game_offset(swd_file_view(m + r4));",
        0x2ed5c: "", 0x2ed5e: "swd_release_file_view(m + r4); r0 = 0;",
        0x2ed72: "r0 = swd_game_offset(swd_file_view(m + r4));",
    },
    0x2edbc: {
        0x2edc0: "r4 = swd_load_stream(m + r0) != NULL;",
        0x2edc4: "",
        0x2edc8: "r0 = (uint32_t)SDL_RWtell(swd_load_stream(m + r0));",
    },
    0x4c840: {
        0x4c846: "",
        0x4c84c: "r0 = swd_image_load(swd_open_asset_stream(r0));",
    },
    0x4fcac: {
        0x4fd10: "swd_copy_game_file(swd_open_asset_stream(r0), swd_format_string(r1)); r0 = 0;",
    },
    0xcf09c: {
        0xcf0b2: "FILE* probe = r0 && r1 ? fopen((const char*)(m + r0), (const char*)(m + r1)) : NULL;\n"
                 "r0 = probe != NULL;\n"
                 "if (probe) fclose(probe);",
        0xcf0ba: "",
    },
}

FILE_RESUME_POINTS = {
    0x2e864: (0x2e875,),
    0x2e88c: (0x2e8bd,),
    0x2e8cc: (0x2e8e3, 0x2e905, 0x2e935, 0x2e969),
    0x2e9c4: (0x2e9dd,),
    0x2ea0c: (0x2ea85, 0x2ea93, 0x2eaa9),
    0x2eb50: (0x2eb77,),
    0x2eb94: (0x2ebbb,),
    0x2ebd8: (0x2ec19,),
    0x2ec3c: (0x2ec5b,),
    0x2edbc: (0x2edcd,),
    0x485b0: (0x485e3, 0x48615),
    0x4c840: (0x4c84b, 0x4c851),
    0x4fcac: (0x4fd15,),
    0xcf09c: (0xcf0b7, 0xcf0bf),
}


def port_file_source(source, offset):
    if offset in FILE_CHANGES:
        source = replace_instructions(source, FILE_CHANGES[offset])
    if offset in (0x2e790, 0x2e7b0, 0x2e7dc, 0x2e810, 0x2e864, 0x2e88c, 0x2e8cc,
                  0x2e9c4, 0x2ea0c, 0x2eca8):
        source = re.sub(r"(r\d+) = LD32\(\((r[04]) \+ 0x1cu\)\);",
                        r"\1 = swd_game_offset(swd_file_name(m + \2));", source)
        source = re.sub(r"ST32\(\((r[04]) \+ 0x1cu\), (r\d+)\);",
                        r"swd_store_file_name(m + \1, (char*)swd_game_pointer(m, \2));", source)
    for resume in FILE_RESUME_POINTS.get(offset, ()):
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    return source
