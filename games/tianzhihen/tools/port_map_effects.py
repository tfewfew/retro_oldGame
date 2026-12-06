"""Use native lists for moving and role-head animation effects."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


ROLE_EFFECT = "swd_battle_role_effect"
MAP_EFFECT_BINDINGS = {
    0xe02e4: ("sTObjRoleHead", "swd_role_effects", 0xb4,
              (*((pool, SWD_GOT_BASE) for pool in (0x7cde4, 0xbe1e8, 0xbfc28, 0xc089c, 0xc2e5c, 0xca5a8)),
               (0xc7178, 0xc7060), (0xcd754, 0xcd738))),
    0xe02e8: ("tObj", ROLE_EFFECT, 4, ((0x7cde8, SWD_GOT_BASE),)),
    0xe0b54: ("sTObjHead", "swd_linear_effects", 0xb4,
              ((0xc1514, SWD_GOT_BASE), (0xc7040, 0xc6ef0), (0xcd72c, 0xcd710))),
}
UNUSED_ROLE_EFFECT_PREDECESSOR_SLOT = 0xe02e0


def port_battle_role_effects(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0x7ca3a, 0x7ca3c, 0x7ca40, 0x7ca42, 0x7ca44, 0x7ca48, 0x7ca4a, 0x7ca4c,
                         0x7ca50, 0x7ca54, 0x7ca58, 0x7ca5a, 0x7ca5c, 0x7ca5e, 0x7ca60, 0x7ca62,
                         0x7ca64, 0x7ca66, 0x7ca68, 0x7ca6a, 0x7ca6c, 0x7ca72, 0x7ca76, 0x7ca7a,
                         0x7ca7e, 0x7ca80, 0x7ca82, 0x7ca90, 0x7ca96, 0x7ca98, 0x7ca9a, 0x7ca9c,
                         0x7ca9e, 0x7caa0, 0x7caac, 0x7cab4, 0x7cade, 0x7caec, 0x7caf0), ""),
        0x7ca4e: f"{ROLE_EFFECT} = swd_find_role_effect(LD16(r5 + 2u), LD16(r5 + 4u));\n"
                 f"if (!{ROLE_EFFECT}) goto L_7ca86;",
        0x7ca6e: f"{ROLE_EFFECT}->slide_velocity = {ROLE_EFFECT}->x > 320 ? 1 : -1;",
        0x7ca92: f"{ROLE_EFFECT} = swd_allocate_zeroed_buffer(sizeof(*{ROLE_EFFECT}));",
        0x7caa4: f"r0 = swd_game_offset(&{ROLE_EFFECT}->animation);",
        0x7cab0: f"{ROLE_EFFECT}->animation.file_id = r2;",
        0x7cabc: f"{ROLE_EFFECT}->animation.action_id = r1;",
        0x7cac2: f"{ROLE_EFFECT}->target_x = (int16_t)r1;",
        0x7cada: f"{ROLE_EFFECT}->x = (int16_t)r1;",
        0x7cae0: f"{ROLE_EFFECT}->y = (int16_t)r0;",
        0x7cae6: f"{ROLE_EFFECT}->slide_velocity = 0;",
        0x7caf4: f"{ROLE_EFFECT}->next = swd_role_effects;",
        0x7caf8: f"swd_role_effects = {ROLE_EFFECT};",
    })
    return discard_labels(source, "7ca50", "7ca5e", "7ca96")


def discard_labels(source, *labels):
    for label in labels:
        source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
    return source


def port_script_map_effects(source):
    role = "continuation.role_effect"
    linear = "continuation.linear_effect"
    save = "memcpy(sp + 0x12cu, &continuation, sizeof(continuation));"
    source = source.replace("    SwdPlayingAnimation* animation;\n  } continuation",
                            "    SwdPlayingAnimation* animation;\n"
                            "    SwdRoleEffect* role_effect;\n"
                            "    SwdLinearEffect* linear_effect;\n  } continuation", 1)
    source = replace_instructions(source, {
        **dict.fromkeys((0xbd840, 0xbd848, 0xbd84a, 0xbd84c, 0xbd84e, 0xbd89c, 0xbd8ae, 0xbd8b6,
                         0xbf630, 0xbf634, 0xbf63c, 0xbf63e, 0xbf640, 0xbf642, 0xbf646, 0xbf648,
                         0xbf64a, 0xbf64c, 0xbf64e, 0xbf650, 0xbf652, 0xbf654,
                         0xbff90, 0xbff94, 0xbff9c, 0xbff9e, 0xbffa0, 0xbffa2, 0xbffa6, 0xbffa8,
                         0xbffaa, 0xbffac, 0xbffae, 0xbffb0, 0xbffb2, 0xbffb4, 0xbffba, 0xbffbc,
                         0xbffbe, 0xbffc2, 0xbffc6, 0xbffc8, 0xbffcc, 0xbffd0, 0xbffd4, 0xbffd8,
                         0xbffda, 0xbffdc, 0xc0a58, 0xc0a5e, 0xc0a60, 0xc0a62, 0xc0a64,
                         0xc0b0c, 0xc0b42, 0xc0b48, 0xc1020, 0xc1024, 0xc102c, 0xc102e, 0xc1032,
                         0xc1034, 0xc1036, 0xc103a, 0xc103c, 0xc1040, 0xc1042, 0xc1044, 0xc1046,
                         0xc1048, 0xc104a, 0xc104c, 0xc2b3e, 0xc2b40), ""),
        0xbd844: f"{role} = swd_allocate_zeroed_buffer(sizeof(*{role}));\n" + save,
        0xbd852: f"r0 = swd_game_offset(&{role}->animation);",
        0xbd85c: f"{role}->animation.file_id = r3;",
        0xbd866: f"{role}->animation.action_id = r3;",
        0xbd86e: f"{role}->target_x = (int16_t)r3;",
        0xbd888: f"{role}->x = (int16_t)r1;",
        0xbd88c: f"{role}->y = (int16_t)r0;",
        0xbd892: f"{role}->slide_velocity = 0;",
        0xbd8a2: f"if (fn != fv) {{ {role}->x = (int16_t)r3; }}",
        0xbd8aa: f"if (fn != fv) {{ {role}->slide_velocity = INT16_MIN; }}",
        0xbd8ba: f"{role}->next = swd_role_effects;",
        0xbd8be: f"swd_role_effects = {role};",
        0xbf638: f"{role} = swd_find_role_effect(LD16(r7 + 2u), LD16(r7 + 4u));\n"
                 f"if (!{role}) goto L_bf660;",
        0xbf658: f"{role}->animation.file_id = r2;",
        0xbf65e: f"{role}->animation.action_id = r2;",
        0xbff98: f"{role} = swd_find_role_effect(LD16(r7 + 2u), LD16(r7 + 4u));\n"
                 f"if (!{role}) goto L_bffe0;",
        0xbffb6: f"if ({role}->slide_velocity < 0) {{ {role}->slide_velocity = 10000; }}\n"
                 f"else {{ {role}->slide_velocity = {role}->x > 320 ? 1 : -1; }}",
        0xc0a5a: f"{linear} = swd_allocate_zeroed_buffer(sizeof(*{linear}));\n" + save,
        0xc0a68: f"r0 = swd_game_offset(&{linear}->animation);",
        0xc0a74: f"{linear}->animation.file_id = r3;",
        0xc0a7a: f"{linear}->animation.sequence_id = r1;",
        0xc0a7c: f"{linear}->animation.action_id = r2;",
        0xc0a86: f"{linear}->x = (float)(int16_t)r4;",
        0xc0a94: f"{linear}->y = (float)(int16_t)r1;",
        0xc0aa2: f"{linear}->target_x = (int16_t)r2;",
        0xc0ab6: f"{linear}->target_y = (int16_t)r0;",
        0xc0aea: f"r6 = (uint32_t)(int32_t){linear}->x;",
        0xc0aee: f"r0 = (uint32_t)(int32_t){linear}->y;",
        0xc0af6: f"r1 = (uint32_t)(int32_t){linear}->target_x;",
        0xc0afc: f"r3 = (uint32_t)(int32_t){linear}->target_y;",
        0xc0b26: f"{linear}->dx = FS(14);",
        0xc0b2e: f"{linear}->dy = FS(15);",
        0xc0b3a: f"{linear}->x = FS(14);",
        0xc0b3e: f"{linear}->y = FS(15);",
        0xc0b4c: f"{linear}->next = swd_linear_effects;",
        0xc0b50: f"swd_linear_effects = {linear};",
        0xc1028: "{\n"
                 "  const uint16_t file_id = LD16(r7 + 2u);\n"
                 "  const uint16_t action_id = LD16(r7 + 4u);\n"
                 "  const SwdLinearEffect* effect = swd_linear_effects;\n"
                 "  while (effect && (effect->animation.file_id != file_id || effect->animation.action_id != action_id)) {\n"
                 "    RC_TICK();\n"
                 "    effect = effect->next;\n"
                 "  }\n"
                 "  if (!effect) goto L_c14e4;\n"
                 "}",
        0xc2b44: "r2 = swd_role_effects != NULL;",
    })
    return discard_labels(source, "bd848", "bf642", "bf648", "bffa2", "bffa8", "c0a5e", "c1036", "c1040")


def renderer_frame(source, pc, effect_type):
    entry = f"  if (rc_entry_offset(s, B) != {pc:#x}u) switch (rc_entry_offset(s, B)) {{"
    return source.replace(entry,
                          f"  struct {{ {effect_type}* effect; {effect_type}** link; }} cursor = {{0}};\n"
                          f"  if (rc_entry_offset(s, B) != {pc:#x}u)\n"
                          "    memcpy(&cursor, sp + 0x14u, sizeof(cursor));\n" + entry, 1)


def port_effect_renderers(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0xc6eea, 0xc6eec, 0xc6eee, 0xc6ef4, 0xc6f0a, 0xc6fac, 0xc6fb0, 0xc6fb2,
                         0xc700a, 0xc7024, 0xc7028, 0xc702a, 0xc7038,
                         0xc705a, 0xc705c, 0xc705e, 0xc7064, 0xc7114, 0xc713c, 0xc7140, 0xc714e), ""),
        0xc6ee8: "sp -= 0x14u + sizeof(cursor);",
        0xc6ef0: "cursor.link = &swd_linear_effects;\ncursor.effect = *cursor.link;",
        0xc6ef6: "if (!cursor.effect) goto L_c6fb6;",
        0xc6f0e: "memcpy(sp + 0x14u, &cursor, sizeof(cursor));\nSFS(15, cursor.effect->x);",
        0xc6f18: "r0 = swd_game_offset(&cursor.effect->animation);",
        0xc6f1a: "SFS(16, cursor.effect->y);",
        0xc6f4c: "r3 = cursor.effect->animation.frame_delay;",
        0xc6f52: "SFS(14, cursor.effect->x);",
        0xc6f56: "SFS(15, cursor.effect->dx);",
        0xc6f5e: "SFS(13, cursor.effect->y);",
        0xc6f62: "SFS(14, cursor.effect->dy);",
        0xc6f66: "r3 = (uint32_t)(int32_t)cursor.effect->target_x;",
        0xc6f6e: "cursor.effect->x = FS(15);",
        0xc6f7e: "cursor.effect->y = FS(14);",
        0xc6f90: "r3 = (uint32_t)(int32_t)cursor.effect->target_y;",
        0xc6fa6: "cursor.link = &cursor.effect->next;",
        0xc6fa8: "cursor.effect = *cursor.link;",
        0xc6fb4: "if (cursor.effect) { RC_TICK(); goto L_c6f0e; }",
        0xc6fb6: "sp += 0x14u + sizeof(cursor);",
        0xc6fc8: "r6 = cursor.effect->animation.action_id;",
        0xc6fca: "r2 = cursor.effect->animation.file_id;",
        0xc6fce: "r6 = cursor.effect->animation.sequence_id;",
        0xc6fdc: "r1 = cursor.effect->animation.frame_id;",
        0xc6fe0: "r0 = cursor.effect->animation.frame_file_id;",
        0xc6fea: "r2 = cursor.effect->animation.ghost;",
        0xc700e: "r0 = (uint32_t)cursor.effect->animation.offset_x;\n"
                 "r1 = (uint32_t)cursor.effect->animation.offset_y;\n"
                 "r6 = cursor.effect->animation.draw_flags;",
        0xc702c: "*cursor.link = cursor.effect->next;",
        0xc7030: "swd_heap_release(cursor.effect); r0 = 0;",
        0xc7034: "cursor.effect = *cursor.link;",
        0xc703a: "if (cursor.effect) { RC_TICK(); goto L_c6f0e; }",
        0xc7058: "sp -= 0x14u + sizeof(cursor);",
        0xc7060: "cursor.link = &swd_role_effects;\ncursor.effect = *cursor.link;",
        0xc7068: "if (!cursor.effect) goto L_c711a;",
        0xc708e: "memcpy(sp + 0x14u, &cursor, sizeof(cursor));\nr0 = swd_game_offset(&cursor.effect->animation);",
        0xc7098: "r1 = cursor.effect->animation.frame_id;",
        0xc709c: "r0 = cursor.effect->animation.frame_file_id;",
        0xc70a4: "r1 = cursor.effect->animation.ghost;",
        0xc70aa: "r14 = (uint32_t)(int32_t)cursor.effect->x;",
        0xc70b0: "r1 = (uint32_t)(int32_t)cursor.effect->y;",
        0xc70bc: "r5 = cursor.effect->animation.draw_flags;",
        0xc70c0: "r0 = (uint32_t)cursor.effect->animation.offset_x;",
        0xc70c4: "r7 = (uint32_t)cursor.effect->animation.offset_y;",
        0xc70d8: "r3 = (uint16_t)cursor.effect->slide_velocity;",
        0xc70e2: "r3 = (uint16_t)cursor.effect->x;",
        0xc70e6: "r1 = (uint16_t)cursor.effect->target_x;",
        0xc7102: "if (!fc || fz) { cursor.effect->x = (int16_t)r1; }",
        0xc7108: "cursor.effect->x = (int16_t)r3;",
        0xc710c: "cursor.link = &cursor.effect->next;",
        0xc7110: "cursor.effect = *cursor.link;",
        0xc7118: "if (cursor.effect) { RC_TICK(); goto L_c708e; }",
        0xc711a: "sp += 0x14u + sizeof(cursor);",
        0xc7120: "r2 = (uint16_t)cursor.effect->x;",
        0xc7128: "cursor.effect->slide_velocity = (int16_t)r1;",
        0xc7130: "cursor.effect->x = (int16_t)r3;",
        0xc7142: "*cursor.link = cursor.effect->next;",
        0xc7146: "swd_release_role_effect(cursor.effect); r0 = 0;",
        0xc714a: "cursor.effect = *cursor.link;",
        0xc7152: "if (cursor.effect) { RC_TICK(); goto L_c708e; }",
        0xc715e: "r7 = cursor.effect->animation.sequence_id;",
        0xc7162: "r2 = cursor.effect->animation.file_id;",
        0xc7166: "r3 = cursor.effect->animation.action_id;",
    })
    return renderer_frame(renderer_frame(source, 0xc6ee0, "SwdLinearEffect"), 0xc7054, "SwdRoleEffect")


def port_effect_cleanup(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0xcd70a, 0xcd70c, 0xcd70e, 0xcd710, 0xcd714, 0xcd716, 0xcd71a,
                         0xcd71e, 0xcd722, 0xcd726, 0xcd728, 0xcd72a, 0xcd732, 0xcd734,
                         0xcd736, 0xcd738, 0xcd73c, 0xcd73e, 0xcd742, 0xcd746, 0xcd74a,
                         0xcd74e, 0xcd750, 0xcd752), ""),
        0xcd708: "swd_clear_linear_effects(); r0 = 0; EXIT(r14);",
        0xcd730: "swd_clear_role_effects(); r0 = 0; EXIT(r14);",
    })
    return discard_labels(source, "cd716", "cd722", "cd72a", "cd73e", "cd74a", "cd752")


def port_map_effects(lifted, module, got):
    regions = menu_array_regions(module, got, MAP_EFFECT_BINDINGS)
    for shard, port in ((14, port_battle_role_effects), (27, port_script_map_effects), (28, port_effect_renderers),
                        (30, port_effect_cleanup)):
        path = lifted / f"swd_funcs_{shard:03}.c"
        write_changed(path, port(path.read_text(encoding="utf-8")).encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        0xca368: "", 0xca36a: "", 0xca36c: "r3 = swd_role_effects != NULL;",
    })
    write_changed(path, source.encode("utf-8"))

    for filename, declaration in (("swd_scalar_globals.h", "extern uint8_t* swd_ltObj;\n"),
                                  ("swd_scalar_globals.c", "uint8_t* swd_ltObj = 0;\n")):
        path = lifted / filename
        source = path.read_text(encoding="utf-8").replace(declaration, "", 1)
        write_changed(path, source.encode("utf-8"))
    return regions
