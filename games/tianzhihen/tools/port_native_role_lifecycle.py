"""Keep temporary map roles and their initialization in native records."""

import re

from source_inputs import write_changed


ROUTE_MARK = {
    **dict.fromkeys((0xb0ab8, 0xb0abc, 0xb0ac2, 0xb0ac4, 0xb0ac6, 0xb0ac8, 0xb0aca, 0xb0acc,
                     0xb0ad0, 0xb0ad4, 0xb0ada, 0xb0af6, 0xb0b00, 0xb0b0e, 0xb0b6c,
                     0xb0b88, 0xb0b9a, 0xb0ba0, 0xb0ba2, 0xb0baa, 0xb0bb0, 0xb0bb4, 0xb0bb6,
                     0xb0bc6, 0xb0be0, 0xb0bf0, 0xb0bf8, 0xb0c44, 0xb0c62, 0xb0c9a, 0xb0caa,
                     0xb0cac, 0xb0cae, 0xb0cba, 0xb0cbc), ""),
    0xb0aba: "sp -= 0x2cu + sizeof(scratch);",
    0xb0abe: "scratch = (SwdMapRole*)swd_allocate_zeroed_buffer(sizeof(*scratch));\n"
             "swd_reset_animation_high_part(&scratch->animation);\n"
             "memcpy(sp + 0x2cu, &scratch, sizeof(scratch));",
    0xb0ae6: "r0 = swd_read_map_role_definition((uint16_t)r1, scratch);",
    0xb0aea: "r7 = scratch->animation.action_id;",
    0xb0afe: "scratch->animation.file_id = r1;",
    0xb0b08: "scratch->animation.action_id = r0;",
    0xb0b1c: "r3 = scratch->flags;",
    0xb0b1e: "r0 = scratch->actor_id;",
    0xb0b20: "r9 = r4;",
    0xb0b28: "r3 = swd_map_objects.roles[r9].animation.sequence_id;",
    0xb0b30: "scratch->animation.sequence_id = r3;",
    0xb0b32: "r4 = swd_map_objects.roles[r9].position.x;",
    0xb0b3a: "scratch->position.x = r4;",
    0xb0b3c: "r4 = swd_map_objects.roles[r9].position.y;",
    0xb0b40: "scratch->flags = r11;",
    0xb0b48: "scratch->position.y = r4;",
    0xb0b6e: "r14 = B + 0xb0b73u;\n"
             "CALL_WITH_OUTPUT(swd_initialize_map_role, B + 0xcd4b9u, B + 0xb0b73u, scratch);",
    0xb0b7c: "r4 = scratch->actor_id;",
    0xb0b7e: "r3 = swd_map_objects.roles[1].actor_id;",
    0xb0b8e: "r1 = swd_map_objects.roles[r3].actor_id;",
    0xb0ba4: "r8 = r0;",
    0xb0bac: "swd_install_map_role(&swd_map_objects.roles[r8], scratch);",
    0xb0bba: "SwdMapRole* inserted = &swd_map_objects.roles[r8];\n"
             "swd_insert_map_role_draw_node(inserted, inserted->flags & 3u);",
    0xb0bce: "scratch->animation.action_id = r7;",
    0xb0bd0: "scratch->animation.file_id = r1;",
    0xb0bd6: "scratch->animation.sequence_id = r7;",
    0xb0be6: "r0 = scratch->actor_id;",
    0xb0bf4: "r9 = r10;",
    0xb0bfa: "r4 = scratch->flags;",
    0xb0c00: "r4 = swd_map_objects.roles[r9].position.x;",
    0xb0c08: "scratch->position.x = r11;",
    0xb0c0c: "r9 = swd_map_objects.roles[r9].position.y;",
    0xb0c10: "scratch->flags = r10;",
    0xb0c18: "scratch->position.y = r9;",
    0xb0c48: "r4 = 1u;",
    0xb0c50: "++r4;",
    0xb0c56: "r2 = swd_map_objects.roles[r4].actor_id;",
    0xb0c5a: "r3 = scratch->actor_id;",
    0xb0c60: "r3 = swd_map_objects.roles[r4].flags;",
    0xb0c68: "swd_map_objects.roles[r4].flags = r3;",
    0xb0c6a: "r14 = B + 0xb0c6fu;\n"
             "CALL_WITH_OUTPUT(swd_clear_map_role_attributes, B + 0xca5ddu, B + 0xb0c6fu, "
             "&swd_map_objects.roles[r4]);",
    0xb0c6e: "r1 = swd_map_objects.roles[r4].flags;",
    0xb0c70: "r0 = swd_map_objects.roles[r4].actor_id;",
    0xb0c7a: "swd_map_objects.roles[r4].flags = r1;",
    0xb0c80: "swd_refresh_map_role_draw_node(r0, r1, 0, 1);",
    0xb0c84: "r1 = swd_map_objects.roles[r4].flags;",
    0xb0c88: "r4 = ADDS(r4, 1u, 0);",
    0xb0c8e: "swd_remove_map_role_draw_node(&swd_map_objects.roles[r0], r1);",
    0xb0c9c: "swd_clear_map_role(scratch); swd_heap_release(scratch);",
    0xb0ca2: "sp += 0x2cu + sizeof(scratch);",
    0xb0cb6: "swd_install_map_role(&swd_map_objects.roles[r0], scratch);",
    0xb0cc0: "SwdMapRole* replacement = &swd_map_objects.roles[r0];\n"
             "swd_insert_map_role_draw_node(replacement, replacement->flags & 3u);",
}


