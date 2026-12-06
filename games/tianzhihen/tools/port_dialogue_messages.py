"""Use native nodes throughout the map, system, and battle dialogue queues."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


DIALOGUE_MESSAGE_BINDINGS = {
    0xdf980: ("ssMsgHead", "swd_dialogue_message_head", 0x4c,
              (*((pool, SWD_GOT_BASE) for pool in (0x545e4, 0x718fc, 0x72594, 0x77c90, 0x7b2dc,
                                                  0x7cdf0, 0xbc31c, 0xbef04, 0xbfc4c, 0xc4924,
                                                  0xca594, 0xccf70)),
               (0xcaa50, 0xcaa3e), (0xcd790, 0xcd760))),
    0xe02c4: ("pMsg", "swd_battle_dialogue_message", 4,
              tuple((pool, SWD_GOT_BASE) for pool in (0x7b2cc, 0x7c010, 0x7cdec))),
}

MEMBERS = {
    0x00: "frame", 0x04: "portrait", 0x08: "flags", 0x0c: "hold_time", 0x10: "start_tick",
    0x14: "opening_step", 0x16: "speaker_id", 0x18: "close_ticks", 0x1a: "x", 0x1c: "y",
    0x1e: "anchor_x", 0x20: "anchor_y", 0x22: "width", 0x24: "height",
    0x28: "letter_delay", 0x2a: "letter_ticks", 0x2c: "draw_x", 0x2e: "draw_y",
    0x30: "saved_draw_x", 0x32: "saved_draw_y", 0x34: "text_style", 0x38: "text_storage",
    0x3c: "text_begin", 0x40: "text_cursor", 0x44: "caption", 0x48: "next",
}
POINTER_MEMBERS = {
    0x00: "SwdActData", 0x04: "SwdActData", 0x38: "char", 0x3c: "char",
    0x40: "char", 0x44: "char", 0x48: "SwdDialogueMessage",
}
MEMBER_ACCESS = re.compile(r"\b(LDS?16|LD32|ST16|ST32)\(\((r\d+) \+ 0x([0-9a-f]+)u\)(?:, (r\d+))?\)")
INSTRUCTION = re.compile(r"^  /\*([0-9a-f]+)\*/ (.*)$", re.M)
CURSOR = "  struct { SwdDialogueMessage* message; SwdDialogueMessage** link; } dialogue = {0};\n"
BATTLE = "swd_battle_dialogue_message"


def native_members(source, receiver, select):
    def rewrite(line):
        pc = int(line[1], 16)

        def access(match):
            operation, register, offset, value = match.groups()
            if not select(pc, register):
                return match[0]
            offset = int(offset, 16)
            member = f"{receiver}->{MEMBERS[offset]}"
            if operation == "LDS16":
                return f"(uint32_t)(int32_t)(int16_t){member}"
            if operation.startswith("LD"):
                return f"swd_game_offset({member})" if offset in POINTER_MEMBERS else member
            if offset in POINTER_MEMBERS:
                value = f"({POINTER_MEMBERS[offset]}*)swd_game_pointer(m, {value})"
            elif operation == "ST16":
                value = f"(uint16_t){value}"
            return f"{member} = {value}"

        return f"  /*{line[1]}*/ " + MEMBER_ACCESS.sub(access, line[2])

    return INSTRUCTION.sub(rewrite, source)


def cursor_frame(source, start, size):
    entry = f"  if (rc_entry_offset(s, B) != {start:#x}u) switch (rc_entry_offset(s, B)) {{"
    return source.replace(entry, CURSOR + f"  if (rc_entry_offset(s, B) != {start:#x}u)\n"
                          f"    memcpy(&dialogue, sp + {size:#x}u, sizeof(dialogue));\n" + entry, 1)


def setup_call(receiver, caption, return_pc):
    return (f"r14 = B + {return_pc:#x}u;\n"
            f"RC_DIRECT_CALL(B + 0xcb0b9u, B + {return_pc:#x}u, "
            f"swd_setup_dialogue(s, {receiver}, {caption}));")


def port_battle_dialogue_messages(source):
    active_members = {
        0x7b174, 0x7b19e, 0x7b1a4, 0x7b1b4, 0x7b1c8, 0x7b1ce, 0x7b1d6, 0x7b1d8, 0x7b1da, 0x7b1dc,
        0x7bc14, 0x7bc42, 0x7bc44, 0x7bc48, 0x7bc4c, 0x7bc6c, 0x7bcee, 0x7bcf4,
        0x7cbd6, 0x7cc04, 0x7cc06, 0x7cc1a, 0x7cc2c, 0x7cc32, 0x7cc3e, 0x7cc42,
    }
    source = native_members(source, BATTLE, lambda pc, _: pc in active_members)
    return replace_instructions(source, {
        **dict.fromkeys((0x7b090, 0x7b0a2, 0x7b0a4, 0x7b0a6, 0x7b0a8, 0x7b0ac, 0x7b0b0,
                         0x7b162, 0x7b186, 0x7b18e, 0x7bbd2, 0x7bbf2, 0x7bbf6, 0x7bbf8, 0x7bbfa,
                         0x7bbfe, 0x7bc02, 0x7bc06, 0x7bc28, 0x7bc32, 0x7bcd8, 0x7cb30, 0x7cb42,
                         0x7cb44, 0x7cb46, 0x7cb48, 0x7cb4c, 0x7cb50, 0x7cbc2, 0x7cbec, 0x7cbf4,
                         0x7e136), ""),
        **{pc: f"{BATTLE} = swd_create_dialogue_message();" for pc in (0x7b09e, 0x7bbee, 0x7cb3e)},
        **{pc: setup_call(BATTLE, "swd_text_buffers->battle_dialogue_speaker", pc + 5)
           for pc in (0x7b182, 0x7bc24, 0x7cbe8)},
        **{pc: f"swd_append_dialogue_message({BATTLE});" for pc in (0x7b18a, 0x7bc2c, 0x7cbf0)},
    })


def port_talk_system(source):
    active_members = {
        0xbebc2, 0xbf946, 0xbf950, 0xbfa30, 0xbfcc0, 0xbfccc, 0xbfcfc, 0xbfdae, 0xbfde4, 0xbfdea,
        0xbfdf2, 0xbfe7c, 0xbfe88, 0xc19f8, 0xc19fe, 0xc1b84, 0xc1ba8, 0xc1bae, 0xc23da, 0xc2a64,
    }
    source = native_members(source, "dialogue.message", lambda pc, _: pc in active_members)
    size = 0x12c
    save = f"memcpy(sp + {size:#x}u, &dialogue, sizeof(dialogue));"
    source = replace_instructions(source, {
        **dict.fromkeys((0xbebb0, 0xbebb8, 0xbebd2, 0xbf93a, 0xbf93c, 0xbf95a, 0xbfa26, 0xbfa42,
                         0xbfa44, 0xbfa48, 0xbfa4a, 0xbfa4e, 0xbfc8a, 0xbfc92, 0xbfc94, 0xbfc96,
                         0xbfc98, 0xbfe2a, 0xbfeae, 0xc1b94, 0xc1b9a, 0xc1b9c, 0xc1b9e, 0xc1ba0), ""),
        0xbd09c: f"sp -= {size:#x}u + sizeof(dialogue);\n" + save,
        0xbd1e2: f"sp += {size:#x}u + sizeof(dialogue);",
        0xbebbc: "dialogue.link = &swd_dialogue_message_head;\ndialogue.message = *dialogue.link;\n" + save,
        0xbebbe: "if (!dialogue.message) goto L_bebd8;",
        0xbebce: "dialogue.link = &dialogue.message->next;",
        0xbebd0: "dialogue.message = *dialogue.link;\n" + save,
        0xbebd4: "if (dialogue.message) { RC_TICK(); goto L_bebc2; }",
        0xbf940: "dialogue.message = swd_dialogue_message_head;",
        0xbf942: "if (!dialogue.message) goto L_bf95e;",
        0xbf958: "dialogue.message = dialogue.message->next;",
        0xbf95c: "if (dialogue.message) { RC_TICK(); goto L_bf950; }",
        0xbfa2e: "*dialogue.link = dialogue.message->next;",
        0xbfa50: "swd_release_dialogue_message(dialogue.message); r0 = 0;",
        0xbfa56: "dialogue.message = *dialogue.link;\n" + save,
        0xbfc8e: "dialogue.message = swd_create_dialogue_message();\n" + save,
        0xbfe56: setup_call("dialogue.message", "swd_text_buffers->caption", 0xbfe5b),
        0xbfeb0: "swd_append_dialogue_message(dialogue.message);",
        0xc1b96: "dialogue.message = swd_create_dialogue_message();\n" + save,
    })
    return cursor_frame(source, 0xbd088, size)


def port_dialogue_renderer(source):
    size = 0x1c4
    save = f"memcpy(sp + {size:#x}u, &dialogue, sizeof(dialogue));"
    source = replace_instructions(source, {
        **dict.fromkeys((0xc3d48, 0xc3d58, 0xc3d5e, 0xc3d60, 0xc3e30, 0xc4466, 0xc448a, 0xc449c,
                         0xc44b4, 0xc4d16, 0xc4d2e, 0xc4d30, 0xc4d34, 0xc4d36, 0xc4d3a, 0xc4d42,
                         0xc4e2e, 0xc4e30, 0xc4e50, 0xc4e56, 0xc5066, 0xc5068, 0xc508c, 0xc5090,
                         0xc5190, 0xc5192, 0xc5196, 0xc519a, 0xc51a2, 0xc51bc), ""),
        0xc3d34: f"sp -= {size:#x}u + sizeof(dialogue);",
        0xc3d5a: "dialogue.message = swd_dialogue_message_head;\n" + save,
        0xc3d64: "if (!dialogue.message) goto L_c44f6;",
        0xc4270: "dialogue.message->text_begin = NULL;",
        0xc4464: "dialogue.message = dialogue.message->next;\n" + save,
        0xc4468: "if (dialogue.message) { RC_TICK(); goto L_c3e42; }",
        0xc446e: "r4 = r9 = 0;",
        0xc4492: "dialogue.link = &swd_dialogue_message_head;\ndialogue.message = *dialogue.link;\n" + save,
        0xc449a: "if (!dialogue.message) goto L_c44b8;",
        0xc44a8: "r3 = dialogue.message->text_begin != NULL;",
        0xc44b0: "dialogue.link = &dialogue.message->next;",
        0xc44b2: "dialogue.message = *dialogue.link;\n" + save,
        0xc44b6: "if (dialogue.message) { RC_TICK(); goto L_c44a8; }",
        0xc4506: f"sp += {size:#x}u + sizeof(dialogue);",
        0xc4d18: "*dialogue.link = dialogue.message->next;",
        0xc4d3c: "swd_release_dialogue_message(dialogue.message); r0 = 0;",
        0xc4d40: "dialogue.message = *dialogue.link;\n" + save,
        0xc4d44: "if (dialogue.message) { RC_TICK(); goto L_c44a8; }",
        0xc4e34: "if (fz) { dialogue.message->text_cursor = dialogue.message->text_begin + r6; }",
        0xc4e58: "dialogue.message->text_cursor = dialogue.message->text_begin + r8;",
        0xc506c: "if (fz) { dialogue.message->text_cursor = dialogue.message->text_begin + r6; }",
        0xc5092: "dialogue.message->text_cursor = dialogue.message->text_begin + r6;",
        0xc5198: "dialogue.message->text_cursor += 2;",
        0xc519c: "dialogue.message->text_begin += r7;",
        0xc51a6: "dialogue.message->text_begin = dialogue.message->text_cursor;",
        0xc51a8: "r2 = (uint8_t)*dialogue.message->text_cursor;",
        0xc51be: "++dialogue.message->text_cursor;",
    })
    source = native_members(source, "dialogue.message", lambda pc, register: register == "r4" and (
        0xc3e42 <= pc < 0xc44b8 or 0xc4510 <= pc <= 0xc522a))
    return cursor_frame(source, 0xc3d30, size)


def port_dialogue_setup(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0xcb0c0, 0xcb124, 0xcb126, 0xcb12a, 0xcb12c, 0xcb12e, 0xcb130, 0xcb13c,
                         0xcb14e, 0xcb2be, 0xcb2e8, 0xcb5e8, 0xcb5ea, 0xcb5f6, 0xcb610, 0xcb62e,
                         0xcb66a, 0xcb670, 0xcb672, 0xcb674), ""),
        0xcb0bc: "sp -= 0x44u + sizeof(caption) + sizeof(message);\n"
                 "memcpy(sp + 0x44u, &caption, sizeof(caption));\n"
                 "memcpy(sp + 0x44u + sizeof(caption), &message, sizeof(message));",
        0xcb120: "r14 = B + 0xcb125u; message->text_storage = swd_allocate_zeroed_buffer((int32_t)r0);\n"
                 "message->text_begin = message->text_cursor = message->text_storage;",
        0xcb13e: "r14 = B + 0xcb143u; swd_memory_move(message->text_begin, swd_game_pointer(m, r1), r2);",
        0xcb150: "r14 = B + 0xcb155u; r0 = (uint32_t)swd_text_length(message->text_begin);",
        0xcb290: "message->frame = &swd_overlay_animations->dialogue_frames[r4];",
        0xcb294: "r0 = swd_game_offset(message->frame);",
        0xcb376: "r7 = LD32(sp + 0x6cu + sizeof(caption) + sizeof(message));",
        0xcb3ba: "sp += 0x44u + sizeof(caption) + sizeof(message);",
        0xcb58e: "r3 = LD32(sp + 0x68u + sizeof(caption) + sizeof(message));",
        0xcb592: "r3 = LD32(sp + 0x6cu + sizeof(caption) + sizeof(message));",
        0xcb5ee: "message->portrait = &swd_overlay_animations->dialogue_icons[r4];",
        0xcb5f0: "r14 = B + 0xcb5f5u; message->caption = swd_allocate_zeroed_buffer((int32_t)r0);",
        0xcb5f8: "r14 = B + 0xcb5fdu; swd_text_copy_bounded(message->caption, caption, 0x20u);",
        0xcb612: "r2 = message->portrait->file_id;",
        0xcb614: "r3 = message->portrait->action_id;",
        0xcb616: "r4 = message->portrait->sequence_id;",
        0xcb630: "r2 = message->frame->file_id;",
        0xcb632: "r3 = message->frame->action_id;",
        0xcb634: "r6 = message->frame->sequence_id;",
        0xcb66c: "r14 = B + 0xcb671u; swd_heap_release(message->text_storage); r0 = 0;",
        0xcb676: "*message = (SwdDialogueMessage){0};",
        0xcb67c: "sp += 0x44u + sizeof(caption) + sizeof(message);",
        0xcb6a4: "sp += 0x44u + sizeof(caption) + sizeof(message);",
    })
    source = native_members(source, "message", lambda pc, register: (
        0xcb0b8 <= pc <= 0xcb74c and (register == "r5" or pc in (0xcb0be, 0xcb0c6, 0xcb0ce))))
    source = source.replace("const void* text = swd_game_pointer(m, LD32((r5 + 0x3cu)));",
                            "const void* text = message->text_begin;", 1)
    source = source.replace("  swd_setup_dialogue_with_caption(s, caption);",
                            "  SwdDialogueMessage* message = rc_entry_offset(s, swd_base) == 0xcb0b8u\n"
                            "      ? (SwdDialogueMessage*)(s->memory + s->r[0]) : NULL;\n"
                            "  swd_setup_dialogue(s, message, caption);", 1)
    source = source.replace("void swd_setup_dialogue_with_caption(rc_state *s, const char *caption) {",
                            "void swd_setup_dialogue(rc_state *s, SwdDialogueMessage* message, const char* caption) {", 1)
    source = source.replace("  if (rc_entry_offset(s, B) != 0xcb0b8u)\n"
                            "    memcpy(&caption, sp + 0x44u, sizeof(caption));",
                            "  if (rc_entry_offset(s, B) != 0xcb0b8u) {\n"
                            "    memcpy(&caption, sp + 0x44u, sizeof(caption));\n"
                            "    memcpy(&message, sp + 0x44u + sizeof(caption), sizeof(message));\n"
                            "  }", 1)
    return source


def port_system_dialogue(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0xcaa3a, 0xcaa3c, 0xcaa3e, 0xcaa40, 0xcaa42, 0xcaa44, 0xcaa46, 0xcaa48,
                         0xcaa4a, 0xcb7be, 0xcb7d4, 0xcb7da, 0xcc79a, 0xcc7ae, 0xcc7b0, 0xcc7b2,
                         0xcc7b4, 0xcc7b6, 0xcc7b8, 0xcc7bc, 0xcc7be, 0xcc7c2, 0xcc7c4, 0xcc7c8,
                         0xcc7ca, 0xcc7cc, 0xcc7ce, 0xcc7d0, 0xcc7d2, 0xcc7d4), ""),
        0xcaa38: "swd_append_dialogue_message((SwdDialogueMessage*)swd_game_pointer(m, r0));",
        0xcb790: "sp -= 0x10u + sizeof(message);\nmemcpy(sp + 0x10u, &message, sizeof(message));",
        0xcb7c0: "message = swd_create_dialogue_message();\nmemcpy(sp + 0x10u, &message, sizeof(message));",
        0xcb7d6: setup_call("message", "(const char*)swd_game_pointer(m, r2)", 0xcb7db),
        0xcb7dc: "swd_append_dialogue_message(message);",
        0xcb7e6: "sp += 0x10u + sizeof(message);",
        0xcc7aa: "swd_clear_dialogue_messages();",
    })
    for label in ("caa40", "caa42", "cc7b2", "cc7bc", "cc7c2", "cc7c8", "cc7ce"):
        source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
    entry = "  if (rc_entry_offset(s, B) != 0xcb78cu) switch (rc_entry_offset(s, B)) {"
    return source.replace(entry, "  SwdDialogueMessage* message = NULL;\n"
                          "  if (rc_entry_offset(s, B) != 0xcb78cu)\n"
                          "    memcpy(&message, sp + 0x10u, sizeof(message));\n" + entry, 1)


HEAD_TESTS = {
    7: (((0x53b30, 0x53b34), 0x53b36, "r6"), ((0x53d80, 0x53d84), 0x53d86, "r1"),
        ((0x5426a, 0x5426c), 0x5426e, "r3"), ((0x54336, 0x54338), 0x5433a, "r3")),
    13: (((0x71718, 0x7171a), 0x7171c, "r2"), ((0x71b2e, 0x71b38), 0x71b3c, "r3"),
         ((0x71b9a, 0x71b9e), 0x71ba2, "r3"), ((0x71c08, 0x71c0c), 0x71c10, "r3"),
         ((0x71d92, 0x71d9c), 0x71da0, "r3"), ((0x71dee, 0x71df2), 0x71df6, "r1"),
         ((0x72130, 0x72134), 0x72138, "r2"), ((), 0x726d2, "r3")),
    14: (((0x77892, 0x77896), 0x77898, "r3"), ((0x7b1f0, 0x7b1f2), 0x7b1f4, "r3"),
         ((0x7cc54, 0x7cc56), 0x7cc58, "r3")),
    27: (((0xbbd2c, 0xbbd30), 0xbbd32, "r3"),),
    29: (((0xca312, 0xca314), 0xca316, "r3"),),
}


def port_dialogue_messages(lifted, module, got):
    regions = menu_array_regions(module, got, DIALOGUE_MESSAGE_BINDINGS)
    for shard in (7, 13, 14, 27, 28, 29, 30):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        if tests := HEAD_TESTS.get(shard):
            changes = {pc: "" for removals, _, _ in tests for pc in removals}
            changes.update({pc: f"{register} = swd_dialogue_message_head != NULL;" for _, pc, register in tests})
            source = replace_instructions(source, changes)
        if shard == 14:
            source = port_battle_dialogue_messages(source)
        if shard == 27:
            source = port_talk_system(source)
        if shard == 28:
            source = port_dialogue_renderer(source)
        if shard == 29:
            source = port_system_dialogue(port_dialogue_setup(source))
        if shard == 30:
            source = replace_instructions(source, {
                **dict.fromkeys((0xcd75a, 0xcd75c, 0xcd75e, 0xcd762, 0xcd764, 0xcd766, 0xcd768, 0xcd76a,
                                 0xcd76e, 0xcd770, 0xcd774, 0xcd776, 0xcd77a, 0xcd77c, 0xcd77e), ""),
                0xcd760: "swd_clear_dialogue_messages();",
            })
            for label in ("cd764", "cd76e", "cd774", "cd77a"):
                source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
        include = '#include "swd_game_objects.h"\n'
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))

    header = lifted / "swd_decls.h"
    source = header.read_text(encoding="utf-8").replace(
        "void swd_setup_dialogue_with_caption(rc_state *s, const char *caption);",
        "void swd_setup_dialogue(rc_state *s, struct SwdDialogueMessage* message, const char* caption);", 1)
    source = source.replace("struct SwdBattleActorPlacement;\n",
                            "struct SwdBattleActorPlacement;\nstruct SwdDialogueMessage;\n", 1)
    write_changed(header, source.encode("utf-8"))
    return regions
