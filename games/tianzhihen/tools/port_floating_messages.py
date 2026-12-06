"""Use a native linked list for floating battle messages."""

from port_android import FUNCTION
from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import write_changed


FLOATING_MESSAGES_SLOT = 0xdfcb8
FLOATING_MESSAGES_BINDING = "swd_floating_messages"


ADD_MESSAGE = {
    0x79c08: "",
    0x79c22: "",
    0x79c24: "r14 = B + 0x79c29u; message = swd_allocate_zeroed_buffer(sizeof(*message));\n"
             "message->text = text;\n"
             "memcpy(sp + 32u, &message, sizeof(message));",
    0x79c28: "", 0x79c2a: "", 0x79c2c: "", 0x79c2e: "",
    0x79c32: "message->y = r8;",
    0x79c36: "",
    0x79c38: "message->x = r10;",
    0x79c3c: "message->frames_left = (uint16_t)r9;",
    0x79c40: "",
    0x79c42: "r14 = B + 0x79c47u; r0 = (uint32_t)swd_text_length(message->text);",
    0x79c46: "r2 = LD32(sp + 32u + sizeof(message));",
    0x79c48: "r3 = message->flags;",
    0x79c4c: "message->flags = r3;",
    0x79c4e: "message->text_length = r0;",
    0x79c5a: "if (fn) { message->y = r1; }",
    0x79c60: "if (fn) { message->draw_y = r2; }",
    0x79c70: "message->y = r2;",
    0x79c80: "r3 = LD32(sp + 32u + sizeof(message));",
    0x79c96: "if (fz) { message->has_color_codes = (uint16_t)r0; }",
    0x79c98: "if (fz) { r3 = message->text_length; }",
    0x79c9c: "if (fz) { message->text_length = r3; }",
    0x79ca2: "r1 = (uint8_t)message->text[r2];",
    **dict.fromkeys((0x79ce4, 0x79ce6, 0x79ce8, 0x79cea, 0x79cec, 0x79cee, 0x79cf0, 0x79cf4), ""),
    0x79cf2: "{\n"
             "  SwdFloatingMessage** tail = &swd_floating_messages;\n"
             "  while (*tail) { RC_TICK(); tail = &(*tail)->next; }\n"
             "  *tail = message;\n"
             "}",
}

SAVE_CURSOR = "memcpy(sp + 0xbcu, &cursor, sizeof(cursor));"

SHOW_MESSAGE = {
    **dict.fromkeys((0x79d3a, 0x79d3e, 0x79d42, 0x79d44, 0x79e0c, 0x79e30, 0x79e4a, 0x79e60,
                     0x79e98, 0x79eb4, 0x79eba, 0x79ebe, 0x79ee4, 0x79ee8, 0x79eea, 0x79eec,
                     0x79f10, 0x79f4e, 0x79f64, 0x79f7e), ""),
    0x79d14: "sp -= 0xbcu + sizeof(cursor);\n" + SAVE_CURSOR,
    0x79d40: "cursor.message = swd_floating_messages;\n" + SAVE_CURSOR,
    0x79d46: "if (!cursor.message) { goto L_79ef2; }",
    0x79e16: "r3 = (uint8_t)cursor.message->text[0];",
    0x79e3c: "r2 = (uint8_t)cursor.message->text[r11];",
    0x79e4c: "r3 = (uint8_t)cursor.message->text[r12];",
    0x79e68: "r2 = (uint8_t)cursor.message->text[r11];",
    0x79e9e: "r3 = (uint8_t)cursor.message->text[r11];",
    0x79eb2: "cursor.message = cursor.message->next;\n" + SAVE_CURSOR,
    0x79eb6: "if (cursor.message) { RC_TICK(); goto L_79d6a; }",
    0x79ebc: "cursor.message = swd_floating_messages;",
    0x79ec0: "if (!cursor.message) { goto L_7a180; }",
    0x79ec8: "cursor.link = &swd_floating_messages;\n" + SAVE_CURSOR,
    0x79ee0: "cursor.link = &cursor.message->next;",
    0x79ee2: "cursor.message = *cursor.link;\n" + SAVE_CURSOR,
    0x79ee6: "if (cursor.message) { RC_TICK(); goto L_79ed8; }",
    0x79eee: "if (!swd_floating_messages) { goto L_7a180; }",
    0x79efe: "sp += 0xbcu + sizeof(cursor);",
    0x79f12: "r14 = B + 0x79f17u; r0 = swd_text_atoi(cursor.message->text + r6);",
    0x79f50: "*cursor.link = cursor.message->next;",
    0x79f66: "r14 = B + 0x79f6bu; swd_heap_release(cursor.message); r0 = 0;",
    0x79f7c: "cursor.message = *cursor.link;\n" + SAVE_CURSOR,
    0x79f80: "if (cursor.message) { RC_TICK(); goto L_79ed8; }",
}