SCRIPT_ACTOR = {
    **dict.fromkeys((0xc2630, 0xc2636, 0xc2638, 0xc263a, 0xc263c, 0xc2642, 0xc264a, 0xc265c,
                     0xc2668, 0xc266e, 0xc267e, 0xc2688, 0xc269c, 0xc269e, 0xc26a0, 0xc26a4,
                     0xc26aa, 0xc26b0, 0xc26b2, 0xc26b4, 0xc2744, 0xc2d74, 0xc2d76, 0xc2d80,
                     0xc2d82, 0xc2d86, 0xc2d88, 0xc2d90, 0xc2d92, 0xc2d94,
                     0xc30a8, 0xc30aa, 0xc30ac, 0xc30ae, 0xc30b2), ""),
    0xc2632: "continuation.scratch_role = (SwdMapRole*)swd_allocate_zeroed_buffer(sizeof(SwdMapRole));\n"
             "memcpy(sp + 0x12cu, &continuation, sizeof(continuation));",
    0xc2646: "r0 = swd_read_map_role_definition((uint16_t)r1, continuation.scratch_role);",
    0xc264c: "r14 = B + 0xc2651u;\n"
             "CALL_WITH_OUTPUT(swd_initialize_map_role, B + 0xcd4b9u, B + 0xc2651u, continuation.scratch_role);",
    0xc2672: "r0 = continuation.scratch_role->actor_id;",
    0xc2674: "r3 = swd_map_objects.roles[1].actor_id;",
    0xc2684: "r5 = swd_map_objects.roles[r3].actor_id;",
    0xc26ac: "swd_install_map_role(&swd_map_objects.roles[r4], continuation.scratch_role);",
    0xc26b8: "SwdMapRole* inserted = &swd_map_objects.roles[r4];\n"
             "swd_insert_map_role_draw_node(inserted, inserted->flags & 3u);",
    0xc26ca: "r5 = r3;",
    0xc26ce: "r3 = swd_map_objects.roles[r5].flags;",
    0xc2746: "swd_clear_map_role(continuation.scratch_role); swd_heap_release(continuation.scratch_role);\n"
             "continuation.scratch_role = NULL;\n"
             "memcpy(sp + 0x12cu, &continuation, sizeof(continuation));",
    0xc2d72: "r1 = continuation.scratch_role->flags;",
    0xc2d7c: "SwdMapRole* attached = swd_refresh_map_role_draw_node(r0, r1, 0, 1);",
    0xc2d84: "if (!attached) goto L_c30a6;\n"
             "r5 = (uint32_t)(attached - swd_map_objects.roles);",
    0xc2d8c: "swd_install_map_role(&swd_map_objects.roles[r5], continuation.scratch_role);",
    0xc2d98: "SwdMapRole* replacement = &swd_map_objects.roles[r5];\n"
             "swd_insert_map_role_draw_node(replacement, replacement->flags & 3u);",
}


INITIALIZE_ROLE = {
    **dict.fromkeys((0xcd4ba, 0xcd4ec, 0xcd546, 0xce672), ""),
    0xcd4bc: "sp -= 8u + sizeof(role);\nmemcpy(sp + 8u, &role, sizeof(role));",
    0xcd4cc: "r2 = role->position.x;",
    0xcd4d2: "r0 = role->position.y;",
    0xcd4d4: "r1 = role->flags;",
    0xcd4e4: "role->flags = r2;",
    0xcd4f0: "role->collision_cell = collision_cell;",
    0xcd502: "if (fn) { role->flags = r2; }",
    0xcd512: "if (!fz) { role->flags = r2; }",
    0xcd522: "sp += 8u + sizeof(role);",
    0xcd532: "r2 = role->actor_id;",
    0xcd548: "sp += 8u + sizeof(role);",
    0xcd54e: "RC_SYNC_OUT();\n"
             "rc_jump_offset(s, B + 0xca6a9u);\n"
             "swd_set_map_role_attributes(s, role);\n"
             "return;",
    0xce676: "r14 = B + 0xce67bu;\n"
             "CALL_WITH_OUTPUT(swd_initialize_map_role, B + 0xcd4b9u, B + 0xce67bu, &swd_map_objects.roles[r5 - 1u]);",
}


ROUTE_CONTINUATIONS = (0xb0ad0, 0xb0ad8, 0xb0aea, 0xb0bb0, 0xb0bbe, 0xb0c84, 0xb0c92, 0xb0cba, 0xb0cc4)
SCRIPT_CONTINUATIONS = (0xc2640, 0xc264a, 0xc26b0, 0xc26bc, 0xc274a, 0xc2d80, 0xc2d90, 0xc2d9c)

ROLE_QUERIES = {
    **dict.fromkeys((0x5323a, 0x5323e, 0x53240, 0x5327a,
                     0x53298, 0x5329a, 0x532a2, 0x532a4,
                     0x53572, 0x53574, 0x53576, 0x53578, 0x5357a,
                     0x5359c, 0x535a8, 0x535ae), ""),
    0x53242: "const SwdMapRole* candidate = &swd_map_objects.roles[r2];\n"
             "r4 = candidate->dialogue_script;",
    0x53248: "r4 = candidate->flags;",
    0x53250: "r4 = candidate->position.x;",
    0x53254: "r6 = candidate->position.y;",
    0x5325e: "r7 = candidate->animation.collision_width;",
    0x5326e: "r4 = candidate->animation.collision_height;",
    0x532b0: "const SwdMapRole* role = &swd_map_objects.roles[r0];",
    0x532b6: "r4 = role->position.x;",
    0x532b8: "r6 = role->position.y;",
    0x532ba: "r9 = role->animation.collision_width;",
    0x532c0: "r0 = role->animation.collision_height;",
    0x5357e: "r3 = swd_map_objects.roles[r0].flags;",
    0x535b6: "r10 = r0;",
    0x535ba: "r6 = swd_map_objects.roles[r10].position.x;",
    0x535be: "r1 = swd_map_objects.roles[r10].position.y;",
    0x535c2: "r5 = swd_map_objects.roles[r10].animation.collision_width;",
    0x535c8: "r7 = swd_map_objects.roles[r10].animation.collision_height;",
    **{pc: f"{target} = swd_game_offset(swd_map_objects.roles[r10].collision_cell);"
       for pc, target in (
           (0x535f0, "r2"), (0x53656, "r3"), (0x536c8, "r3"), (0x53714, "r3"), (0x53762, "r2"),
           (0x537b2, "r2"), (0x53810, "r1"), (0x5387a, "r3"), (0x538de, "r2"), (0x5392c, "r1"),
           (0x539c2, "r2"),
       )},
}

