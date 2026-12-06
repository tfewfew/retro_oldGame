"""Restore named storage for the game's text buffers and character names."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_result_outputs import port_result_routines
from source_inputs import SWD_GOT_BASE, write_changed


TEXT_BUFFERS = {
    0xdfabc: ("sbuf", "battle_number", 0x80, (0x56b44,), ()),
    0xdfc34: ("FightRoleName", "battle_names", 0x80,
              (0x58e3c, 0x5bc88, 0x764b0, 0x76d58, 0x76f20, 0x770c8), ()),
    0xdffa0: ("MainRoleName", "current_names", 0x80,
              (0x5bcc0, 0x7cdb4, 0x9a354, 0x9b9c4, 0xa1668, 0xa1dfc, 0xad140,
               0xafefc, 0xb319c, 0xb417c, 0xc2138, 0xc96cc), ((0xb9c2c, 0xb9a6c),)),
    0xe00a8: ("buf", "battle_message", 0xff, (0x5ff54,), ()),
    0xe0200: ("HelpTxt", "menu_help", 0x80,
              (0x73da4, 0x74bc4, 0x78f94, 0xa7b30, 0xad118, 0xafea8, 0xb90c0),
              ((0xa0470, 0xa041a), (0xaa5bc, 0xaa594), (0xab124, 0xaaa68))),
    0xe02c0: ("TalkStr", "dialogue", 0xff, (0x7b2bc,), ()),
    0xe02d8: ("TalkStr1", "speaker", 0x1e, (0x7cdac,), ()),
    0xe02dc: ("OrginalName", "original_names", 0x80,
              (0x7cdb0, 0xb3198, 0xc96d0), ((0xb9c30, 0xb9b4a),)),
    0xe0330: ("dMessage", "script_message", 0x400,
              (0x97ef4, 0xad128, 0xafe9c, 0xb90d0, 0xbe248, 0xbeef8, 0xc2190, 0xc312c, 0xcea84),
              ((0xbcc80, 0xbcc52),)),
    0xe0360: ("defFile", "default_file_bytes", 0x400,
              (0x994e0, 0x9adf0, 0x9b988, 0xb3164, 0xb5fb4), ((0xb96e4, 0xb966c),)),
    0xe0668: ("optxt", "menu_text", 0x400,
              (0xa1664, 0xa1df8, 0xa2dc0, 0xa3404, 0xa5254, 0xa6724, 0xa6ed8, 0xa7268, 0xa7af4,
               0xa9558, 0xad0fc, 0xafe94, 0xb016c, 0xb03f8, 0xb3158, 0xb4180, 0xb5fac, 0xb6298, 0xb9090),
              ((0xa0bbc, 0xa0aec), (0xb3a7c, 0xb3a30), (0xb7b6c, 0xb7b08), (0xcefd4, 0xcef1a))),
    0xe0b48: ("Caption", "caption", 0x400, (0xc0888, 0xc2180), ()),
}

TEXT_BUFFER_NAMES = {slot: f"swd_text_buffers->{field}" for slot, (_, field, _, _, _) in TEXT_BUFFERS.items()}
SKILL_NAME_BINDINGS = {
    0xdfef4: ("nMagicNmae", "swd_text_buffers->learned_skill_name", 0x18,
              (*((pool, SWD_GOT_BASE) for pool in (0x5a510, 0x75ad8, 0x75c4c, 0x76f34,
                                                  0x770d8, 0x77338, 0x88be0)),
               (0x88f64, 0x88f2e))),
    0xe0214: ("MitemName", "swd_text_buffers->skill_item_name", 0x18,
              ((0x75c34, SWD_GOT_BASE), (0x77334, SWD_GOT_BASE))),
}
BATTLE_ACTION_NAME_BINDINGS = {
    0xe0048: ("StealName", "swd_text_buffers->stolen_item_name", 0x40,
              tuple((pool, SWD_GOT_BASE) for pool in (0x5d1d8, 0x61a40, 0x71954, 0x753ec))),
    0xe0148: ("MagicCastName", "swd_text_buffers->selected_magic_name", 0x14,
              tuple((pool, SWD_GOT_BASE) for pool in (0x65ff8, 0x6e168, 0x73d88, 0x74bbc))),
}
BATTLE_DIALOGUE_SPEAKER_BINDINGS = {
    0xe02c8: ("Role1", "swd_text_buffers->battle_dialogue_speaker", 0x20,
              tuple((pool, SWD_GOT_BASE) for pool in (0x7b2d0, 0x7c014, 0x7cda8, 0x7dab4))),
}
UNUSED_TEXT_SCRATCH_SLOT = 0xe0c58


def port_battle_dialogue_speaker(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_DIALOGUE_SPEAKER_BINDINGS)
    speaker = BATTLE_DIALOGUE_SPEAKER_BINDINGS[0xe02c8][1]
    reset = f"memset({speaker}, 0, sizeof({speaker}));"
    path = lifted / "swd_funcs_014.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0x7b172, 0x7b17c, 0x7bc0c, 0x7bc16, 0x7bc20, 0x7bd64, 0x7bd80, 0x7bd82,
                         0x7bd88, 0x7bd8e, 0x7bd94, 0x7bd9c, 0x7bda0, 0x7bda4,
                         0x7c718, 0x7c730, 0x7c732, 0x7c736, 0x7c738, 0x7c73c, 0x7c740, 0x7c744,
                         0x7c748, 0x7c74c, 0x7c750, 0x7c76e, 0x7c806, 0x7c826,
                         0x7cbd2, 0x7cbde, 0x7d818, 0x7d826, 0x7d828, 0x7d82c, 0x7d82e, 0x7d830,
                         0x7d834, 0x7d838, 0x7d83c, 0x7d840, 0x7d844, 0x7d8ba, 0x7d8d2, 0x7d8d6,
                         0x7d8da, 0x7d8dc, 0x7d8de, 0x7d8e2, 0x7d8e6, 0x7d8ea, 0x7d8ee, 0x7d8f2), ""),
        **dict.fromkeys((0x7bd7c, 0x7c72c, 0x7d824, 0x7d8c8), reset),
        0x7c776: "{\n"
                 f"  const uint32_t capacity = sizeof({speaker});\n"
                 "  const uint32_t bytes = r2 < capacity ? r2 : capacity - 1u;\n"
                 f"  swd_memory_move({speaker}, swd_game_pointer(m, r1), bytes);\n"
                 f"  {speaker}[bytes] = '\\0';\n"
                 "}",
        0x7c812: f"r14 = B + 0x7c817u; r0 = (uint32_t)swd_text_compare({speaker}, swd_text_buffers->speaker);",
        0x7c836: f"r14 = B + 0x7c83bu; CALL_WITH_OUTPUT(swd_replace_dialogue_text, B + 0xca791u, B + 0x7c83bu, {speaker});",
        0x7c83c: f"{speaker}[sizeof({speaker}) - 1u] = '\\0';\n"
                 "r3 = swd_game_offset(swd_fight_dialogue_cursor);",
        **{pc: f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT(swd_setup_dialogue_with_caption, B + 0xcb0b9u, "
               f"B + {pc + 5:#x}u, {speaker});" for pc in (0x7b182, 0x7bc24, 0x7cbe8)},
    })
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        0xca794: "sp -= sizeof(text);\nmemcpy(sp, &text, sizeof(text));",
        0xca79e: "r6 = r4 < r9 ? (uint8_t)text[r4] : 0;",
        0xca7bc: "",
        0xca7be: "if (!r9) goto L_ca7b0;\n"
                 "r0 = r0 < r9 ? r0 : r9 - 1u;\n"
                 "r2 = r9 - (r4 > r0 ? r4 : r0);",
        0xca7c4: "",
        0xca7c6: "r14 = B + 0xca7cbu; swd_memory_move(text + r5, text + r4, r2);",
        0xca7ca: "",
        0xca7d0: "r14 = B + 0xca7d5u; swd_memory_move(text, swd_game_pointer(m, r1), r2);",
        0xcb0bc: "sp -= 0x44u + sizeof(caption);\nmemcpy(sp + 0x44u, &caption, sizeof(caption));",
        0xcb0da: "",
        0xcb2a0: "",
        0xcb2a2: "r3 = (uint32_t)(int32_t)(int8_t)caption[0];",
        0xcb376: "r7 = LD32(sp + 0x6cu + sizeof(caption));",
        0xcb3ba: "sp += 0x44u + sizeof(caption);",
        0xcb58e: "r3 = LD32(sp + 0x68u + sizeof(caption));",
        0xcb592: "r3 = LD32(sp + 0x6cu + sizeof(caption));",
        0xcb5f4: "",
        0xcb5f8: "r14 = B + 0xcb5fdu; swd_text_copy_bounded((char*)swd_game_pointer(m, r0), caption, 0x20u);",
        0xcb67c: "sp += 0x44u + sizeof(caption);",
        0xcb6a4: "sp += 0x44u + sizeof(caption);",
    })
    for pc in ("ca7b2", "ca7d6"):
        marker = f"  /*{pc}*/ {{ uint8_t *a_ = sp;"
        source = source.replace(marker, f"  /*{pc}*/ sp += sizeof(text);\n  {{ uint8_t *a_ = sp;", 1)
    for pc, function, declaration, offset, register in (
        ("ca790", "swd_replace_dialogue_text", "char *text", "0u", 0),
        ("cb0b8", "swd_setup_dialogue_with_caption", "const char *caption", "0x44u", 2),
    ):
        old = f"void swd_f_000{pc}(rc_state *s)"
        new = f"void {function}(rc_state *s, {declaration})"
        cast = declaration.split("*")[0].strip() + "*"
        param = declaration.split("*")[1]
        source = source.replace(old + " {", old + " {\n"
                                f"  {declaration} = rc_entry_offset(s, swd_base) == 0x{pc}u\n"
                                f"      ? ({cast})(s->memory + s->r[{register}]) : NULL;\n"
                                f"  {function}(s, {param});\n"
                                "}\n\n" + new + " {", 1)
        entry = f"  if (rc_entry_offset(s, B) != 0x{pc}u) switch (rc_entry_offset(s, B)) {{"
        source = source.replace(entry, f"  if (rc_entry_offset(s, B) != 0x{pc}u)\n"
                                f"    memcpy(&{param}, sp + {offset}, sizeof({param}));\n" + entry, 1)
        declarations = lifted / "swd_decls.h"
        header = declarations.read_text(encoding="utf-8").replace(old + ";", old + ";\n" + new + ";", 1)
        write_changed(declarations, header.encode("utf-8"))
    write_changed(path, source.encode("utf-8"))
    return regions


def retire_unused_text_scratch(lifted, module, got):
    # The displacement also encodes -128 in arithmetic and text layout.
    # The initialized image contains no address alias apart from this GOT word.
    return menu_array_regions(module, got, {
        UNUSED_TEXT_SCRATCH_SLOT: ("txttmp", None, 0x400, ()),
    })


def port_skill_names(lifted, module, got):
    regions = menu_array_regions(module, got, SKILL_NAME_BINDINGS)
    skill = "swd_text_buffers->learned_skill_name"
    item = "swd_text_buffers->skill_item_name"

    def copy_text(destination):
        return (f"swd_text_copy_bounded({destination}, (const char*)swd_game_pointer(m, r1), "
                f"sizeof({destination})); r0 = swd_game_offset({destination});")

    edits = {
        8: {
            **dict.fromkeys((0x5a394, 0x5a398, 0x5a39c, 0x5a39e, 0x5a3a4, 0x5a3a6, 0x5a3aa,
                             0x5a3ae, 0x5a3b2), ""),
            0x5a3a2: f"memset({skill}, 0, sizeof({skill})); (void)ADDS(4u, 4u, 0);",
        },
        13: {
            **dict.fromkeys((0x75a60, 0x75a6a, 0x75aea, 0x75af0, 0x75af4, 0x75af6, 0x75afc, 0x75b00,
                             0x75b04, 0x75b08, 0x75b0c, 0x75b7e, 0x75b86, 0x75c1c, 0x76ed2), ""),
            0x75a6e: f"r14 = B + 0x75a73u; {copy_text(skill)}",
            0x75afa: f"memset({item}, 0, sizeof({item})); (void)ADDS(4u, 4u, 0);",
            0x75b88: f"r14 = B + 0x75b8du; {copy_text(skill)}",
            0x75c26: f"{copy_text(item)} EXIT(r14);",
            0x76ed8: f"r2 = swd_game_offset({skill});",
        },
        14: {
            **dict.fromkeys((0x77068, 0x77110, 0x77112, 0x77124, 0x77128, 0x77200, 0x77202), ""),
            0x7706e: f"r2 = swd_game_offset({skill});",
            0x77114: f"r3 = (uint8_t){item}[0];",
            0x77126: f"r3 = swd_game_offset({item});",
            0x7712c: f"r2 = swd_game_offset({skill});",
            0x7719e: f"r3 = (uint8_t){item}[0];",
            0x77206: f"r2 = swd_game_offset({skill});",
            0x7726e: f"r2 = swd_game_offset({skill});",
            0x772f4: f"r2 = swd_game_offset({item});",
        },
        17: {
            **dict.fromkeys((0x88b0c, 0x88b18, 0x88f24, 0x88f2a, 0x88f2c), ""),
            0x88b1e: f"r14 = B + 0x88b23u; {copy_text(skill)}",
            0x88f30: f"r14 = B + 0x88f35u; {copy_text(skill)}",
        },
    }
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        include = '#include "swd_game_state.h"\n'
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_battle_action_names(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_ACTION_NAME_BINDINGS)
    magic = "swd_text_buffers->selected_magic_name"
    item = "swd_text_buffers->stolen_item_name"

    edits = {
        9: {
            **dict.fromkeys((0x5d032, 0x5d03c, 0x5d040, 0x5d0a8), ""),
            0x5d042: f"r14 = B + 0x5d047u; memset({item}, ' ', sizeof({item}));",
            0x5d094: f"r0 = swd_game_offset({item});",
            0x5d0ba: "r14 = B + 0x5d0bfu; CALL_WITH_OUTPUT(swd_f_00079c04_body, "
                     f"B + 0x79c05u, B + 0x5d0bfu, {item});",
        },
        10: {
            **dict.fromkeys((0x611f2, 0x611fa, 0x611fc, 0x61240, 0x65858, 0x6585e, 0x65862, 0x65864,
                             0x6586a, 0x6586c, 0x65870, 0x65874), ""),
            0x611fe: f"r14 = B + 0x61203u; memset({item}, 0, sizeof({item}));",
            0x61224: f"r0 = swd_game_offset({item});",
            0x6124c: "r14 = B + 0x61251u; CALL_WITH_OUTPUT(swd_f_00079c04_body, "
                     f"B + 0x79c05u, B + 0x61251u, {item});",
            0x65868: f"memset({magic}, 0, sizeof({magic})); (void)ADDS(4u, 4u, 0);",
        },
        12: {
            **dict.fromkeys((0x6dc5a, 0x6dc6e, 0x6df86, 0x6dfa4, 0x6dfe0, 0x6e026, 0x6e03e), ""),
            0x6dc70: f"r14 = B + 0x6dc75u; memset({magic}, (int)r1, sizeof({magic}));",
            0x6e040: f"r14 = B + 0x6e045u; memset({magic}, (int)r1, sizeof({magic}));",
        },
        13: {
            **dict.fromkeys((0x71876, 0x71880, 0x7188c, 0x718b6, 0x739ca, 0x739dc, 0x739e4, 0x739ec,
                             0x739ee, 0x73ad4, 0x73b6c, 0x73b7a, 0x73cc4, 0x749c2, 0x749cc, 0x749d2,
                             0x749f6, 0x75168, 0x75178, 0x75186, 0x75194, 0x751b4, 0x751c2, 0x752e0), ""),
            0x71898: "r14 = B + 0x7189du; CALL_WITH_OUTPUT(swd_f_00087af4_body, "
                     f"B + 0x87af5u, B + 0x7189du, {item});",
            0x718be: "r14 = B + 0x718c3u; CALL_WITH_OUTPUT(swd_f_00087b64_body, "
                     f"B + 0x87b65u, B + 0x718c3u, {item});",
            0x739f4: "r14 = B + 0x739f9u; CALL_WITH_OUTPUT(swd_f_0007fd9c_body, "
                     f"B + 0x7fd9du, B + 0x739f9u, {magic});",
            0x73b92: "r14 = B + 0x73b97u; CALL_WITH_OUTPUT(swd_f_0007fd9c_body, "
                     f"B + 0x7fd9du, B + 0x73b97u, {magic});",
            0x74a04: "r14 = B + 0x74a09u; CALL_WITH_OUTPUT(swd_f_0007fd9c_body, "
                     f"B + 0x7fd9du, B + 0x74a09u, {magic});",
            0x75188: f"r14 = B + 0x7518du; memset({item}, 0, r2);",
            0x7519c: "r14 = B + 0x751a1u; CALL_WITH_OUTPUT(swd_f_00087af4_body, "
                     f"B + 0x87af5u, B + 0x751a1u, {item});",
            0x751b6: f"r14 = B + 0x751bbu; memset({item}, 0, r2);",
            0x751c8: "r14 = B + 0x751cdu; CALL_WITH_OUTPUT(swd_f_00087b64_body, "
                     f"B + 0x87b65u, B + 0x751cdu, {item});",
            0x752ea: f"r14 = B + 0x752efu; memset({item}, 0, r2);",
            0x752fe: f"r0 = swd_game_offset({item});",
        },
    }
    for name, draw_sites in (
        (magic, (0x73ae6, 0x73cce, 0x74a26, 0x74a76)),
        (item, (0x7528a, 0x752ca, 0x75328, 0x75372)),
    ):
        edits[13].update({pc: f"ST32(sp, swd_game_offset({name}));" for pc in draw_sites})

    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        include = '#include "swd_game_state.h"\n'
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))

    port_result_routines(lifted, {
        0x7fd9c: ("char", 0x50, (0x7fe0a, 0x7fe86), {
            0x7fdfe: "r2 = LD32(sp + 0x54u + sizeof(output));",
            0x7fe7a: "r2 = LD32(sp + 0x54u + sizeof(output));",
            0x7fea0: "",
            0x7fea4: "r14 = B + 0x7fea9u; "
                     f"swd_text_copy_bounded(output, (const char*)swd_game_pointer(m, r1), sizeof({magic}));",
            0x7feba: "if (fn) { r3 = LD32(sp + 0x54u + sizeof(output)); }",
            0x7fed0: "r2 = LD32(sp + 0x54u + sizeof(output));",
            0x7fee8: "if (fn) { r2 = LD32(sp + 0x54u + sizeof(output)); }",
            0x7fef4: "r2 = LD32(sp + 0x54u + sizeof(output));",
        }),
        0x87af4: ("char", 24, (0x87b0a, 0x87b34, 0x87b44), {
            0x87afc: "",
            0x87b2a: "",
            0x87b2e: "r14 = B + 0x87b33u; "
                     f"swd_text_copy_bounded(output, (const char*)swd_game_pointer(m, r1), sizeof({item}));",
        }),
        0x87b64: ("char", 16, (0x87b78, 0x87b98), {
            0x87b66: "",
            0x87b8e: "",
            0x87b92: "r14 = B + 0x87b97u; "
                     f"swd_text_copy_bounded(output, (const char*)swd_game_pointer(m, r1), sizeof({item}));",
        }),
    }, (15, 17))
    for shard in (15, 17):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        if '#include "swd_game_state.h"\n' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n'
                                    '#include "swd_game_state.h"\n', 1)
            write_changed(path, source.encode("utf-8"))
    return regions

# These loads recover the original GOT base from a saved register or a private frame.
INDIRECT_REFERENCES = {
    9: {0x5f858: ("r4", "battle_message"), 0x5f954: ("r4", "battle_message"),
        0x5ff34: ("r4", "battle_message")},
    13: {0x74aee: ("r7", "menu_help")},
    14: {0x78ce8: ("r3", "menu_help")},
    20: {0x9a0a4: ("r0", "current_names")},
    22: {0xa703a: ("r6", "menu_text")},
    24: {0xacca8: ("r4", "menu_text"), 0xaf4be: ("r3", "menu_text"), 0xaf51a: ("r9", "script_message"),
         0xaf5c2: ("r3", "menu_help"), 0xaf9ca: ("r6", "menu_text"), 0xaf9cc: ("r2", "current_names"),
         0xafabe: ("r5", "menu_text"), 0xafd80: ("r2", "script_message"), 0xafd84: ("r5", "menu_text"),
         0xaffa8: ("r5", "menu_text")},
    26: {0xb8a38: ("r5", "menu_help"), 0xb8c98: ("r5", "script_message"),
         0xb8f4a: ("r4", "script_message"), 0xb8f8a: ("r5", "script_message")},
}

BUFFER_EDITS = {
    9: {0x5b236: "r14 = B + 0x5b23bu; memset(swd_text_buffers->battle_names, 0, "
                  "sizeof(swd_text_buffers->battle_names));"},
    14: {
        0x7aff0: "r14 = B + 0x7aff5u; r0 = swd_game_offset(swd_memory_fill(swd_text_buffers->dialogue, (int)r1, r2));",
        0x7affa: "r14 = B + 0x7afffu; r0 = swd_game_offset(swd_memory_move(swd_text_buffers->dialogue, "
                 "swd_game_pointer(m, r1), r2));",
        **dict.fromkeys((0x7c7f0, 0x7c7f8, 0x7c7fe, 0x7c808, 0x7c80c, 0x7c80e), ""),
        0x7c7ea: "memset(swd_text_buffers->speaker, 0, sizeof(swd_text_buffers->speaker));",
        0x7c802: "rc_st32((uint8_t*)swd_text_buffers->speaker, r0);",
        0x7c812: "r14 = B + 0x7c817u; r0 = (uint32_t)swd_text_compare("
                 "(const char*)swd_game_pointer(m, r0), swd_text_buffers->speaker);",
        0x7c830: "r2 = swd_game_offset(swd_text_buffers->current_names[r10]);",
    },
    19: {0x97e66: "swd_text_buffers->script_message[0] = (char)r1;",
         0x97e68: "swd_text_buffers->script_message[1] = (char)r1;"},
    21: {0xa041a: "swd_text_buffers->menu_help[0] = (char)r3;"},
    27: {0xbeafc: "swd_text_buffers->script_message[0] = (char)r3;",
         0xbeb66: "r14 = B + 0xbeb6bu; r0 = swd_game_offset(swd_text_copy(swd_script_blocked_messages[r9], "
                  "swd_text_buffers->script_message));"},
}

ADDRESS = re.compile(r"\(B \+ (0x[0-9a-f]+)u\) /\* (\w+) \*/")


def port_text_buffers(lifted, module, got):
    regions = menu_array_regions(module, got, {
        slot: (symbol, TEXT_BUFFER_NAMES[slot], size, (*((pool, SWD_GOT_BASE) for pool in pools), *pc_relative))
        for slot, (symbol, _, size, pools, pc_relative) in TEXT_BUFFERS.items()
    })
    names = {got[slot].target: (got[slot].symbol, binding) for slot, binding in TEXT_BUFFER_NAMES.items()}
    replaced = set()

    def named_buffer(match):
        address = int(match[1], 16)
        if address not in names:
            return match[0]
        symbol, binding = names[address]
        if symbol != match[2]:
            raise ValueError(f"Unexpected text buffer reference to {match[2]} at {address:#x}")
        replaced.add(symbol)
        return f"swd_game_offset({binding})"

    for path in sorted(lifted.glob("swd_funcs_*.c")):
        shard = int(path.stem[-3:])
        source = path.read_text(encoding="utf-8")
        updated = ADDRESS.sub(named_buffer, source)
        edits = {pc: f"{register} = swd_game_offset(swd_text_buffers->{field});"
                 for pc, (register, field) in INDIRECT_REFERENCES.get(shard, {}).items()}
        edits.update(BUFFER_EDITS.get(shard, {}))
        if edits:
            updated = replace_instructions(updated, edits)
        if updated != source:
            for header in ("swd_runtime.h", "swd_game_state.h"):
                include = f'#include "{header}"\n'
                if include not in updated:
                    updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
            write_changed(path, updated.encode("utf-8"))
    if replaced != {symbol for symbol, _ in names.values()} - {"buf"}:
        raise ValueError("Text buffer references changed")
    return regions
