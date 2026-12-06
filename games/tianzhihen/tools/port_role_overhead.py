"""Give overhead text and signs to the native map role records."""

from port_events import replace_instructions
from source_inputs import write_changed


def old_role_index(address):
    # The renderer still passes the original array address with its other fields.
    return f"(({address}) - (B + 0xf7748u)) / 0xd8u"


SCRIPT_PATH = {
    0x97d9e: "r0 = 0;",
    0x97da0: "if (!role->overhead_text) goto L_97dae;",
    0x97da2: "r14 = B + 0x97da7u; swd_heap_release(role->overhead_text);",
    0x97daa: "role->overhead_text = NULL;",
    0x97dac: "role->overhead_text_color = r3;",
    0x97dba: "r0 = 0;",
    0x97dbc: "if (!role->overhead_text) goto L_97dca;",
    0x97dbe: "r14 = B + 0x97dc3u; swd_heap_release(role->overhead_text);",
    0x97dc6: "role->overhead_text = NULL;",
    0x97dc8: "role->overhead_text_color = r3;",
    0x97dd8: "role->overhead_text_color = r3;",
    0x97e14: "r14 = B + 0x97e19u; role->overhead_text = swd_allocate_zeroed_buffer((int32_t)r0);",
    0x97e1c: "",
    0x97e1e: "r14 = B + 0x97e23u; swd_memory_fill(role->overhead_text, (int)r1, r2);",
    0x97e22: "",
    0x97e28: "r14 = B + 0x97e2du;\n"
             "r0 = swd_game_offset(swd_memory_move(role->overhead_text, swd_game_pointer(m, r1), r2));",
}

DIALOGUE = {
    0xbd7b4: "r0 = swd_map_objects.roles[LD32(sp + 0xe8u)].overhead_text != NULL;",
    0xbd7bc: "r14 = B + 0xbd7c1u;\n"
             "swd_heap_release(swd_map_objects.roles[LD32(sp + 0xe8u)].overhead_text); r0 = 0;",
    0xbd7c4: "swd_map_objects.roles[r0].overhead_text_color = r3;",
    0xbd7c6: "swd_map_objects.roles[r0].overhead_text = NULL;",
    **dict.fromkeys((0xbe66a, 0xbe66e, 0xbe670, 0xbe672, 0xbe674, 0xbe678), ""),
    0xbe67c: "swd_map_objects.roles[LD32(sp + 0xe8u)].overhead_sign = NULL;",
    **dict.fromkeys((0xbf3e0, 0xbf3e4, 0xbf3e6, 0xbf3ea, 0xbf3ee, 0xbf3f2, 0xbf3f8, 0xbf3fc), ""),
    0xbf400: "swd_map_objects.roles[r2].overhead_sign = r0 < SWD_HEAD_SIGN_COUNT\n"
             "    ? &swd_overlay_animations->head_signs[r0] : NULL;",
}

DRAW = {
    0xc82ce: "sign = role ? role->overhead_sign : NULL;",
    0xc82d0: "if (!sign) goto L_c8336;",
    0xc82d2: "r1 = sign->frame_id;",
    0xc82d6: "r0 = sign->frame_file_id;",
    0xc82e6: "sign = role ? role->overhead_sign : NULL;\nif (!sign) goto L_c8336;",
    0xc830a: "r3 = (uint32_t)sign->offset_x;",
    0xc830c: "r12 = sign->draw_flags;",
    0xc858e: "r9 = role && role->overhead_text;",
    0xc859a: "",
    0xc859c: "r14 = B + 0xc85a1u; r0 = (uint32_t)swd_text_length(role->overhead_text);",
    0xc85ac: "r12 = role->overhead_text_color;",
    0xc85b2: "ST32(sp, swd_game_offset(role->overhead_text));",
}

RESET = {
    0xcfce6: "swd_clear_map_roles();",
    **dict.fromkeys((0xcfcde, 0xcfce8, 0xcfcec, 0xcfcee, 0xcfcf0, 0xcfcf2,
                     0xcfcf6, 0xcfcf8, 0xcfcfa, 0xcfcfc, 0xcfcfe, 0xcfd02, 0xcfd04), ""),
}


def port_role_reset(source):
    start = source.index("void swd_f_000cd5c0(rc_state *s) {\n")
    end = source.index("/* _Z14KillPropStructv */\n", start)
    source = source[:start] + """void swd_f_000cd5c0(rc_state *s) {
  RC_TICK();
  swd_initialize_map_roles();
  rc_return(s);
}

""" + source[end:]
    for label in ("cfcee", "cfcf6", "cfd02"):
        source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
    return source.replace("    case 0xcfd02u: goto L_cfd02;\n", "", 1)


def add_receiver(source, entry, lines):
    signature = f"void swd_f_000{entry:x}(rc_state *s) {{\n  RC_LOCALS(swd_base);\n  RC_SYNC_IN();\n"
    if signature not in source:
        raise ValueError(f"Missing role receiver at {entry:#x}")
    return source.replace(signature, signature + lines, 1)


def port_role_overhead(lifted):
    passes = {
        19: SCRIPT_PATH,
        27: DIALOGUE,
        29: DRAW,
        30: RESET,
    }
    for shard, edits in passes.items():
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if shard == 19:
            source = add_receiver(source, 0x97c88,
                                  "  uint32_t role_index = rc_entry_offset(s, B) == 0x97c88u ? r0 : LD32(sp + 0xcu);\n"
                                  "  SwdMapRole* role = &swd_map_objects.roles[role_index];\n")
        if shard == 29:
            address = "rc_entry_offset(s, B) == 0xc8118u ? r0 : r4"
            source = add_receiver(source, 0xc8118,
                                  f"  uint32_t role_index = {old_role_index(address)};\n"
                                  "  SwdMapRole* role = role_index < SWD_MAP_ROLE_CAPACITY\n"
                                  "      ? &swd_map_objects.roles[role_index] : NULL;\n"
                                  "  SwdActData* sign;\n")
        if shard == 30:
            source = port_role_reset(source)
        write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_table.c"
    source = path.read_text(encoding="utf-8")
    for pc, entry in ((0xcd5fb, 0xcd5c0), (0xcd607, 0xcd5c0), (0xcfd03, 0xcfcbc)):
        source = source.replace(f"  {{{pc:#010x}u, swd_f_{entry:08x}, 0}},\n", "", 1)
    write_changed(path, source.encode("utf-8"))