ROLE_MARKER_STATE = {
    **dict.fromkeys((0xb0e28, 0xb0e34, 0xb0e42, 0xb0e54), ""),
    0xb0e6a: "r6 = swd_map_objects.roles[r3].position.x;",
    0xb0e6c: "r0 = swd_map_objects.roles[r3].position.y;",
    0xb0e84: "r10 = swd_map_objects.roles[r3].flags;",
    0xb0e8c: "r9 = swd_map_objects.roles[r3].animation.file_id;",
}

MAIN_ROLE_CAMERA = {
    **dict.fromkeys((0xcf2d2, 0xcf2d4, 0xcf2de, 0xcf2e0), ""),
    0xcf2e4: "const SwdMapRole* role = &swd_map_objects.roles[r0];",
    0xcf2e8: "r6 = role->animation.collision_width;",
    0xcf2ea: "r5 = role->animation.collision_height;",
    0xcf2ec: "r0 = role->position.x;",
    0xcf2ee: "r1 = role->position.y;",
}


ROLE_INDEX_READERS = {
    21: {
        **dict.fromkeys((0xa0bd4, 0xa0bf2, 0xa0bf8), ""),
        0xa0bfc: "r3 = swd_map_objects.roles[r3].animation.file_id;",
    },
    28: {
        **dict.fromkeys((0xc6272, 0xc62e2, 0xc62e6, 0xc62e8, 0xc62ec, 0xc6608, 0xc671a), ""),
        0xc62f0: "s->ext[14] = swd_map_objects.roles[r12].position.x;",
        0xc630e: "s->ext[14] = swd_map_objects.roles[r12].position.y;",
        0xc661e: "r3 = swd_map_objects.roles[r7].animation.file_id;",
        0xc6626: "r3 = swd_map_objects.roles[r7].position.x;",
        0xc663a: "r3 = swd_map_objects.roles[r7].position.y;",
        0xc6684: "r0 = swd_map_objects.roles[r7].actor_id;",
        0xc6692: "r0 = swd_map_objects.roles[r7].actor_id;",
        0xc66b6: "r14 = swd_map_objects.roles[r7].actor_id;",
        0xc66be: "r5 = swd_map_objects.roles[r7].animation.file_id;",
        0xc66c4: "r5 = swd_map_objects.roles[r7].animation.action_id;",
        0xc66ca: "r5 = swd_map_objects.roles[r7].animation.sequence_id;",
        0xc66ec: "r3 = swd_map_objects.roles[r7].actor_id;",
        0xc66f6: "r14 = swd_map_objects.roles[r7].dialogue_script;",
        0xc6700: "r14 = swd_map_objects.roles[r7].movement_script;",
        0xc6708: "r5 = swd_map_objects.roles[r7].flags;",
    },
    31: {
        **dict.fromkeys((0xd17d8, 0xd17ea, 0xd1916, 0xd191c), ""),
        0xd17e6: "swd_map_objects.roles[r6 - 1u].dialogue_phase = (uint16_t)r10;",
        0xd1918: "r1 = r2 - 1u; r3 = 0;",
        0xd1920: "r2 = swd_map_objects.roles[r3 + 1u].flags;",
        0xd1924: "r3 += 1u;",
        0xd192a: "swd_map_objects.roles[r3].flags = r2;",
    },
}