def add_message_frame(source):
    source = replace_instructions(source, ADD_MESSAGE)
    source = source.replace("void swd_f_00079c04(rc_state *s) {",
                            "void swd_f_00079c04_body(rc_state *s, const char *text) {", 1)
    entry = "  if (rc_entry_offset(s, B) != 0x79c04u) switch (rc_entry_offset(s, B)) {"
    source = source.replace(entry, "  // The private frame keeps the node alive across call continuations.\n"
                            "  SwdFloatingMessage* message = NULL;\n"
                            "  if (rc_entry_offset(s, B) != 0x79c04u)\n"
                            "    memcpy(&message, sp + 32u, sizeof(message));\n" + entry, 1)
    source = source.replace("  /*79c04*/ {", "  sp -= sizeof(message);\n  /*79c04*/ {", 1)
    source = source.replace("*w_ = (sp + 32u);", "*w_ = (sp + 32u + sizeof(message));")
    return source + (
        "void swd_f_00079c04(rc_state *s) {\n"
        "  const char *text = rc_entry_offset(s, swd_base) == 0x79c04u\n"
        "      ? (const char*)(s->memory + s->r[3]) : NULL;\n"
        "  swd_f_00079c04_body(s, text);\n"
        "}\n\n"
    )


def show_message_frame(source):
    edits = SHOW_MESSAGE.copy()
    message = "cursor.message"
    for field, reads in (
        ("x", ((0x79d70, "r6"),)),
        ("y", ((0x79d6c, "r4"), (0x79f24, "r1"), (0x7a12a, "r1"))),
        ("text_length", ((0x79d8c, "r2"), (0x79db8, "r3"), (0x79f84, "r3"), (0x79fc0, "r1"),
                         (0x7a080, "r5"), (0x7a0d4, "r5"), (0x7a126, "r0"))),
        ("draw_x", ((0x79dbe, "r4"), (0x79f8a, "r4"), (0x7a084, "r0"), (0x7a0c2, "r3"),
                    (0x7a0d8, "r0"), (0x7a116, "r3"), (0x7a12e, "r12"))),
        ("draw_y", ((0x79fc6, "r3"), (0x7a134, "r5"), (0x7a176, "r3"))),
        ("flags", ((0x79d6a, "r3"), (0x79df4, "r3"), (0x79f36, "r3"), (0x79f3a, "r3"), (0x79f52, "r3"),
                   (0x79fb8, "r3"), (0x7a07c, "r3"), (0x7a0cc, "r3"), (0x7a11e, "r3"))),
        ("frames_left", ((0x79eac, "r3"),)),
    ):
        edits.update({pc: f"{out} = {message}->{field};" for pc, out in reads})

    for field, writes in (
        ("draw_x", ((0x79de6, "r8"), (0x79faa, "r8"), (0x79ff4, "r8"), (0x7a092, "r5"), (0x7a0e6, "r5"))),
        ("draw_y", ((0x79fe2, "r9"), (0x7a13e, "r5"))),
        ("y", ((0x7a140, "r1"),)),
        ("frames_left", ((0x79eb0, "(uint16_t)r3"),)),
    ):
        edits.update({pc: f"{message}->{field} = {value};" for pc, value in writes})

    for pc, out, field in ((0x79da4, "r2", "frames_left"), (0x79ed8, "r3", "frames_left"),
                           (0x79e02, "r3", "has_color_codes"), (0x79ffe, "r3", "has_color_codes")):
        edits[pc] = f"{out} = (uint32_t)(int32_t)(int16_t){message}->{field};"
    for pc, out in ((0x7a012, "r0"), (0x7a0aa, "r5"), (0x7a0fe, "r5"), (0x7a15e, "r5")):
        edits[pc] = f"{out} = swd_game_offset({message}->text);"

    source = replace_instructions(source, edits)
    entry = "  if (rc_entry_offset(s, B) != 0x79d10u) switch (rc_entry_offset(s, B)) {"
    return source.replace(entry, "  // Drawing and cleanup can resume with a live list cursor.\n"
                          "  struct { SwdFloatingMessage* message; SwdFloatingMessage** link; } cursor = {0};\n"
                          "  if (rc_entry_offset(s, B) != 0x79d10u)\n"
                          "    memcpy(&cursor, sp + 0xbcu, sizeof(cursor));\n" + entry, 1)


