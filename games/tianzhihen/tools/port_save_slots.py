"""Use native save slot ownership and preserve the original save parser."""
import re

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


REMOVED_SAVE_SLOT_ENTRIES = (0x994fc, 0x9a3c4, 0x9a4c8, 0x9a500, 0x9a5d4, 0x9a68c, 0x9a864)
TIMESTAMP_TEMPLATE_ADDRESS = 0xda9f0
TIMESTAMP_TEMPLATE = b"____/__/__ __:__\0"
GAME_FLAGS_SLOT = 0xdf530
GAME_FLAGS_BINDING = "swd_game_flags"
GAME_VARIABLE_SLOT = 0xdfc24
GAME_VARIABLE_BINDING = "swd_game_variables"
GAME_FLAG_POOLS = {
    0x31094: 0xae4ae, 0x310c0: 0xae47e, 0x310ec: 0xae452,
    **dict.fromkeys((0x98804, 0x9a2f8, 0x9b998, 0xbee8c, 0xbfba4, 0xccf28), 0xffffe858),
}
GAME_FLAG_EDITS = {
    "swd_funcs_001.c": {
        **dict.fromkeys((0x31074, 0x3107e, 0x31080, 0x310a4, 0x310ae, 0x310b0,
                         0x310d0, 0x310da, 0x310dc), ""),
        0x31084: "r3 = swd_flag_byte(r0);",
        0x310b6: "r1 = swd_flag_byte(r2);",
        0x310ba: "swd_set_flag_byte(r2, (uint8_t)r1);",
        0x310e2: "r1 = swd_flag_byte(r2);",
        0x310e8: "swd_set_flag_byte(r2, (uint8_t)r1);",
    },
    "swd_funcs_019.c": {
        **dict.fromkeys((0x9812a, 0x98134, 0x9815c, 0x98168, 0x981ca, 0x981d6), ""),
        0x9813a: "r0 = swd_flag_byte(r3);",
        0x98144: "swd_set_flag_byte(r3, (uint8_t)r0);",
        0x9817e: "r12 = swd_flag_byte(r3);",
        0x981ec: "r12 = swd_flag_byte(r3);",
    },
    "swd_funcs_020.c": {
        **dict.fromkeys((0x99a0a, 0x99a22, 0x99cfe, 0x99d0e, 0x99d14, 0x99d1e,
                         0x99d20, 0x9b4a0, 0x9b4ac, 0x9b4b0, 0x9b4b8), ""),
        0x99a2a: """r14 = B + 0x99a2fu;
r0 = (uint32_t)swd_restore_compressed_flags(swd_game_pointer(m, r0), r2, swd_game_pointer(m, r3));""",
        0x99d16: "r2 = r11 <= sizeof(swd_game_flags) ? r11 : sizeof(swd_game_flags);",
        0x99d18: "r14 = B + 0x99d1du; swd_memory_move(swd_game_flags, swd_game_pointer(m, r1), r2);",
        0x99d22: "r14 = B + 0x99d27u; swd_checksum_add_buffer(m + r0, swd_game_flags, r2);",
        0x9b3ec: "r10 = sizeof(swd_game_flags);",
        0x9b4b2: """{
    r14 = B + 0x9b4b7u;
    SDL_RWops* stream = swd_load_stream(m + r0);
    const uint32_t length = LD32(r2);
    r0 = 0;
    if (stream && length && length <= sizeof(swd_game_flags)) {
        const SwdFileTransfer written = swd_write_file(stream, swd_game_flags, length);
        r0 = written.succeeded;
        ST32(r2, r0 ? (uint32_t)written.count : 0u);
    }
    NZ(r0);
}""",
        0x9b4bc: "r14 = B + 0x9b4c1u; swd_checksum_add_buffer(m + r0, swd_game_flags, r2);",
    },
    "swd_funcs_027.c": {
        **dict.fromkeys((0xbe428, 0xbe432, 0xbefee, 0xbeff8), ""),
        0xbe44c: "r1 = swd_flag_byte(r1);",
        0xbf012: "r1 = swd_flag_byte(r1);",
    },
    "swd_funcs_029.c": {
        **dict.fromkeys((0xcc5b2, 0xcc5b8, 0xcc5bc), ""),
        0xcc5c0: "r14 = B + 0xcc5c5u; swd_memory_fill(swd_game_flags, (int)r1, sizeof(swd_game_flags));",
    },
}