ROLE_MOVEMENT_INDICES = {
    19: {
        # iLargePath keeps the actor index in r9 across its continuations.
        **dict.fromkeys((0x97944, 0x9794c, 0x9794e, 0x97952, 0x9795e), ""),
        0x97988: "r1 = swd_map_objects.roles[r9].position.x;",
        0x9798e: "r2 = swd_map_objects.roles[r9].position.y;",
        0x9799a: "r3 = swd_map_objects.roles[r9].animation.collision_width;",
        0x979a6: "r3 = swd_map_objects.roles[r9].animation.collision_height;",
        0x979c8: "swd_map_objects.roles[r9].position.x = r12;",
        0x979cc: "swd_map_objects.roles[r9].position.y = r11;",
        # piMove and piJump still have the incoming actor index at selection.
        **dict.fromkeys((0x97a48, 0x97a4a, 0x97a4c, 0x97a4e), ""),
        0x97a50: "const SwdMapRole* role = &swd_map_objects.roles[r0];",
        0x97a54: "r1 = role->dialogue_phase;",
        0x97a74: "r1 = role->animation.collision_width;",
        0x97a76: "r2 = role->animation.collision_height;",
        0x97a78: "const uint32_t* ring_origin = role->collision_cell;",
        **dict.fromkeys((0x97b12, 0x97b14, 0x97b1c, 0x97b1e), ""),
        0x97b24: "SwdMapRole* role = &swd_map_objects.roles[r0];",
        0x97b32: "r2 = role->movement_script;",
        0x97b44: "role->movement_cursor = r1;",
        # piRndMove retains its actor index in r4 until the ring scan returns.
        **dict.fromkeys((0x97bea, 0x97bec, 0x97bf2, 0x97bf4, 0x97bfa), ""),
        0x97bfe: "r3 = swd_map_objects.roles[r4].dialogue_phase;",
        0x97c16: "swd_map_objects.roles[r4].animation.action_id = r3;",
        0x97c1e: "r1 = swd_map_objects.roles[r4].animation.collision_width;",
        0x97c2c: "r2 = swd_map_objects.roles[r4].animation.collision_height;",
        0x97c2e: "const uint32_t* ring_origin = swd_map_objects.roles[r4].collision_cell;",
        0x97c6c: "swd_map_objects.roles[r4].animation.action_id = r2;",
    },
    20: {
        # Company movement keeps the actor index in r5 while r4 selects the path step.
        **dict.fromkeys((0x98838, 0x9883e, 0x98844, 0x9884a, 0x98a54, 0x98b0e,
                         0x98b3c, 0x98b40, 0x98b46), ""),
        0x98846: "r5 = r0;",
        0x9884c: "r2 = swd_map_objects.roles[r5].position.y;",
        0x9884e: "r3 = swd_map_objects.roles[r5].position.x;",
        0x9897c: "r1 = swd_map_objects.roles[r5].animation.collision_width;",
        0x9897e: "r2 = swd_map_objects.roles[r5].animation.collision_height;",
        0x9898a: "const uint32_t* ring_origin = swd_map_objects.roles[r5].collision_cell;",
        0x989b8: "if (!fz) { swd_map_objects.roles[r5].animation.action_id = r3; }",
        0x989d8: "swd_map_objects.roles[r5].animation.action_id = r0;",
        0x98a18: "r1 = swd_map_objects.roles[r5].position.x;",
        0x98a22: "r2 = swd_map_objects.roles[r5].position.y;",
        0x98a26: "r6 = swd_map_objects.roles[r5].animation.collision_width;",
        0x98a2a: "r6 = swd_map_objects.roles[r5].animation.collision_height;",
        0x98a74: "r14 = B + 0x98a79u;\n"
                 "RC_DIRECT_CALL(B + 0xca5ddu, B + 0x98a79u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r5]));",
        0x98a80: "r3 = swd_map_objects.roles[r5].position.x;",
        0x98a88: "r14 = swd_map_objects.roles[r5].position.y;",
        0x98ac6: "swd_map_objects.roles[r5].position.x = r3;",
        0x98acc: "swd_map_objects.roles[r5].position.y = r1;",
        0x98b22: "swd_map_objects.roles[r5].collision_cell = swd_map_objects.map.collision + (int32_t)(r3 - r2) / 4;",
        0x98b24: "r14 = B + 0x98b29u;\n"
                 "RC_DIRECT_CALL(B + 0xca6a9u, B + 0x98b29u, swd_set_map_role_attributes(s, &swd_map_objects.roles[r5]));",
        0x98b28: "r1 = swd_map_objects.roles[r5].flags;",
        0x98b2c: "r0 = swd_map_objects.roles[r5].actor_id;",
        0x98b3e: "swd_map_objects.roles[r5].animation.action_id = r3;",
        0x98b4a: "r3 = swd_map_objects.roles[r3].animation.sequence_id;",
        0x98b4c: "swd_map_objects.roles[r5].animation.sequence_id = r3;",
        0x98bc6: "swd_map_objects.roles[r5].animation.sequence_id = r1;",
        # The map update loop already counts actors in r5.
        **dict.fromkeys((0x98c12, 0x98c1a, 0x98c1c, 0x98c20, 0x98c4a, 0x98c58, 0x98c62,
                         0x98c76, 0x98c88, 0x98c9a), ""),
        0x98c22: "r3 = swd_map_objects.roles[r5].flags;",
        0x98c30: "r1 = swd_map_objects.roles[r5].dialogue_phase;",
        0x98c36: "r1 = swd_map_objects.roles[r5].movement_script;",
        0x98c4e: "r14 = B + 0x98c53u;\n"
                 "RC_DIRECT_CALL(B + 0x51629u, B + 0x98c53u, swd_advance_animation(s, &swd_map_objects.roles[r5].animation));",
        0x98c54: "r3 = swd_map_objects.roles[r5].animation.file_id;",
        0x98c5a: "r14 = B + 0x98c5fu;\n"
                 "RC_DIRECT_CALL(B + 0xca6a9u, B + 0x98c5fu, swd_set_map_role_attributes(s, &swd_map_objects.roles[r5]));",
        0x98c6e: "r3 = swd_map_objects.roles[r5].animation.file_id;",
        0x98caa: "r7 = swd_map_objects.roles[r5].animation.action_id;",
        0x98cac: "r2 = swd_map_objects.roles[r5].actor_id;",
        0x98cae: "r3 = swd_map_objects.roles[r5].animation.file_id;",
        0x98cb2: "r7 = swd_map_objects.roles[r5].animation.sequence_id;",
        # Save continues to write the three animation values with their original widths.
        **dict.fromkeys((0x9b348, 0x9b3f0, 0x9b54a, 0x9b55a, 0x9b56a), ""),
        0x9b54e: "r1 = swd_map_objects.roles[r3].animation.file_id;",
        0x9b55e: "r1 = swd_map_objects.roles[r3].animation.action_id;",
        0x9b56e: "r1 = swd_map_objects.roles[r3].animation.sequence_id;",
    },
    27: {
        # iUnlockUnit uses the incoming actor's position to start the queued path.
        **dict.fromkeys((0xbc338, 0xbc33a, 0xbc340, 0xbc342, 0xbc344, 0xbc39e), ""),
        0xbc348: "r3 = swd_map_objects.roles[r4].flags;",
        0xbc3a4: "const SwdMapRole* role = &swd_map_objects.roles[r4];",
        0xbc3c0: "r1 = role->position.x;",
        0xbc3c6: "r2 = role->position.y;",
        0xbc3d2: "r5 = role->animation.collision_width;",
        0xbc3d6: "r4 = role->animation.collision_height;",
    },
    30: {
        **dict.fromkeys((0xcd870, 0xcd874, 0xcd87a, 0xcd87c, 0xcd87e, 0xcd8d2, 0xcd95e,
                         0xcd964, 0xcd966, 0xcd96a, 0xcd96c, 0xcd970, 0xcd97c, 0xcd988, 0xcd98e), ""),
        0xcd882: "r3 = swd_map_objects.roles[r9].flags;",
        0xcd8c2: "r3 = swd_map_objects.roles[r9].position.x;",
        0xcd8ca: "r3 = swd_map_objects.roles[r9].position.y;",
        0xcd8d4: "r14 = B + 0xcd8d9u;\n"
                 "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xcd8d9u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r9]));",
        0xcd8e6: "r3 = swd_map_objects.roles[r9].position.x;",
        0xcd912: "swd_map_objects.roles[r9].position.x = r3;",
        0xcd916: "r3 = swd_map_objects.roles[r9].position.y;",
        0xcd936: "swd_map_objects.roles[r9].position.y = r3;",
        0xcd93a: "r3 = swd_map_objects.roles[r9].flags;",
        0xcd94c: "swd_map_objects.roles[r9].flags = r3;",
        0xcd956: "swd_map_objects.roles[r9].animation.frame_delay_override = (uint16_t)r2;",
        0xcd972: "r3 = swd_map_objects.roles[r9].flags;",
        0xcd97e: "swd_map_objects.roles[r9].animation.saved_action_id = r3;",
        0xcd980: "swd_map_objects.roles[r9].animation.saved_sequence_id = r3;",
        0xcd982: "r14 = B + 0xcd987u;\n"
                 "RC_DIRECT_CALL(B + 0x51629u, B + 0xcd987u, swd_advance_animation(s, &swd_map_objects.roles[r9].animation));",
        0xcd994: "r2 = swd_map_objects.roles[r9].flags;",
        0xcd996: "swd_map_objects.roles[r9].animation.saved_action_id = r3;",
        0xcd99c: "swd_map_objects.roles[r9].animation.saved_sequence_id = r3;",
        0xcd99e: "swd_map_objects.roles[r9].flags = r2;",
        0xcd9a0: "swd_map_objects.roles[r9].animation.frame_delay = (uint16_t)r0;",
        0xcd9aa: "r3 = swd_map_objects.roles[r9].animation.saved_action_id;",
        0xcd9b0: "if (!fz) { swd_map_objects.roles[r9].animation.action_id = r3; }",
        0xcd9b2: "r3 = swd_map_objects.roles[r9].animation.saved_sequence_id;",
        0xcd9b8: "if (!fz) { swd_map_objects.roles[r9].animation.sequence_id = r3; }",
        0xcd9ca: "r7 = swd_map_objects.roles[r9].animation.action_id;",
        0xcd9d4: "r4 = swd_map_objects.roles[r9].animation.sequence_id;",
    },
}