def port_floating_messages(lifted, module, got):
    regions = retired_damage_regions(module, got, {
        FLOATING_MESSAGES_SLOT: ("fMsg", FLOATING_MESSAGES_BINDING, 0x28,
                                 (0x59e90, 0x5bc1c, 0x65fb4, 0x77c94, 0x79d0c, 0x7a194, 0x80460)),
    })
    if read_word(module.initial, 0x7a1ec, 4) != FLOATING_MESSAGES_SLOT - 0x7a1b8:
        raise ValueError("Unexpected floating message head displacement")

    header = lifted / "swd_decls.h"
    declaration = "void swd_f_00079c04(rc_state *s);"
    source = header.read_text(encoding="utf-8").replace(
        declaration, declaration + "\nvoid swd_f_00079c04_body(rc_state *s, const char *text);", 1,
    )
    write_changed(header, source.encode("utf-8"))

    release = "swd_release_floating_messages(); (void)ADDS(4u, 4u, 0);"
    nonempty = "swd_floating_messages != NULL"
    edits = {
        8: {**dict.fromkeys((0x599c4, 0x599f0, 0x599f8, 0x599fa, 0x59a00, *range(0x59a04, 0x59a21, 4)), ""),
            0x599fe: release},
        9: {**dict.fromkeys((0x5afb8, 0x5b0b2, 0x5b0b6, 0x5b0b8, 0x5b0be, *range(0x5b0c2, 0x5b0df, 4)), ""),
            0x5b0bc: release},
        10: {0x654b6: "", 0x654ba: "", 0x654be: f"r3 = {nonempty};"},
        14: {**dict.fromkeys((0x778a0, 0x778a2, 0x7a1b2, 0x7a1b4, 0x7a1b6, 0x7a1b8, 0x7a1c4, 0x7a1c6,
                             0x7a1c8, 0x7a1ca, 0x7a1ce, 0x7a1d0, 0x7a1d2), ""),
             0x778a4: f"r3 = {nonempty};", 0x7a1ba: "if (!swd_floating_messages) goto L_7a1e8;",
             0x7a1c2: "swd_release_floating_messages(); r0 = 0;"},
        15: {**dict.fromkeys((0x8038c, 0x80392, 0x803b4, 0x803b6, 0x803fe, 0x80400), ""),
             0x80396: f"r4 = {nonempty};", 0x803ba: f"r3 = {nonempty};", 0x80404: f"r4 = {nonempty};"},
    }
    frame_ports = {0x79c04: add_message_frame, 0x79d10: show_message_frame}

    def add_native_frame(match):
        port = frame_ports.get(int(match[2], 16))
        return port(match[0]) if port else match[0]

    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        if shard == 14:
            source = FUNCTION.sub(add_native_frame, source)
        write_changed(path, source.encode("utf-8"))
    return regions | {(0x7a1ec, 4)}
