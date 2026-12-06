"""Use native playing-animation nodes in both map rendering modes."""

from port_dialogue_messages import CURSOR
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


MAP_ANIMATIONS = "swd_map_playing_animations"
FULLSCREEN_ANIMATIONS = "swd_fullscreen_playing_animations"
PLAYING_ANIMATION_BINDINGS = {
    0xe0b38: ("sAniHead2", FULLSCREEN_ANIMATIONS, 0xa4,
              ((0xbfc44, SWD_GOT_BASE), (0xc2e34, SWD_GOT_BASE), (0xc9918, SWD_GOT_BASE), (0xcd7f0, 0xcd7c0))),
    0xe0b3c: ("sAniHead", MAP_ANIMATIONS, 0xa4,
              ((0xbfc48, SWD_GOT_BASE), (0xc2e18, SWD_GOT_BASE), (0xc9900, SWD_GOT_BASE), (0xcd7ec, 0xcd7a0))),
}


def port_animation_script(source):
    # TalkSystem already has a native frame for state that survives a script call.
    source = source.replace(CURSOR, "  struct {\n"
                            "    SwdDialogueMessage* message;\n"
                            "    SwdDialogueMessage** link;\n"
                            "    SwdPlayingAnimation* animation;\n"
                            "  } continuation = {0};\n", 1)
    source = source.replace("sizeof(dialogue)", "sizeof(continuation)").replace("&dialogue,", "&continuation,")
    source = source.replace("dialogue.message", "continuation.message").replace("dialogue.link", "continuation.link")
    animation = "continuation.animation"
    return replace_instructions(source, {
        **dict.fromkeys((0xbf87a, 0xbf880, 0xbf882, 0xbf884, 0xbf886, 0xbf8ae, 0xbf8b0, 0xbf8b4,
                         0xbf8e8, 0xbf8ee, 0xc2406, 0xc240a, 0xc240e, 0xc257a), ""),
        0xbf87c: f"{animation} = swd_allocate_zeroed_buffer(sizeof(*{animation}));\n"
                 "memcpy(sp + 0x12cu, &continuation, sizeof(continuation));",
        0xbf88a: f"r0 = swd_game_offset(&{animation}->animation);",
        0xbf898: f"{animation}->x = (uint16_t)r3;",
        0xbf89e: f"{animation}->y = (uint16_t)r3;",
        0xbf8a4: f"{animation}->animation.file_id = r2;",
        0xbf8a8: f"{animation}->animation.action_id = r2;",
        0xbf8b8: f"{animation}->next = {FULLSCREEN_ANIMATIONS};",
        0xbf8bc: f"{FULLSCREEN_ANIMATIONS} = {animation};",
        0xbf8ea: f"{animation} = {MAP_ANIMATIONS};",
        0xbf8f2: f"if (!{animation}) goto L_bf904;",
        0xbf8f4: f"r3 = {animation}->animation.loop_state;",
        0xc2412: f"{animation}->next = {MAP_ANIMATIONS};",
        0xc2416: f"{MAP_ANIMATIONS} = {animation};",
        0xc257e: f"{animation} = {FULLSCREEN_ANIMATIONS};",
    })