ROLE_PATH_REFERENCES = {
    **dict.fromkeys((0x97c9a, 0x97c9c, 0x97ca8, 0x97cb0, 0x97cb4, 0x97cc8,
                     0x97d42, 0x97d44, 0x97d4a, 0x97e44, 0x97e46, 0x97e4c,
                     0x97eb6, 0x97eb8, 0x97eba, 0x97efe, 0x97f60, 0x97f6c, 0x97f9c,
                     0x97fd2, 0x97fd4, 0x97fd8, 0x97ffa, 0x97ffc, 0x97ffe, 0x98004,
                     0x98078, 0x98082, 0x980bc, 0x9816e, 0x9819e, 0x981dc, 0x9820e,
                     0x98236, 0x982ec, 0x98348, 0x9842e, 0x984dc, 0x9862e, 0x98630, 0x98632), ""),
    0x97ebe: "r2 = role->position.x;",
    0x97ec4: "r3 = role->position.y;",
    0x97f62: "r14 = B + 0x97f67u;\nRC_DIRECT_CALL(B + 0xca5ddu, B + 0x97f67u, swd_clear_map_role_attributes(s, role));",
    0x97f9e: "r14 = B + 0x97fa3u;\nRC_DIRECT_CALL(B + 0xca6a9u, B + 0x97fa3u, swd_set_map_role_attributes(s, role));",
    # The flag-clear command looks up a different actor in the script operands.
    0x9800c: "r14 = B + 0x98011u;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0x98011u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r3]));",
    0x98088: "r7 = r1;",
    0x984e2: "r14 = B + 0x984e7u;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0x984e7u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r7]));",
}


ROLE_COMPANY_INDICES = {
    **dict.fromkeys((0xcde48, 0xcde4e, 0xcde54, 0xcde8e, 0xce54c, 0xce5c0,
                     0xceccc, 0xcecce, 0xcecd2, 0xcecea, 0xced78, 0xcede6, 0xcee1e, 0xcee20), ""),
    0xcde56: "r6 = r0;",
    0xcde90: "r14 = B + 0xcde95u;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xcde95u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r6]));",
    # The map loader saves this actor's index at sp + 8 across loading callbacks.
    0xce538: "r12 = r2;",
    0xce5b4: "r14 = B + 0xce5b9u;\n"
             "SwdMapRole* loaded_role = &swd_map_objects.roles[r12];\n"
             "r0 = swd_load_map_role_sound(&loaded_role->sound, loaded_role->actor_id);",
    0xce5c6: "r14 = B + 0xce5cbu; RC_TICK(); swd_insert_map_role_draw_node(&swd_map_objects.roles[r12], r1);",
    # Removing a companion uses both a live actor index and the companion slot.
    0xcecd6: "r10 = r3;",
    0xcecec: "r14 = B + 0xcecf1u;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xcecf1u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r10]));",
    0xced84: "r11 = r3;",
    0xcede8: "r14 = B + 0xcededu;\n"
             "RC_DIRECT_CALL(B + 0xca6a9u, B + 0xcededu, swd_set_map_role_attributes(s, &swd_map_objects.roles[r11]));",
}


