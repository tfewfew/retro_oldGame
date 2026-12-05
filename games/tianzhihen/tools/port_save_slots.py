"""Replace the save slot index tree and inlined searches with a native map."""
from port_events import replace_instructions


REMOVED_SAVE_SLOT_ENTRIES = (0x9a3c4, 0x9a4c8, 0x9a500, 0x9a5d4, 0x9a68c, 0x9a864)


def replace_between(source, first, last, code):
    start = source.index(first)
    end = source.index(last, start + len(first))
    return source[:start] + code + "\n" + source[end:]


def slot(index):
    return f"swd_game_offset(swd_save_slot((int32_t){index}))"


def port_save_slot_source(source, offset, resumes):
    if offset == 0x9a8b0:
        resumes.update((0x9a90b, 0x9a94b, 0x9a98f))
        source = replace_between(source, "  /*9a8d2*/", "  /*9a90e*/", f"""L_9a8d6: RC_BLOCK(0x9a8d6u);
  r0 = {slot('r5')};""")
        source = replace_between(source, "L_9a912: RC_BLOCK(", "  /*9a998*/", """L_9a912: RC_BLOCK(0x9a912u);
  swd_discard_save_slot((int32_t)r5);
  r5 = ADDS(r5, 1, 0);""")
    elif offset == 0x9a9e4:
        resumes.add(0x9ab19)
        source = replace_between(source, "L_9aa00: RC_BLOCK(", "  /*9aa2a*/", f"""L_9aa00: RC_BLOCK(0x9aa00u);
  r8 = {slot('r5')};""")
        source = replace_between(source, "L_9ab02: RC_BLOCK(", "L_9ab1c: RC_BLOCK(", "")
    elif offset == 0x9ae10:
        resumes.update((0x9af77, 0x9afc5))
        source = replace_between(source, "  /*9af2e*/", "  /*9af82*/", f"  r3 = {slot('r4')};")
        source = replace_between(source, "  /*9af86*/", "  /*9afc8*/", "L_9afc8: RC_BLOCK(0x9afc8u);")
        source = replace_instructions(source, {0x9afcc: ""})
    elif offset == 0x9bb30:
        resumes.update((0x9bbfd, 0x9bc39, 0x9bce5))
        source = replace_between(source, "L_9bbc8: RC_BLOCK(", "  /*9bc3c*/", f"""L_9bbc8: RC_BLOCK(0x9bbc8u);
  r6 = {slot('r7')};
  if (!r6) goto L_9bca6;""")
        source = replace_instructions(source, {0x9bbb0: "", 0x9bcaa: ""})
        source = replace_between(source, "L_9bcb0: RC_BLOCK(", "L_9bcea: RC_BLOCK(", """L_9bcb0: RC_BLOCK(0x9bcb0u);
  r6 = r0;
  swd_set_save_slot((int32_t)r7, (SwdSaveSlot*)swd_game_pointer(m, r6));
  goto L_9bc4e;""")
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