def port_game_flags(lifted, module, got):
    flags = got[GAME_FLAGS_SLOT]
    if (flags.symbol != "gFlag" or flags.size != 1024
            or read_word(module.initial, flags.target, flags.size)):
        raise ValueError("Unexpected game flag storage")
    regions = {(GAME_FLAGS_SLOT, 4), (flags.target, flags.size)}
    for pool, value in GAME_FLAG_POOLS.items():
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Unexpected game flag displacement at {pool:#x}")
        regions.add((pool, 4))
    for name, edits in GAME_FLAG_EDITS.items():
        path = lifted / name
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        headers = ("swd_game_objects.h", "swd_files.h") if name == "swd_funcs_020.c" else ("swd_game_objects.h",)
        for header in headers:
            include = f'#include "{header}"\n'
            if include not in source:
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_game_variables(lifted, module, got):
    slot = got[GAME_VARIABLE_SLOT]
    displacement = (slot.offset - SWD_GOT_BASE) & 0xffffffff
    aliases = {address for address in module.initial if
               module.base + slot.target <= read_word(module.initial, address, 4) <
               module.base + slot.target + slot.size}
    if (slot.symbol != "gGameVar" or slot.size != 64 * 4 or aliases != {slot.offset}
            or read_word(module.initial, slot.target, slot.size)):
        raise ValueError("Unexpected game variable storage")
    if read_word(module.initial, 0x95388, 4) != slot.offset - 0x9519a:
        raise ValueError("Unexpected game variable PC-relative displacement")
    regions = {(slot.offset, 4), (slot.target, slot.size), (0x95388, 4)}
    edits = {
        8: {0x58750: "r0 = swd_game_variables[2];"},
        9: {0x5be32: "", 0x5be42: "r2 = swd_game_variables[2];"},
        13: {
            0x760fc: "r1 = swd_game_variables[0];",
            0x76100: "swd_game_variables[0] = r1;",
        },
        14: {
            0x7a746: "r2 = swd_game_variables[0];",
            0x7a74a: "swd_game_variables[0] = r2;",
            0x7c46e: "r1 = swd_game_variables[0];",
            0x7c480: "swd_game_variables[0] = r2;",
        },
        18: {0x91554: "r1 = swd_game_variables[0];"},
        19: {
            **dict.fromkeys((0x95194, 0x95196, 0x974a2, 0x974a8), ""),
            0x9519a: "r0 = swd_game_variables[0];",
            0x952ea: "swd_game_variables[0] = r12;",
            0x95344: "swd_game_variables[0] = r0;",
            0x97008: "r2 = swd_game_variables[0];",
            0x974b2: "r2 = swd_game_variables[0];",
            0x974c2: "swd_game_variables[0] = r1;",
            0x98468: "r3 = swd_game_variable(r3);",
            0x9847e: "r0 = swd_game_variable(r3);",
            0x9848c: "swd_set_game_variable(r3, r2);",
            0x984a4: "r5 = swd_game_variable(r3);",
            0x984b6: "swd_set_game_variable(r3, r2);",
            0x984c8: "swd_set_game_variable(r3, r2);",
            0x98690: "r3 = swd_game_variable(r3);",
        },
        # Old and current save layouts use the same 64 consecutive words.
        20: {
            **dict.fromkeys((0x99ba8, 0x99baa, 0x99bdc, 0x99db6, 0x99dc2, 0x99dc8, 0x99dca,
                             0x9b3ba, 0x9b592, 0x9b594), ""),
            0x99be0: "r2 = swd_game_variables[2];",
            0x99dcc: "r14 = B + 0x99dd1u;\n"
                     "swd_memory_move(swd_game_variables, swd_game_pointer(m, r1), sizeof(swd_game_variables));",
            0x9b3bc: "r3 = swd_game_variables[2];",
            0x9b5a4: "r14 = B + 0x9b5a9u;\n"
                     "r0 = swd_game_offset(swd_memory_move(swd_game_pointer(m, r0), "
                     "swd_game_variables, sizeof(swd_game_variables)));",
        },
        21: {
            0xa12b2: "r2 = swd_game_variables[2];",
            0xa12ca: "r2 = swd_game_variables[2];",
            0xa12f4: "r0 = swd_game_variables[2];",
            0xa208c: "r3 = swd_game_variables[0];",
        },
        23: {
            **dict.fromkeys((0xab142, 0xab29e, 0xab37e, 0xab41e, 0xab4e2, 0xab576, 0xab65e, 0xabb44, 0xabcf2),
                           "r3 = swd_game_variables[2];"),
            0xaa25e: "r2 = swd_game_variables[2];",
            0xabefc: "r5 = swd_game_variables[2];",
        },
        25: dict.fromkeys((0xb566e, 0xb620c), "r3 = swd_game_variables[2];"),
        26: {
            0xb71de: "r3 = swd_game_variables[0];",
            0xb7df8: "r2 = swd_game_variables[0];",
            0xb7dfc: "swd_game_variables[0] = r0;",
            0xb801a: "r2 = swd_game_variables[0];",
            0xb801e: "swd_game_variables[0] = r0;",
            0xb86f6: "",
            0xb86f8: "r3 = swd_game_variables[0];",
            0xb8b7a: "",
            0xb8b82: "r3 = swd_game_variables[0];",
        },
        27: {
            0xbf9cc: "r3 = swd_game_variable(r9);",
            0xbf9d2: "swd_set_game_variable(r9, r3);",
            0xbf9e0: "r1 = swd_game_variables[0];",
            0xbf9ec: "if ((fn != fv)) { swd_game_variables[0] = r1; }",
            0xc1c02: "r0 = swd_game_variable(r9);",
            0xc1c54: "r3 = swd_game_variable(r3);",
            0xc28ec: "r0 = swd_game_variable(r9);",
            0xc2a76: "r3 = swd_game_variable(r9);",
            0xc2a82: "swd_set_game_variable(r9, r3);",
            0xc2abe: "swd_set_game_variable(r9, r6);",
            0xc2ac8: "r2 = swd_game_variables[2];",
        },
        29: {
            0xc981e: "r3 = swd_game_variables[0];",
            0xcc6d6: "swd_game_variables[0] = r5;",
        },
        30: {0xce966: "", 0xce968: "r0 = swd_game_variables[2];"},
        31: {0xd15ae: "r2 = swd_game_variables[2];"},
    }
    setup = re.compile(rf"^  /\*([0-9a-f]+)\*/ r\d+ = \(B \+ {slot.target:#x}u\)(?: /\* gGameVar \*/)?;$", re.M)
    literal = re.compile(rf"^  /\*([0-9a-f]+)\*/ /\* =([0-9a-f]+) \*/ r\d+ = {displacement:#x}u;$", re.M)
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        for pc in setup.findall(source):
            changes[int(pc, 16)] = ""
        for pc, pool in literal.findall(source):
            pool = int(pool, 16)
            if read_word(module.initial, pool, 4) != displacement:
                raise ValueError(f"Unexpected game variable displacement at {pool:#x}")
            regions.add((pool, 4))
            changes[int(pc, 16)] = ""
        source = replace_instructions(source, changes)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n',
                                    '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions


def replace_between(source, first, last, code):
    start = source.index(first)
    end = source.index(last, start + len(first))
    return source[:start] + code + "\n" + source[end:]


def slot(index):
    return f"swd_game_offset(swd_save_slot((int32_t){index}))"


def port_save_slot_source(source, offset, resumes):
    if offset == 0x9904c:
        resumes.add(0x99371)
    elif offset == 0x9a8b0:
        resumes.update((0x9a90b, 0x9a913, 0x9a94b, 0x9a98f))
        source = replace_between(source, "  /*9a8d2*/", "  /*9a998*/", """L_9a8d6: RC_BLOCK(0x9a8d6u);
  swd_discard_save_slot((int32_t)r5);
  r5 = ADDS(r5, 1, 0);""")
    elif offset == 0x9a9e4:
        resumes.update((0x9ab19, 0x9ac0f))
        source = replace_between(source, "L_9aa00: RC_BLOCK(", "  /*9aa2a*/", f"""L_9aa00: RC_BLOCK(0x9aa00u);
  r8 = {slot('r5')};""")
        source = replace_between(source, "L_9ab02: RC_BLOCK(", "L_9ab1c: RC_BLOCK(", "")
    elif offset == 0x9ae10:
        resumes.update((0x9af77, 0x9afc5))
        source = replace_between(source, "  /*9af2e*/", "  /*9af82*/", f"  r3 = {slot('r4')};")
        source = replace_between(source, "  /*9af86*/", "  /*9afc8*/", "L_9afc8: RC_BLOCK(0x9afc8u);")
        source = replace_instructions(source, {0x9afcc: ""})
    elif offset == 0x9bb30:
        resumes.update((0x9bbfd, 0x9bc39, 0x9bc43, 0x9bc4f, 0x9bcb1, 0x9bce5))
        source = replace_between(source, "L_9bbc8: RC_BLOCK(", "  /*9bc4e*/", """L_9bbc8: RC_BLOCK(0x9bbc8u);
  r6 = swd_game_offset(swd_prepare_save_slot((int32_t)r7));""")
        source = replace_instructions(source, {0x9bbb0: ""})
        source = replace_between(source, "L_9bca6: RC_BLOCK(", "L_9bcea: RC_BLOCK(", "")
    elif offset == 0x9bd78:
        resumes.update((0x9c187, 0x9c2f5, 0x9c343, 0x9c395, 0x9c425, 0x9c48f, 0x9c517, 0x9c521))
        for first, last in (("  /*9bf80*/", "  /*9bfb8*/"), ("  /*9c13e*/", "  /*9c18e*/"),
                            ("L_9c3de: RC_BLOCK(", "  /*9c42c*/"), ("L_9c448: RC_BLOCK(", "  /*9c496*/")):
            label = first.split(":", 1)[0]
            code = f"{label}: RC_BLOCK(0x{label[2:]}u);\n" if first.startswith("L_") else ""
            source = replace_between(source, first, last, code + f"  r3 = {slot('r12')};")
        source = replace_instructions(source, dict.fromkeys((0x9c29a, 0x9c2a4, 0x9c2aa), ""))
        source = replace_between(
            source, "  /*9c2ba*/", "L_9c34c: RC_BLOCK(",
            f"  r3 = {slot('r11')};\n  r0 = r3 ? LD32(r3) : UINT32_MAX;")
        source = replace_between(source, "L_9c378: RC_BLOCK(", "L_9c39a: RC_BLOCK(", "")
        source = replace_between(source, "  /*9c50c*/", "  /*9c526*/", f"""  r3 = {slot('r2')};
  if (!r3) goto L_9c538;
  r2 = LD32(r13 + 4u);
  r3 = LD32(r3);""")
    return source


def field(register, member):
    return f"((SwdSaveSlot*)(m + {register}))->{member}"


def port_save_slot_fields(source, address):
    # Apply after the generic native-call pass. These operands are already
    # native pointers except where a lifted pixel or text routine takes one.
    if address == 0x9904c:
        timestamp = field("r6", "timestamp_text")
        pixels = field("r6", "thumbnail_pixels")
        location = field("r6", "location_text")
        progress = field("r6", "progress_data")
        play_time = field("r6", "play_time_text")
        return replace_instructions(source, {
            0x99110: f"{timestamp} = (char*)swd_allocate_zeroed_buffer((int32_t)r0);",
            **dict.fromkeys((0x99114, 0x9911c, 0x9911e, 0x99128, 0x9912c,
                             0x99132, 0x99136, 0x9913a, 0x9913e), ""),
            0x99122: f"uint8_t* date = (uint8_t*){timestamp};",
            0x99124: f'memcpy(date, "{TIMESTAMP_TEMPLATE[:-1].decode("ascii")}", {len(TIMESTAMP_TEMPLATE)}u);',
            0x99146: "rc_st32(date, r3);",
            0x9914c: "r3 = rc_ld8(date);",
            0x99150: "rc_st16(date + 5u, r2);",
            0x9915c: "rc_st16(date + 8u, r2);",
            0x99164: "rc_st16(date + 11u, r2);",
            0x9916c: "rc_st16(date + 14u, r2);",
            0x991b0: f"{pixels} = (uint16_t*)swd_allocate_zeroed_buffer((int32_t)r0);",
            0x991c6: "",
            0x991cc: f"swd_memory_move({pixels}, swd_game_pointer(m, r1), r2);",
            0x991d4: f"r0 = swd_game_offset({pixels});",
            0x991e4: f"{location} = (char*)swd_allocate_zeroed_buffer((int32_t)r0);",
            0x991ea: "",
            0x991ee: f"swd_text_copy({location}, (const char*)swd_game_pointer(m, r1));",
            0x9934a: f"{progress} = (uint8_t*)swd_allocate_zeroed_buffer((int32_t)r0);",
            0x99352: "",
            0x99356: f"swd_memory_move({progress}, swd_game_pointer(m, r1), r2);",
            0x99360: f"{play_time} = (char*)swd_allocate_zeroed_buffer((int32_t)r0);",
            **dict.fromkeys((0x99364, 0x99366, 0x99368, 0x9936c, 0x99398, 0x993ce, 0x993f2), ""),
            **{pc: f"swd_text_append({play_time}, (const char*)swd_game_pointer(m, r1));"
               for pc in (0x9939c, 0x993d2, 0x993f6)},
        })
    if address == 0x9a9e4:
        timestamp = field("r8", "timestamp_text")
        pixels = field("r8", "thumbnail_pixels")
        location = field("r8", "location_text")
        play_time = field("r8", "play_time_text")
        return replace_instructions(source, {
            0x9aba6: f"r12 = swd_game_offset({timestamp});",
            0x9abd2: f"const uint8_t* row_pixels = (const uint8_t*){pixels};",
            0x9abea: "",
            0x9abfa: "const uint8_t* source_row = row_pixels;",
            0x9ac06: "row_pixels += r2;",
            0x9ac0a: "swd_memory_move(swd_game_pointer(m, r0), source_row, r2);",
            **dict.fromkeys((0x9ac2e, 0x9ad34, 0x9ad86), ""),
            **{pc: f"r0 = (uint32_t)swd_text_length({location});" for pc in (0x9ac34, 0x9ad8a)},
            **{pc: f"r3 = swd_game_offset({location});" for pc in (0x9ac54, 0x9adac)},
            0x9ad30: f"r4 = swd_game_offset({play_time});",
            0x9ad36: f"r0 = (uint32_t)swd_text_length({play_time});",
        })
    return source