ROLE_MAP_INSTANCES = {
    **dict.fromkeys((0xbafc4, 0xbafca, 0xbafce, 0xbafd4, 0xbb22a, 0xbb2de,
                     0xbb836, 0xbb84c, 0xbb856, 0xbb85a, 0xbb860, 0xbb864, 0xbb868, 0xbb86e, 0xbb902), ""),
    0xbb22c: "r14 = B + 0xbb231u; RC_TICK(); swd_insert_map_role_draw_node(&swd_map_objects.roles[r5], r1);",
    0xbb36a: "r14 = B + 0xbb36fu; RC_TICK(); swd_insert_map_role_draw_node(&swd_map_objects.roles[r0], r1);",
    0xbb908: "r14 = B + 0xbb90du; RC_TICK(); swd_insert_map_role_draw_node(&swd_map_objects.roles[r4], r1);",
}


ROLE_SCRIPT_MOVEMENT = {
    **dict.fromkeys((0xbc420, 0xbc43c, 0xbc4aa, 0xbc5cc, 0xbc6a8, 0xbc6ea,
                     0xbc704, 0xbc748, 0xbc75c, 0xbc8c0, 0xbc8d2), ""),
    0xbc440: "r5 = r10;",
    **dict.fromkeys((0xbc9e0, 0xbc9e6, 0xbc9ea, 0xbcc8c, 0xbcc9a, 0xbccd8,
                     0xbcece, 0xbced0, 0xbced2, 0xbced4, 0xbced6, 0xbceda,
                     0xbcf0a, 0xbcf0c, 0xbcf0e, 0xbcf10, 0xbcf12, 0xbcf16,
                     0xbcf22, 0xbcf24, 0xbcf26, 0xbcf28, 0xbcf2a, 0xbcf2e,
                     0xbcf38, 0xbcf3a, 0xbcf3c, 0xbcf3e, 0xbcf40, 0xbcf44,
                     0xbcf4e, 0xbcf50, 0xbcf52, 0xbcf54, 0xbcf56, 0xbcf5a), ""),
    0xbc9ec: "r8 = r5;",
    0xbcc9e: "r6 = r0;",
    0xbccda: "r14 = B + 0xbccdfu;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xbccdfu, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r6]));",
    0xbcede: "r7 = swd_map_objects.roles[r1].position.y;",
    0xbcf1a: "r2 = swd_map_objects.roles[r1].position.x;",
    0xbcf32: "r8 = swd_map_objects.roles[r1].animation.sequence_id;",
    0xbcf48: "r9 = swd_map_objects.roles[r1].animation.action_id;",
    0xbcf5e: "r6 = swd_map_objects.roles[r2].animation.file_id;",
}


ROLE_PAINT_INDICES = {
    **dict.fromkeys((0xc99a6, 0xc99aa, 0xc99ac, 0xc99c2, 0xc99c6, 0xc99d4, 0xc99d8,
                     0xc9afe, 0xc9b36, 0xc9b38, 0xc9bb0, 0xc9bb8, 0xc9bf2, 0xc9c20, 0xc9c28,
                     0xc9c2c, 0xc9ca0, 0xc9cca, 0xc9cce, 0xc9cd6, 0xc9f38, 0xc9f44, 0xc9f56,
                     0xc9f5e, 0xc9fc8, 0xc9fee, 0xc9ff0, 0xca268), ""),
    # Keep the selected main actor stable across calls and resumed entries.
    0xc99e4: "ST32(sp + 0x34u, r2);",
    0xc9b3a: "r8 = r5;",
    0xc9b02: "r14 = B + 0xc9b07u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc9b07u, swd_advance_animation(s, &swd_map_objects.roles[r8].animation));",
    0xc9bf6: "r14 = B + 0xc9bfbu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc9bfbu, swd_advance_animation(s, &swd_map_objects.roles[r5].animation));",
    0xc9c2e: "r14 = B + 0xc9c33u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc9c33u, swd_advance_animation(s, &swd_map_objects.roles[r5].animation));",
    0xc9ca2: "r14 = B + 0xc9ca7u;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xc9ca7u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r8]));",
    0xc9cd2: "swd_map_objects.roles[r8].collision_cell += (int32_t)r3;",
    0xc9cd8: "r14 = B + 0xc9cddu;\n"
             "RC_DIRECT_CALL(B + 0xca6a9u, B + 0xc9cddu, swd_set_map_role_attributes(s, &swd_map_objects.roles[r8]));",
    0xc9f3a: "r14 = B + 0xc9f3fu;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xc9f3fu, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r5]));",
    0xc9f62: "swd_map_objects.roles[r5].collision_cell += (int32_t)r2;",
    0xc9f64: "r14 = B + 0xc9f69u;\n"
             "RC_DIRECT_CALL(B + 0xca6a9u, B + 0xc9f69u, swd_set_map_role_attributes(s, &swd_map_objects.roles[r5]));",
    0xc9fca: "r14 = B + 0xc9fcfu;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xc9fcfu, swd_clear_map_role_attributes(s, &swd_map_objects.roles[LD32(sp + 0x34u)]));",
    0xc9ff4: "swd_map_objects.roles[r0].collision_cell += (int32_t)r2;",
    0xc9ff6: "r14 = B + 0xc9ffbu;\n"
             "RC_DIRECT_CALL(B + 0xca6a9u, B + 0xc9ffbu, swd_set_map_role_attributes(s, &swd_map_objects.roles[r0]));",
    0xca26c: "r14 = B + 0xca271u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xca271u, swd_advance_animation(s, &swd_map_objects.roles[r7].animation));",
}