def port_animation_player(source):
    animation = "cursor.animation"
    source = replace_instructions(source, {
        **dict.fromkeys((0xc6bb4, 0xc6c2a, 0xc6c34, 0xc6c38, 0xc6c46), ""),
        0xc6bac: "cursor.link = head;",
        0xc6bae: "cursor.animation = *cursor.link;",
        0xc6bb2: "sp -= 0x8u + sizeof(cursor);",
        0xc6bb6: "if (!cursor.animation) goto L_c6c2e;",
        0xc6bd4: f"memcpy(sp + 0x8u, &cursor, sizeof(cursor));\nr0 = swd_game_offset(&{animation}->animation);",
        0xc6be0: f"r1 = {animation}->animation.frame_id;",
        0xc6be4: f"r0 = {animation}->animation.frame_file_id;",
        0xc6bec: f"r1 = {animation}->animation.ghost;",
        0xc6bf0: f"r5 = (uint32_t){animation}->animation.offset_x;",
        0xc6c00: f"r0 = {animation}->x;",
        0xc6c02: f"r1 = (uint32_t){animation}->animation.offset_y;",
        0xc6c06: f"r5 = {animation}->animation.draw_flags;",
        0xc6c08: f"r14 = {animation}->y;",
        0xc6c18: f"r0 = {animation}->animation.pending_wave;",
        0xc6c1e: f"r3 = {animation}->animation.finished;",
        0xc6c24: f"cursor.link = &{animation}->next;",
        0xc6c26: f"{animation} = *cursor.link;",
        0xc6c2c: f"if ({animation}) {{ RC_TICK(); goto L_c6bd4; }}",
        0xc6c2e: "sp += 0x8u + sizeof(cursor);",
        0xc6c3a: f"*cursor.link = {animation}->next;",
        0xc6c3e: f"swd_heap_release({animation}); r0 = 0;",
        0xc6c42: f"{animation} = *cursor.link;",
        0xc6c48: f"if ({animation}) {{ RC_TICK(); goto L_c6bd4; }}",
        0xc6c54: f"r5 = {animation}->animation.sequence_id;",
        0xc6c56: f"r2 = {animation}->animation.file_id;",
        0xc6c58: f"r3 = {animation}->animation.action_id;",
        0xc6c68: f"r5 = {animation}->x;",
        0xc6c6e: f"r2 = {animation}->y;",
        0xc6c7a: f"{animation}->animation.pending_wave = (uint16_t)r7;",
    })
    source = source.replace("void swd_f_000c6ba8(rc_state *s) {",
                            "void swd_f_000c6ba8(rc_state *s) {\n"
                            "  swd_play_map_animations(s, NULL);\n"
                            "}\n\n"
                            "void swd_play_map_animations(rc_state *s, SwdPlayingAnimation** head) {", 1)
    source = source.replace("L_c6ba8: RC_BLOCK(0xc6ba8u);\n",
                            "L_c6ba8: RC_BLOCK(0xc6ba8u);\n"
                            "  if (!head) { rc_bad_entry(s); return; }\n", 1)
    entry = "  if (rc_entry_offset(s, B) != 0xc6ba8u) switch (rc_entry_offset(s, B)) {"
    return source.replace(entry, "  struct { SwdPlayingAnimation* animation; SwdPlayingAnimation** link; } cursor = {0};\n"
                          "  if (rc_entry_offset(s, B) != 0xc6ba8u)\n"
                          "    memcpy(&cursor, sp + 0x8u, sizeof(cursor));\n" + entry, 1)


def port_playing_animations(lifted, module, got):
    regions = menu_array_regions(module, got, PLAYING_ANIMATION_BINDINGS)
    for shard, port in ((27, port_animation_script), (28, port_animation_player)):
        path = lifted / f"swd_funcs_{shard:03}.c"
        write_changed(path, port(path.read_text(encoding="utf-8")).encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xc976e, 0xc9770, 0xc9870, 0xc9872), ""),
        **{pc: f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT(swd_play_map_animations, B + 0xc6ba9u, "
               f"B + {pc + 5:#x}u, &{head});"
           for pc, head in ((0xc9772, MAP_ANIMATIONS), (0xc9874, FULLSCREEN_ANIMATIONS))},
    })
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_030.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xcd79a, 0xcd79c, 0xcd79e, 0xcd7a0, 0xcd7a4, 0xcd7a6, 0xcd7aa, 0xcd7ae,
                         0xcd7b2, 0xcd7b6, 0xcd7b8, 0xcd7ba, 0xcd7bc, 0xcd7be, 0xcd7c0, 0xcd7c4,
                         0xcd7c6, 0xcd7ca, 0xcd7cc, 0xcd7d0, 0xcd7d2, 0xcd7d6, 0xcd7da, 0xcd7de,
                         0xcd7e2, 0xcd7e4, 0xcd7e6), ""),
        0xcd798: "swd_clear_playing_animations();",
        0xcd7e8: "r0 = 0; EXIT(r14);",
    })
    for label in ("cd7a6", "cd7b2", "cd7ba", "cd7c6", "cd7da", "cd7de", "cd7e8"):
        source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
    write_changed(path, source.encode("utf-8"))

    header = lifted / "swd_decls.h"
    source = header.read_text(encoding="utf-8").replace("struct SwdDialogueMessage;\n",
                                                       "struct SwdDialogueMessage;\nstruct SwdPlayingAnimation;\n", 1)
    prototype = "void swd_f_000c6ba8(rc_state *s);"
    source = source.replace(prototype, prototype + "\n"
                            "void swd_play_map_animations(rc_state *s, struct SwdPlayingAnimation** head);", 1)
    write_changed(header, source.encode("utf-8"))
    return regions
