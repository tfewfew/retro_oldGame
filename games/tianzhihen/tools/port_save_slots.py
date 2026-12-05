"""Use native save slot ownership and preserve the original save parser."""
from port_events import replace_instructions


REMOVED_SAVE_SLOT_ENTRIES = (0x994fc, 0x9a3c4, 0x9a4c8, 0x9a500, 0x9a5d4, 0x9a68c, 0x9a864)
TIMESTAMP_TEMPLATE_ADDRESS = 0xda9f0
TIMESTAMP_TEMPLATE = b"____/__/__ __:__\0"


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