ROLE_MOUSE_TALK = {
    **dict.fromkeys((0xbbbee, 0xbbc0c, 0xbbc10, 0xbbc14, 0xbbc1a, 0xbbc20, 0xbbc22,
                     0xbbdc8, 0xbbdd2, 0xbbe78, 0xbbf48, 0xbbf4a, 0xbbf4c, 0xbbfac, 0xbc12e, 0xbc258), ""),
    0xbbc34: "ST32(sp + 0x14u, r3); main_role = &swd_map_objects.roles[r3];",
    0xbbfba: "r14 = B + 0xbbfbfu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xbbfbfu, swd_advance_animation(s, &main_role->animation));",
    0xbc136: "r14 = B + 0xbc13bu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xbc13bu, swd_advance_animation(s, &main_role->animation));",
    0xbc26a: "r14 = B + 0xbc26fu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xbc26fu, swd_advance_animation(s, &swd_map_objects.roles[r5].animation));",
}


def replace_role_instructions(source, edits):
    for pc, code in edits.items():
        pattern = rf"^  /\*{pc:x}\*/[^\n]*\n(?:  (?!/\*)[^\n]*\n)*"
        lines = code.replace("\n", "\n  ")
        replacement = f"  /*{pc:x}*/ {lines}\n" if code else ""
        source, count = re.subn(pattern, lambda _: replacement, source, flags=re.M)
        if count != 1:
            raise ValueError(f"Expected one map role instruction at {pc:#x}, found {count}")
    return source


def remove_continuations(source, addresses):
    for pc in addresses:
        source = source.replace(f"    case {pc:#x}u: goto L_{pc:x};\n", "", 1)
    return source


def port_route_mark(source):
    entry = "void swd_f_000b0ab4(rc_state *s) {\n  RC_LOCALS(swd_base);\n  RC_SYNC_IN();\n"
    frame = ("  SwdMapRole* scratch = NULL;\n"
             "  if (rc_entry_offset(s, B) != 0xb0ab4u) memcpy(&scratch, sp + 0x2cu, sizeof(scratch));\n")
    source = source.replace(entry, entry + frame, 1)
    source = replace_role_instructions(source, ROUTE_MARK | ROLE_MARKER_STATE)
    return remove_continuations(source, ROUTE_CONTINUATIONS)


def port_script_actor(source):
    mark = "  } continuation = {0};\n  if (rc_entry_offset(s, B) != 0xbd088u)"
    source = source.replace(mark, "    SwdMapRole* scratch_role;\n" + mark, 1)
    source = replace_role_instructions(source, SCRIPT_ACTOR)
    source = source.replace("const SwdMapRole* role = swd_map_role_from_original_address(B, r5);\n"
                            "    const int16_t actor = (int16_t)role->actor_id;",
                            "const SwdMapRole* role = &swd_map_objects.roles[r5];\n"
                            "    const int16_t actor = (int16_t)role->actor_id;", 1)
    return remove_continuations(source, SCRIPT_CONTINUATIONS)


def port_role_initialization(source):
    start = source.index("void swd_f_000cd4b8(rc_state *s) {\n")
    tick = source.index("  RC_TICK();\n", start)
    entry = """void swd_initialize_map_role(rc_state *s, SwdMapRole* role) {
  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  if (rc_entry_offset(s, B) != 0xcd4b8u) memcpy(&role, sp + 8u, sizeof(role));
  SwdActData* animation = &role->animation;
"""
    source = source[:start] + entry + source[tick:]
    mark = "/* _Z9FontSetUpP7GRPfontiPc */\n"
    wrapper = """void swd_f_000cd4b8(rc_state *s) {
  swd_initialize_map_role(s, NULL);
}

"""
    return replace_role_instructions(source.replace(mark, wrapper + mark, 1), INITIALIZE_ROLE | MAIN_ROLE_CAMERA)


def remove_pool_getter(source):
    start = source.index("/* _Z12iRolePoolGetP5_rolet */\n")
    end = source.index("/* _Z15GetBtlAreaTableP9_btl_area */\n", start)
    return source[:start] + source[end:]


def port_role_declarations(source):
    source = source.replace("void swd_f_000cbd78(rc_state *s);\n", "", 1)
    entry = "void swd_f_000cd4b8(rc_state *s);\n"
    return source.replace(entry, entry + "void swd_initialize_map_role(rc_state *s, struct SwdMapRole* role);\n", 1)


def port_role_dispatch(source):
    for entry, addresses in ((0xb0ab4, ROUTE_CONTINUATIONS), (0xbd088, SCRIPT_CONTINUATIONS)):
        for pc in addresses:
            source = source.replace(f"  {{0x{pc + 1:08x}u, swd_f_{entry:08x}, 0}},\n", "", 1)
    for entry in (0xcbd78, 0xcd4b8):
        source = re.sub(rf'^  \{{0x{entry + 1:08x}u, swd_f_{entry:08x}, "[^\n]+"\}},\n', "", source, flags=re.M)
    return source


def port_native_role_lifecycle(lifted):
    for filename, transform in (
        ("swd_funcs_007.c", lambda source: replace_role_instructions(source, ROLE_QUERIES)),
        ("swd_funcs_024.c", port_route_mark), ("swd_funcs_027.c", port_script_actor),
        ("swd_funcs_029.c", remove_pool_getter), ("swd_funcs_030.c", port_role_initialization),
        ("swd_decls.h", port_role_declarations), ("swd_table.c", port_role_dispatch),
    ):
        path = lifted / filename
        source = transform(path.read_text(encoding="utf-8"))
        write_changed(path, source.encode("utf-8"))
    port_map_role_index_readers(lifted)


