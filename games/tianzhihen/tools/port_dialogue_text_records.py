"""Give retained dialogue text records native links and text pointers."""

from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import write_changed


TEXT_RECORD_SLOT = 0xe0a8c
TEXT_RECORD_BINDING = "swd_text_record_head"
DEBUG_TEXT_SLOT = 0xe0bac
DEBUG_TEXT_BINDING = "swd_debug_text_head"


def port_dialogue_text_records(lifted, module, got):
    regions = retired_damage_regions(module, got, {
        TEXT_RECORD_SLOT: ("gTxtRecHead", TEXT_RECORD_BINDING, 8, (0xbe1f8, 0xcb754)),
    })

    script = lifted / "swd_funcs_027.c"
    source = replace_instructions(script.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xbdc08, 0xbdc0c, 0xbdc10, 0xbdc12, 0xbdc14, 0xbdc16, 0xbdc18,
                         0xbdc1a, 0xbdc1c, 0xbdc20, 0xbdc22, 0xbdc26, 0xbdc28, 0xbdc2c,
                         0xbdc30, 0xbdc32, 0xbdc34, 0xbdc36, 0xbdc38, 0xbdc3a, 0xbdc3c,
                         0xbdc56, 0xbdc5c, 0xbdc8e, 0xbdc90, 0xbdc9c, 0xbdc9e, 0xbdca2, 0xbdca4), ""),
        0xbdc40: "text_record = swd_append_text_record(0x100);\nr4 = 0;\nr3 = LD32((sp + 0x108u));",
        0xbdc60: "if (r9 < 0x100u - 3u) { text_record->text[r9] = (char)r4; }",
        0xbdc96: "text_suffix = r1 < 0x100u - 3u ? r1 : 0x100u - 3u;\n"
                 "text_record->text[text_suffix] = (char)r4;",
        0xbdca0: "text_record->text[text_suffix + 1u] = (char)r7;",
        0xbdca6: "text_record->text[text_suffix + 2u] = (char)r2;",
    })
    entry = "  if (rc_entry_offset(s, B) != 0xbd088u) switch (rc_entry_offset(s, B)) {"
    source = source.replace(entry, "  SwdTextRecord* text_record = NULL;\n"
                            "  uint32_t text_suffix = 0;\n" + entry, 1)
    for label in ("bdc12", "bdc14", "bdc20", "bdc2c"):
        source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
    write_changed(script, source.encode("utf-8"))

    dialogue = lifted / "swd_funcs_029.c"
    source = replace_instructions(dialogue.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xcb154, 0xcb158, 0xcb15a, 0xcb162, 0xcb164, 0xcb166, 0xcb16a, 0xcb16c,
                         0xcb16e, 0xcb174, 0xcb176, 0xcb178, 0xcb17c, 0xcb17e, 0xcb182, 0xcb184,
                         0xcb186, 0xcb188, 0xcb18c, 0xcb18e, 0xcb190, 0xcb194, 0xcb198,
                         0xcb19a, 0xcb19e, 0xcb1a2), ""),
        0xcb170: "{\n"
                 "  SwdTextRecord* record = swd_append_text_record((int32_t)r9);\n"
                 "  const void* text = swd_game_pointer(m, LD32((r5 + 0x3cu)));\n"
                 "  const uint32_t bytes = r9 < 0x200u ? r9 : 0x200u;\n"
                 "  swd_memory_move(record->text, text, bytes);\n"
                 "}",
    })
    for label in ("cb164", "cb166", "cb174", "cb182"):
        source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
    write_changed(dialogue, source.encode("utf-8"))
    return regions


def port_debug_text(lifted, module, got):
    regions = retired_damage_regions(module, got, {
        DEBUG_TEXT_SLOT: ("DbgTextHead", DEBUG_TEXT_BINDING, 0x88, ()),
    })
    if read_word(module.initial, 0xc7764, 4) != DEBUG_TEXT_SLOT - 0xc76de:
        raise ValueError("Unexpected debug text head displacement")

    path = lifted / "swd_funcs_029.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xc76b4, 0xc76da, 0xc76dc, 0xc7702, 0xc770c, 0xc7710, 0xc7746,
                         0xc774a, 0xc7754, 0xc7758), ""),
        0xc76b2: "sp -= 0x14u + sizeof(cursor);\nmemcpy(sp + 0x14u, &cursor, sizeof(cursor));",
        0xc76de: "cursor.link = &swd_debug_text_head;\ncursor.node = *cursor.link;",
        0xc76e2: "if (!cursor.node) goto L_c7706;",
        0xc76ea: "memcpy(sp + 0x14u, &cursor, sizeof(cursor));\nNZ(14u); r0 = 14u;",
        0xc76f2: "r2 = cursor.node->frames_left;",
        0xc76f8: "cursor.node->frames_left = r2;",
        0xc76fc: "cursor.link = &cursor.node->next;",
        0xc76fe: "cursor.node = *cursor.link;",
        0xc7704: "if (cursor.node) { RC_TICK(); goto L_c76ea; }",
        0xc7706: "sp += 0x14u + sizeof(cursor);",
        0xc7712: "r14 = B + 0xc7717u; r0 = (uint32_t)swd_text_length(cursor.node->text);",
        0xc7726: "ST32(sp, swd_game_offset(cursor.node->text));",
        0xc774c: "*cursor.link = cursor.node->next;",
        0xc7750: "r14 = B + 0xc7755u; swd_heap_release(cursor.node); r0 = 0;\n"
                 "cursor.node = *cursor.link;",
        0xc775a: "if (cursor.node) { RC_TICK(); goto L_c76ea; }",
    })
    entry = "  if (rc_entry_offset(s, B) != 0xc76a8u) switch (rc_entry_offset(s, B)) {"
    source = source.replace(entry,
                            "  struct { SwdDebugText* node; SwdDebugText** link; } cursor = {0};\n"
                            "  if (rc_entry_offset(s, B) != 0xc76a8u)\n"
                            "    memcpy(&cursor, sp + 0x14u, sizeof(cursor));\n" + entry, 1)
    write_changed(path, source.encode("utf-8"))
    return regions | {(0xc7764, 4)}