def port_map_role_index_readers(lifted):
    port_role_instruction_groups(lifted, ROLE_INDEX_READERS)


def port_role_movement_indices(lifted, shards=ROLE_MOVEMENT_INDICES):
    port_role_instruction_groups(lifted, {shard: ROLE_MOVEMENT_INDICES[shard] for shard in shards})


def port_role_path_references(lifted):
    path = lifted / "swd_funcs_019.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("void swd_f_00097c88(rc_state *s) {\n")
    end = source.index("\n}\n", start)
    body = replace_role_instructions(source[start:end], ROLE_PATH_REFERENCES)
    # The current actor is reconstructed from the existing saved index on resume.
    # Other actors are found in the script lookup result at sp + 0x28.
    for register, receiver in (
        ("r4", "role->"), ("r6", "role->"), ("r0 - 0x40u", "role->"),
        ("r2", "swd_map_objects.roles[r2]."), ("r3", "swd_map_objects.roles[r3]."),
        ("r7", "swd_map_objects.roles[r7]."),
    ):
        body = body.replace(f"swd_map_role_from_original_address(B, {register})->", receiver)
    if "swd_map_role_from_original_address" in body:
        raise ValueError("Unexpected original actor receiver in RolePathConsloe")
    write_changed(path, (source[:start] + body + source[end:]).encode("utf-8"))


def port_role_company_indices(lifted):
    path = lifted / "swd_funcs_030.c"
    source = replace_role_instructions(path.read_text(encoding="utf-8"), ROLE_COMPANY_INDICES)
    source = use_role_indices(source, {0xcde44: ("r6",), 0xcdf90: ("r12",), 0xcebf8: ("r10", "r11")})
    write_changed(path, source.encode("utf-8"))


def port_role_map_instances(lifted):
    path = lifted / "swd_funcs_026.c"
    source = replace_role_instructions(path.read_text(encoding="utf-8"), ROLE_MAP_INSTANCES)
    source = use_role_indices(source, {0xbaa58: ("r5", "r0"), 0xbb3ec: ("r4",)})
    write_changed(path, source.encode("utf-8"))


def port_role_script_movement(lifted):
    path = lifted / "swd_funcs_027.c"
    edits = dict(ROLE_SCRIPT_MOVEMENT)
    for pc, resume in ((0xbc4ac, 0xbc4b1), (0xbc5d0, 0xbc5d5), (0xbc6fc, 0xbc701),
                       (0xbc754, 0xbc759), (0xbc8c2, 0xbc8c7)):
        edits[pc] = (f"r14 = B + {resume:#x}u;\n"
                     f"RC_DIRECT_CALL(B + 0xca5ddu, B + {resume:#x}u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r5]));")
    for pc, resume in ((0xbc6be, 0xbc6c3), (0xbc71e, 0xbc723), (0xbc776, 0xbc77b), (0xbc8ea, 0xbc8ef)):
        edits[pc] = (f"r14 = B + {resume:#x}u;\n"
                     f"RC_DIRECT_CALL(B + 0xca6a9u, B + {resume:#x}u, swd_set_map_role_attributes(s, &swd_map_objects.roles[r5]));")
    source = replace_role_instructions(path.read_text(encoding="utf-8"), edits)
    source = use_role_indices(source, {0xbc400: ("r5",), 0xbc9ac: ("r8",), 0xbcc88: ("r6",), 0xbce54: ()})
    write_changed(path, source.encode("utf-8"))


def port_role_paint_indices(lifted):
    path = lifted / "swd_funcs_029.c"
    source = replace_role_instructions(path.read_text(encoding="utf-8"), ROLE_PAINT_INDICES)
    source = use_role_indices(source, {0xc991c: ("r0", "r1", "r4", "r5", "r6", "r7", "r8", "r12")})
    write_changed(path, source.encode("utf-8"))


def port_role_mouse_talk(lifted):
    path = lifted / "swd_funcs_027.c"
    source = replace_role_instructions(path.read_text(encoding="utf-8"), ROLE_MOUSE_TALK)
    start = source.index("void swd_f_000bbbdc(rc_state *s) {\n")
    end = source.index("\n}\n", start) + 3
    body = source[start:end].replace(
        "  RC_SYNC_IN();\n",
        "  RC_SYNC_IN();\n  SwdMapRole* main_role = NULL;\n"
        "  const uint32_t entry = rc_entry_offset(s, B);\n"
        "  if (entry != 0xbbbdcu && entry != 0xbbc0cu) {\n"
        "    main_role = &swd_map_objects.roles[LD32(sp + 0x14u)];\n"
        "  }\n", 1,
    )
    # The hit-test loop already advances r5 at both of its backedges.
    body = body.replace("swd_map_role_from_original_address(B, r4)->", "swd_map_objects.roles[r5].")
    body = body.replace("swd_map_role_from_original_address(B, r7)->", "main_role->")
    body = use_role_indices(body, {0xbbbdc: ("r5",)})
    write_changed(path, (source[:start] + body + source[end:]).encode("utf-8"))


def use_role_indices(source, functions):
    for entry, registers in functions.items():
        start = source.index(f"void swd_f_{entry:08x}(rc_state *s) {{\n")
        end = source.index("\n}\n", start)
        body = source[start:end]
        for register in registers:
            body = body.replace(f"swd_map_role_from_original_address(B, {register})->",
                                f"swd_map_objects.roles[{register}].")
        if "swd_map_role_from_original_address" in body:
            raise ValueError(f"Unexpected original actor receiver in {entry:#x}")
        source = source[:start] + body + source[end:]
    return source


def port_role_instruction_groups(lifted, groups):
    for shard, edits in groups.items():
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = replace_role_instructions(path.read_text(encoding="utf-8"), edits)
        write_changed(path, source.encode("utf-8"))
