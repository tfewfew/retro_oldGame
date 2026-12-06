"""Use live map actor indices in the dialogue interpreter."""

import re

from port_native_role_lifecycle import replace_role_instructions
from source_inputs import SWD_GOT_BASE, write_changed


MAP_ROLES_SLOT = 0xdf804
MAP_ROLES_BINDING = "swd_map_objects.roles"


TALK_ROLE_INDICES = {
    **dict.fromkeys((0xbd1ee, 0xbd1f0, 0xbd1f6, 0xbd1fc, 0xbd49a, 0xbd49e, 0xbd4a8,
                     0xbd4ee, 0xbd4f4, 0xbd4f8, 0xbd4fc, 0xbd6ee, 0xbd6f2, 0xbd6fa, 0xbd70c, 0xbd71c,
                     0xbd74c, 0xbd750, 0xbd7a4, 0xbd7a8, 0xbd7ac, 0xbda9e, 0xbdaa2,
                     0xbdaf8, 0xbdb00, 0xbdb06, 0xbdb0a, 0xbdb0e, 0xbdb10, 0xbdb3a, 0xbdb44,
                     0xbdb52, 0xbdb5a, 0xbdb5c, 0xbdb60,
                     0xbdd3e, 0xbdd42, 0xbdd46, 0xbe2ee, 0xbe2f2, 0xbe2f6,
                     0xbe4e8, 0xbe4ee, 0xbe4f0, 0xbe4f4, 0xbe53a, 0xbe53e, 0xbe546, 0xbe54a, 0xbe550, 0xbe55e,
                     0xbecd4, 0xbecd8, 0xbecdc, 0xbf1ca, 0xbf1ce, 0xbf1d2, 0xbf216, 0xbf21a, 0xbf21e, 0xbf222,
                     0xbf4f4, 0xbf4f8, 0xbf4fe, 0xbf502, 0xbfb66, 0xbfb68, 0xbfb6c, 0xbfb70,
                     0xbfe66, 0xbfe6a, 0xbfe6e, 0xbfe72, 0xbfe8e, 0xbfe92, 0xbfe96, 0xbfe9a,
                     0xc05b4, 0xc05b6, 0xc05ba, 0xc05be, 0xc05c4, 0xc05d6,
                     0xc0bd8, 0xc0bdc, 0xc0be2, 0xc0be8, 0xc0bfc, 0xc0bfe, 0xc0c08,
                     0xc17bc, 0xc17c0, 0xc17c2, 0xc17c6, 0xc17cc, 0xc17de, 0xc17e4, 0xc30b6), ""),
    0xbd200: "r2 = swd_map_objects.roles[r3].position.y;",
    0xbd202: "r3 = swd_map_objects.roles[r3].position.x;",
    0xbd21a: "r4 = r3;",
    0xbd21e: "r3 = swd_map_objects.roles[r4].flags;",
    0xbd224: "swd_map_objects.roles[r4].flags = r3;",
    # Clear saved animation selectors on each occupied actor.
    0xbd4a4: "r3 = 0u;",
    0xbd4ac: "swd_map_objects.roles[r3].animation.saved_action_id = r2;",
    0xbd4ae: "swd_map_objects.roles[r3].animation.saved_sequence_id = r2;",
    0xbd4b0: "r3 += 1u;",
    0xbd500: "swd_map_objects.roles[r3].movement_script = (uint16_t)r4;",
    0xbd502: "swd_map_objects.roles[r3].movement_cursor = r4;",
    0xbd720: "swd_map_objects.roles[r5].animation.action_id = r0;",
    0xbd722: "r0 = swd_map_objects.roles[r5].position.x;",
    0xbd72c: "r4 = swd_map_objects.roles[r5].position.y;",
    # The history reset starts inspecting actors at index 1, up to but excluding swd_gManMuch.
    0xbd756: "r2 = r9 - 1u; r6 = 0u;",
    0xbd75a: "r3 = swd_map_objects.roles[r6 + 1u].flags;",
    0xbd75e: "r6 += 1u;",
    0xbd76a: "if (!fz) { swd_map_objects.roles[r6].animation.frame_delay_override = (uint16_t)r1; }",
    0xbd76e: "if (!fz) { swd_map_objects.roles[r6].flags = r3; }",
    # The movement-script command keeps its target index in r6 across the path update.
    0xbd7b0: "r6 = r3;",
    0xbd7fc: "r3 = swd_map_objects.roles[r6].flags;",
    0xbd804: "swd_map_objects.roles[r6].movement_cursor = r0;",
    0xbd806: "swd_map_objects.roles[r6].flags = r3;",
    0xbd808: "swd_map_objects.roles[r6].movement_script = (uint16_t)r1;",
    0xbdaa6: "r1 = swd_map_objects.roles[r2].position.x;",
    0xc242e: "r2 = swd_map_objects.roles[r2].position.y;",
    # Repeated animation updates reload the actor index from the same script frame.
    0xbdb12: "swd_map_objects.roles[r3].animation.frame_delay = (uint16_t)r2;",
    0xbdb16: "swd_map_objects.roles[r3].animation.script_cursor = (uint16_t)r2;",
    0xbdb1a: "r14 = B + 0xbdb1fu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xbdb1fu, swd_advance_animation(s, &swd_map_objects.roles[r3].animation));",
    0xbdb4a: "swd_map_objects.roles[r3].animation.pending_wave = (uint16_t)r5;",
    0xbdb62: "swd_map_objects.roles[r3].animation.frame_delay = (uint16_t)r5;",
    0xbdb66: "r14 = B + 0xbdb6bu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xbdb6bu, swd_advance_animation(s, &swd_map_objects.roles[r3].animation));",
    0xbdb78: "r14 = r3;",
    0xbdb7c: "r7 = swd_map_objects.roles[r14].animation.action_id;",
    0xbdb80: "r2 = swd_map_objects.roles[r14].actor_id;",
    0xbdb84: "r3 = swd_map_objects.roles[r14].animation.file_id;",
    0xbdb8a: "r7 = swd_map_objects.roles[r14].animation.sequence_id;",
    0xbfa08: "r4 = r3;",
    0xbfa0c: "r5 = swd_map_objects.roles[r4].animation.action_id;",
    0xbfa0e: "r2 = swd_map_objects.roles[r4].actor_id;",
    0xbfa10: "r3 = swd_map_objects.roles[r4].animation.file_id;",
    0xbfa14: "r4 = swd_map_objects.roles[r4].animation.sequence_id;",
    0xbdd4a: "r6 = r3;",
    0xbdd4e: "r3 = swd_map_objects.roles[r6].flags;",
    0xbdd54: "swd_map_objects.roles[r6].flags = r3;",
    0xbe2fa: "r6 = r3;",
    0xbe2fe: "r3 = swd_map_objects.roles[r6].flags;",
    0xbe304: "swd_map_objects.roles[r6].flags = r3;",
    0xbe4f8: "r3 = swd_map_objects.roles[r3].dialogue_phase;",
    0xbe54e: "r3 = swd_map_objects.roles[r2].flags;",
    0xbe556: "swd_map_objects.roles[r2].flags = r3;",
    0xbe558: "r14 = B + 0xbe55du;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xbe55du, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r2]));",
    0xbe562: "r0 = swd_map_objects.roles[r3].actor_id;",
    0xbece0: "r6 = r3;",
    0xbece4: "r3 = swd_map_objects.roles[r6].flags;",
    0xbecea: "swd_map_objects.roles[r6].flags = r3;",
    0xbecf6: "if (fz) { swd_map_objects.roles[r6].animation.previous_action_id = r4; }",
    0xbecf8: "if (fz) { swd_map_objects.roles[r6].animation.previous_sequence_id = r4; }",
    0xbf1d6: "r6 = r3;",
    0xbf1da: "r3 = swd_map_objects.roles[r6].flags;",
    0xbf1e0: "swd_map_objects.roles[r6].flags = r3;",
    0xbf226: "swd_map_objects.roles[r3].dialogue_script = (uint16_t)r4;",
    0xbf508: "r2 = swd_map_objects.roles[r2].animation.loop_state;",
    0xbfb74: "r3 = swd_map_objects.roles[r0].flags;",
    0xbfe76: "swd_map_objects.roles[r3].dialogue_phase = (uint16_t)r2;",
    0xbfe9e: "swd_map_objects.roles[r3].dialogue_phase = (uint16_t)r2;",
    0xc05c2: "r2 = swd_map_objects.roles[r3].flags;",
    0xc05ca: "swd_map_objects.roles[r3].flags = r2;",
    0xc05cc: "r14 = B + 0xc05d1u;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xc05d1u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r3]));",
    0xc05da: "swd_map_objects.roles[r2].animation.saved_action_id = r3;",
    0xc05dc: "swd_map_objects.roles[r2].animation.saved_sequence_id = r3;",
    0xc0bec: "r2 = swd_map_objects.roles[r0].flags;",
    0xc0bf2: "swd_map_objects.roles[r0].flags = r5;",
    0xc0bfa: "swd_map_objects.roles[r0].flags = r2;",
    0xc0c02: "r14 = B + 0xc0c07u;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xc0c07u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r0]));",
    0xc0c0c: "r14 = B + 0xc0c11u;\n"
             "RC_DIRECT_CALL(B + 0xca6a9u, B + 0xc0c11u, swd_set_map_role_attributes(s, &swd_map_objects.roles[r0]));",
    # This command can clear occupancy on one actor and remove another from the draw list.
    0xc17ca: "r3 = swd_map_objects.roles[r1].flags;",
    0xc17d2: "swd_map_objects.roles[r1].flags = r2;",
    0xc17d8: "r14 = B + 0xc17ddu;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xc17ddu, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r1]));",
    0xc17dc: "r6 = LD32(sp + 0xe8u);",
    0xc17e2: "r1 = swd_map_objects.roles[r6].flags;",
    0xc17e6: "r3 = swd_map_objects.roles[r6].dialogue_script;",
    0xc17ec: "swd_map_objects.roles[r6].flags = r1;",
    0xc17f4: "r14 = B + 0xc17f9u; RC_TICK(); swd_remove_map_role_draw_node(&swd_map_objects.roles[r6], r1);",
    0xc1cc4: "r2 = swd_map_objects.roles[r6].position.x;",
    0xc1cc6: "r3 = swd_map_objects.roles[r6].position.y;",
    0xc1cd2: "r1 = swd_map_objects.roles[r6].flags;",
    0xc1d10: "swd_map_objects.roles[r6].position.x = r2;",
    0xc1d32: "swd_map_objects.roles[r6].position.y = r3;",
    0xc1d3a: "r0 = swd_map_objects.roles[r6].actor_id;",
    0xc30bc: "r14 = B + 0xc30c1u;\n"
             "RC_DIRECT_CALL(B + 0xca5ddu, B + 0xc30c1u, swd_clear_map_role_attributes(s, &swd_map_objects.roles[r6]));",
    0xc30c0: "r2 = swd_map_objects.roles[r6].position.x;",
    0xc30c2: "r1 = swd_map_objects.roles[r6].flags;",
    0xc30c8: "r3 = swd_map_objects.roles[r6].position.y;",
    # Actor scans advance an index while preserving the original bounds checks.
    **dict.fromkeys((0xbe27c, 0xbe282, 0xbe292, 0xbe2a6,
                     0xc0526, 0xc053c, 0xc065e, 0xc0674), ""),
    0xbe298: "r2 = swd_map_objects.roles[r3].flags;",
    0xbe2aa: "r2 = swd_map_objects.roles[r3].flags;",
    0xbe2ae: "swd_map_objects.roles[r3].animation.frame_delay = (uint16_t)r5;",
    0xbe2b6: "swd_map_objects.roles[r3].flags = r2;",
    0xc052a: "r3 = swd_map_objects.roles[1].flags;",
    0xc0538: "r0 = swd_map_objects.roles[r3].flags;",
    0xc066e: "r5 = swd_map_objects.roles[r1].actor_id;",
    # The animation lookahead takes a script cursor and an actor index. Its
    # continuation already has that same actor index in the dialogue frame.
    **dict.fromkeys((0xbef56, 0xbef58, 0xbef60, 0xbef64, 0xbef6c, 0xbef6e,
                     0xbef82, 0xbef84, 0xc0452, 0xc0454, 0xc045a, 0xc045e,
                     0xc0466, 0xc0468, 0xc0478, 0xc047a, 0xc09c2, 0xc09c4,
                     0xc09cc, 0xc09d0, 0xc09d8, 0xc09da, 0xc2af0, 0xc2af4,
                     0xc2b62, 0xc2c54), ""),
    0xbef70: "swd_map_objects.roles[r1].animation.sequence_id = r2;",
    0xbef72: "swd_map_objects.roles[r1].animation.frame_delay = (uint16_t)r3;",
    0xbef88: "r6 = r3; r3 = swd_map_objects.roles[r6].flags;",
    0xbef8e: "swd_map_objects.roles[r6].flags = r3;",
    0xc046a: "swd_map_objects.roles[r1].animation.file_id = r2;",
    0xc047e: "r6 = r3; r3 = swd_map_objects.roles[r6].flags;",
    0xc0484: "swd_map_objects.roles[r6].flags = r3;",
    0xc09dc: "swd_map_objects.roles[r1].animation.action_id = r6;",
    0xc09de: "swd_map_objects.roles[r1].animation.frame_delay = (uint16_t)r2;",
    0xc2af6: "r14 = B + 0xc2afbu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc2afbu, swd_advance_animation(s, &swd_map_objects.roles[r3].animation));",
    0xc2b0a: "r4 = r3;",
    0xc2b0e: "r5 = swd_map_objects.roles[r4].animation.action_id;",
    0xc2b10: "r2 = swd_map_objects.roles[r4].actor_id;",
    0xc2b12: "r3 = swd_map_objects.roles[r4].animation.file_id;",
    0xc2b16: "r4 = swd_map_objects.roles[r4].animation.sequence_id;",
    0xc2b64: "r14 = B + 0xc2b69u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc2b69u, swd_advance_animation(s, &swd_map_objects.roles[LD32(sp + 0xe8u)].animation));",
    0xc2b78: "r7 = swd_map_objects.roles[r2].animation.action_id;",
    0xc2b7a: "r3 = swd_map_objects.roles[r2].animation.file_id;",
    0xc2b7c: "r4 = r2;",
    0xc2b80: "r2 = swd_map_objects.roles[r4].actor_id;",
    0xc2b84: "r4 = swd_map_objects.roles[r4].animation.sequence_id;",
    0xc2c56: "r14 = B + 0xc2c5bu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc2c5bu, swd_advance_animation(s, &swd_map_objects.roles[LD32(sp + 0xe8u)].animation));",
    0xc2c6a: "r7 = swd_map_objects.roles[r2].animation.action_id;",
    0xc2c6c: "r3 = swd_map_objects.roles[r2].animation.file_id;",
    0xc2c6e: "r4 = r2;",
    0xc2c72: "r2 = swd_map_objects.roles[r4].actor_id;",
    0xc2c76: "r4 = swd_map_objects.roles[r4].animation.sequence_id;",
    # The animation commands pass the embedded animation directly. Keep the
    # selected actor index available for the fallback and diagnostic paths.
    **dict.fromkeys((0xbd274, 0xbd2d6, 0xbd2e0, 0xc018c, 0xc018e, 0xc0194,
                     0xc0198, 0xc019c, 0xc01c4, 0xc21d0, 0xc21d2, 0xc21d6,
                     0xc2b2a, 0xc0234, 0xc0238, 0xc023c, 0xc0242, 0xc024c,
                     0xc0252, 0xc0254, 0xc0264, 0xc0266, 0xc026a, 0xc0272,
                     0xc0274, 0xc027a, 0xc028c, 0xc2a14, 0xc02e6, 0xc02ea,
                     0xc02f2, 0xc02f8, 0xc0300, 0xc0304, 0xc030a, 0xc030c,
                     0xc0310, 0xc2c28, 0xc2c30, 0xc2c36, 0xc035e, 0xc0362,
                     0xc0378, 0xc037c, 0xc0380, 0xc03b6, 0xc03cc, 0xc03ce,
                     0xc03d2, 0xc03d4, 0xc03d8, 0xc1e72, 0xc1e9c, 0xc1ea2,
                     0xc1ea6, 0xc05fe, 0xc060e, 0xc0614, 0xc0618, 0xc061e,
                     0xc0622, 0xc0628, 0xc1d62), ""),
    0xbd2e8: "r14 = B + 0xbd2edu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xbd2edu, swd_advance_animation(s, &swd_map_objects.roles[SWD_GAME_READ(main_actor)].animation));",
    0xbd2fc: "r5 = r3;",
    0xbd300: "r4 = swd_map_objects.roles[r5].animation.action_id;",
    0xbd302: "r2 = swd_map_objects.roles[r5].actor_id;",
    0xbd304: "r3 = swd_map_objects.roles[r5].animation.file_id;",
    0xbd308: "r4 = swd_map_objects.roles[r5].animation.sequence_id;",
    0xc01a0: "r5 = r3;",
    0xc01b4: "r2 = swd_map_objects.roles[r5].animation.frame_delay_override;",
    0xc01c0: "if (!fz) { swd_map_objects.roles[r5].animation.frame_delay_override = (uint16_t)r3; }",
    0xc01c6: "r14 = B + 0xc01cbu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc01cbu, swd_advance_animation(s, &swd_map_objects.roles[r5].animation));",
    0xc21d4: "r7 = swd_map_objects.roles[r5].animation.action_id;",
    0xc21da: "r3 = swd_map_objects.roles[r5].animation.file_id;",
    0xc21dc: "r2 = swd_map_objects.roles[r5].actor_id;",
    0xc21e0: "r5 = swd_map_objects.roles[r5].animation.sequence_id;",
    0xc2762: "r3 = swd_map_objects.roles[r5].animation.saved_action_id;",
    0xc276a: "swd_map_objects.roles[r5].animation.action_id = r3;",
    0xc2770: "swd_map_objects.roles[r5].animation.saved_action_id = r3;",
    0xc27ae: "r3 = swd_map_objects.roles[r5].animation.saved_sequence_id;",
    0xc27b6: "swd_map_objects.roles[r5].animation.sequence_id = r3;",
    0xc27bc: "swd_map_objects.roles[r5].animation.saved_sequence_id = r3;",
    0xc2b28: "r2 = swd_map_objects.roles[r5].animation.saved_file_id;",
    0xc2b2c: "swd_map_objects.roles[r5].animation.file_id = r2;",
    0xc2b2e: "r2 = swd_map_objects.roles[r5].animation.saved_action_id;",
    0xc2b30: "r3 = swd_map_objects.roles[r5].animation.saved_sequence_id;",
    0xc2b32: "swd_map_objects.roles[r5].animation.action_id = r2;",
    0xc2b34: "swd_map_objects.roles[r5].animation.sequence_id = r3;",
    0xc2b36: "r14 = B + 0xc2b3bu;\nswd_reset_animation_high_part(&swd_map_objects.roles[r5].animation);\n"
             "r2 = UINT32_MAX; r3 = 0; NZ(r3);",
    0xc0246: "swd_map_objects.roles[r2].animation.file_id = r1;",
    0xc0258: "if (!fz) { swd_map_objects.roles[r2].animation.action_id = r1; }",
    0xc0270: "if (!fz) { swd_map_objects.roles[r2].animation.sequence_id = r3; }",
    0xc027c: "swd_map_objects.roles[r2].animation.frame_delay = (uint16_t)r1;",
    0xc0280: "r14 = B + 0xc0285u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc0285u, swd_advance_animation(s, &swd_map_objects.roles[r2].animation));",
    0xc028e: "r6 = r3;",
    0xc0292: "r3 = swd_map_objects.roles[r6].flags;",
    0xc0298: "swd_map_objects.roles[r6].flags = r3;",
    0xc2952: "r4 = r3;",
    0xc2956: "r5 = swd_map_objects.roles[r4].animation.action_id;",
    0xc2958: "r2 = swd_map_objects.roles[r4].actor_id;",
    0xc295a: "r3 = swd_map_objects.roles[r4].animation.file_id;",
    0xc295e: "r4 = swd_map_objects.roles[r4].animation.sequence_id;",
    0xc02fc: "r3 = r2; swd_map_objects.roles[r3].animation.frame_delay_override = (uint16_t)r1;",
    0xc0312: "swd_map_objects.roles[r3].animation.frame_delay = (uint16_t)r1;",
    0xc0316: "r14 = B + 0xc031bu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc031bu, swd_advance_animation(s, &swd_map_objects.roles[r3].animation));",
    0xc2c08: "r5 = r3;",
    0xc2c0c: "r7 = swd_map_objects.roles[r5].animation.action_id;",
    0xc2c0e: "r2 = swd_map_objects.roles[r5].actor_id;",
    0xc2c10: "r3 = swd_map_objects.roles[r5].animation.file_id;",
    0xc2c14: "r5 = swd_map_objects.roles[r5].animation.sequence_id;",
    0xc2c42: "swd_map_objects.roles[r3].animation.frame_delay_override = (uint16_t)r1;",
    # The two collision rectangles use separate actor lookups.
    0xc037a: "r2 = LD32(sp + 0xf8u); r3 = LD32(sp + 0xe8u);",
    0xc0384: "r5 = swd_map_objects.roles[r2].animation.collision_width;",
    0xc0386: "r1 = swd_map_objects.roles[r2].animation.collision_height;",
    0xc0388: "r0 = swd_map_objects.roles[r2].position.x;",
    0xc038a: "r2 = swd_map_objects.roles[r2].position.y;",
    0xc038c: "r7 = swd_map_objects.roles[r3].animation.collision_width;",
    0xc0392: "r5 = swd_map_objects.roles[r3].animation.collision_height;",
    0xc0398: "r2 = swd_map_objects.roles[r3].position.x;",
    0xc039a: "r3 = swd_map_objects.roles[r3].position.y;",
    0xc03c0: "swd_map_objects.roles[r3].animation.sequence_id = r2;",
    0xc03c2: "swd_map_objects.roles[r3].animation.action_id = r2;",
    0xc03c8: "if (!fz && fn == fv) { swd_map_objects.roles[r3].animation.sequence_id = r9; }",
    0xc03da: "swd_map_objects.roles[r3].animation.frame_delay = (uint16_t)r1;",
    0xc03de: "r14 = B + 0xc03e3u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc03e3u, swd_advance_animation(s, &swd_map_objects.roles[r3].animation));",
    0xc1e50: "r4 = r3;",
    0xc1e54: "r5 = swd_map_objects.roles[r4].animation.action_id;",
    0xc1e56: "r2 = swd_map_objects.roles[r4].actor_id;",
    0xc1e58: "r3 = swd_map_objects.roles[r4].animation.file_id;",
    0xc1e5c: "r4 = swd_map_objects.roles[r4].animation.sequence_id;",
    0xc1e7a: "r5 = r3;",
    0xc1e7e: "r4 = swd_map_objects.roles[r5].animation.action_id;",
    0xc1e80: "r2 = swd_map_objects.roles[r5].actor_id;",
    0xc1e82: "r3 = swd_map_objects.roles[r5].animation.file_id;",
    0xc1e86: "r4 = swd_map_objects.roles[r5].animation.sequence_id;",
    0xc1eaa: "r5 = r3;",
    0xc1eae: "r4 = swd_map_objects.roles[r5].animation.action_id;",
    0xc1eb0: "r2 = swd_map_objects.roles[r5].actor_id;",
    0xc1eb2: "r3 = swd_map_objects.roles[r5].animation.file_id;",
    0xc1eb6: "r4 = swd_map_objects.roles[r5].animation.sequence_id;",
    0xc0624: "swd_map_objects.roles[r2].animation.frame_delay_override = (uint16_t)r3;",
    0xc062a: "swd_map_objects.roles[r2].animation.frame_delay = (uint16_t)r1;",
    0xc062e: "r14 = B + 0xc0633u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc0633u, swd_advance_animation(s, &swd_map_objects.roles[r2].animation));",
    0xc1d5e: "r3 = swd_map_objects.roles[r2].animation.file_id;",
    0xc1d60: "r5 = swd_map_objects.roles[r2].animation.action_id;",
    0xc1d66: "r4 = r2; r2 = swd_map_objects.roles[r4].actor_id;",
    0xc1d6a: "r4 = swd_map_objects.roles[r4].animation.sequence_id;",
    # Movement scripts retain the looked-up actor index across path commands.
    **dict.fromkeys((0xbf760, 0xbf76e, 0xbf770, 0xbf79c, 0xbf7a6, 0xbf7c0,
                     0xbf7cc, 0xbf824, 0xbf828, 0xbfaa2, 0xbfaac, 0xbfac0,
                     0xbfacc), ""),
    0xbf774: "r2 = swd_map_objects.roles[r0].animation.frame_delay_override;",
    0xbf77e: "swd_map_objects.roles[r0].animation.frame_delay_override = (uint16_t)r14;",
    0xbf7b0: "if (fz) { r3 = swd_map_objects.roles[r3].position.x; }",
    0xbf7d6: "if (fz) { r3 = swd_map_objects.roles[r3].position.y; }",
    0xbf82c: "r2 = swd_map_objects.roles[r0].flags;",
    0xbf832: "swd_map_objects.roles[r0].flags = r2;",
    0xbf844: "if (fz) { swd_map_objects.roles[r0].animation.previous_action_id = r1; }",
    0xbf846: "if (fz) { swd_map_objects.roles[r0].animation.previous_sequence_id = r1; }",
    0xbfab0: "if (fz) { r3 = swd_map_objects.roles[r3].position.x; }",
    0xbfad0: "if (fz) { r3 = swd_map_objects.roles[r3].position.y; }",
    # Path tests and occupancy updates use actor indices from the dialogue frame.
    **dict.fromkeys((0xc0854, 0xc085c, 0xc091c, 0xc0920, 0xc0924, 0xc0ca0,
                     0xc0ca8, 0xc0cd2, 0xc0cd6, 0xc0cda, 0xc0d46, 0xc0d4a,
                     0xc0d52, 0xc0f40, 0xc0f44, 0xc0f48, 0xc0f88, 0xc0f8c,
                     0xc0f92, 0xc0fd0, 0xc0fd8, 0xc0ff6, 0xc1170, 0xc1174,
                     0xc1178, 0xc1198, 0xc11de, 0xc11e4, 0xc11e8, 0xc1736,
                     0xc175a, 0xc175c, 0xc2262, 0xc2266, 0xc226c, 0xc23e0,
                     0xc23e4, 0xc23ec, 0xc2464, 0xc2468, 0xc246a, 0xc246e,
                     0xc2472, 0xc247a, 0xc24c6, 0xc24ca, 0xc25d8, 0xc25dc,
                     0xc25de, 0xc25e6, 0xc25ee, 0xc25fc, 0xc2600, 0xc2602,
                     0xc260a, 0xc2612, 0xc27ce, 0xc27d6, 0xc27e6, 0xc27ea,
                     0xc2ce6, 0xc2ce8, 0xc2cee, 0xc2cf2,
                     0xc2da2, 0xc2dca, 0xc2dcc), ""),
    0xc0926: "r0 = swd_map_objects.roles[r4].flags;",
    0xc0cdc: "r0 = swd_map_objects.roles[r4].flags;",
    0xc0d56: "r6 = r3;",
    0xc0d5c: "r2 = swd_map_objects.roles[r6].flags;",
    0xc0d5e: "swd_map_objects.roles[r6].animation.frame_delay = (uint16_t)r1;",
    0xc0d66: "swd_map_objects.roles[r6].flags = r2;",
    0xc0f4c: "r6 = r3;",
    0xc0f50: "r3 = swd_map_objects.roles[r6].flags;",
    0xc0f56: "swd_map_objects.roles[r6].flags = r3;",
    0xc0f8e: "r3 = 0u;",
    0xc0f96: "r1 = r9 - 1u;",
    0xc0f9a: "r2 = swd_map_objects.roles[r3 + 1u].flags;",
    0xc0fae: "if (!fz) { swd_map_objects.roles[r3 + 1u].flags = r0; }",
    0xc0fb2: "if (fz) { swd_map_objects.roles[r3 + 1u].flags = r2; }",
    0xc0fb6: "r3 += 1u;",
    0xc0fdc: "r3 = swd_map_objects.roles[0].flags;",
    0xc0ff2: "r0 = swd_map_objects.roles[r3].flags;",
    0xc117c: "r2 = r3;",
    0xc1180: "r1 = swd_map_objects.roles[r2].flags;",
    0xc1196: "swd_map_objects.roles[r2].flags = r1;",
    0xc119c: "r6 = r3;",
    0xc11a2: "r2 = swd_map_objects.roles[r6].position.y;",
    0xc11a4: "r0 = swd_map_objects.roles[r6].actor_id;",
    0xc11ec: "r9 = swd_map_objects.roles[r3].animation.action_id;",
    0xc1760: "r3 = swd_map_objects.roles[r0].flags;",
    0xc1c96: "swd_map_objects.roles[r2].flags = r1;",
    0xc2272: "r6 = r1;",
    0xc2278: "r0 = swd_map_objects.roles[r6].position.x;",
    0xc227a: "r4 = swd_map_objects.roles[r6].position.y;",
    0xc23f2: "r6 = r2;",
    0xc23f6: "r2 = swd_map_objects.roles[r6].flags;",
    0xc23f8: "swd_map_objects.roles[r6].animation.previous_action_id = r1;",
    0xc23fe: "swd_map_objects.roles[r6].animation.previous_sequence_id = r1;",
    0xc2400: "swd_map_objects.roles[r6].flags = r2;",
    0xc247e: "r0 = swd_map_objects.roles[r12].position.x;",
    0xc2480: "r4 = swd_map_objects.roles[r12].position.y;",
    0xc24c2: "r6 = 0u; r2 = r9 - 1u;",
    0xc24ce: "r4 = r12;",
    0xc24d6: "r6 += 1u;",
    0xc24dc: "r3 = swd_map_objects.roles[r6 + 1u].flags;",
    0xc24e4: "r0 = swd_map_objects.roles[r6 + 1u].position.x;",
    0xc24e8: "r7 = swd_map_objects.roles[r4].position.x;",
    0xc24ee: "r0 = swd_map_objects.roles[r6 + 1u].position.y;",
    0xc24f2: "r7 = swd_map_objects.roles[r4].position.y;",
    0xc2502: "swd_map_objects.roles[r6 + 1u].flags = r3;",
    0xc2506: "swd_map_objects.roles[r6 + 1u].animation.frame_delay_override = (uint16_t)r0;",
    0xc25f2: "r7 = swd_map_objects.roles[r14].position.y;",
    0xc2616: "r0 = swd_map_objects.roles[r7].position.x;",
    0xc27f0: "r0 = swd_map_objects.roles[r5].position.x;",
    0xc27f2: "r1 = swd_map_objects.roles[r5].position.y;",
    0xc2cf6: "r6 = LD32(sp + 0xf8u);",
    0xc2cfa: "r0 = swd_map_objects.roles[r2].position.y;",
    0xc2cfc: "r1 = swd_map_objects.roles[r2].position.x;",
    0xc2cfe: "r3 = swd_map_objects.roles[r6].position.y;",
    0xc2d00: "r2 = swd_map_objects.roles[r6].position.x;",
    0xc2dd0: "r3 = swd_map_objects.roles[r0].flags;",
    # Restore the saved selectors and resume the selected actor's animation.
    **dict.fromkeys((0xc2b9a, 0xc2ba0, 0xc2bae, 0xc2bb4, 0xc2bb8, 0xc2bba,
                     0xc2bbe, 0xc2e78, 0xc2e7a, 0xc2e7c, 0xc2e80, 0xc2e84,
                     0xc2e86, 0xc2eaa, 0xc2ebc, 0xc2ebe, 0xc307e, 0xc308a), ""),
    0xc2bc0: "swd_map_objects.roles[r3].animation.action_id = r2;",
    0xc2bc2: "r14 = B + 0xc2bc7u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc2bc7u, swd_advance_animation(s, &swd_map_objects.roles[r3].animation));",
    0xc305e: "r5 = r3;",
    0xc3062: "r6 = swd_map_objects.roles[r5].animation.action_id;",
    0xc3064: "r2 = swd_map_objects.roles[r5].actor_id;",
    0xc3066: "r3 = swd_map_objects.roles[r5].animation.file_id;",
    0xc306a: "r5 = swd_map_objects.roles[r5].animation.sequence_id;",
    0xc2e88: "r4 = r3;",
    0xc2e8a: "r3 = swd_map_objects.roles[r4].flags;",
    0xc2e92: "swd_map_objects.roles[r4].flags = r1;",
    0xc2e96: "r3 = swd_map_objects.roles[r4].animation.saved_action_id;",
    0xc2e9c: "if (!fz) { swd_map_objects.roles[r4].animation.action_id = r3; }",
    0xc2e9e: "r3 = swd_map_objects.roles[r4].animation.saved_sequence_id;",
    0xc2ea4: "if (!fz) { swd_map_objects.roles[r4].animation.sequence_id = r3; }",
    0xc2eac: "swd_map_objects.roles[r4].animation.saved_action_id = r3;",
    0xc2eae: "swd_map_objects.roles[r4].animation.saved_sequence_id = r3;",
    0xc2eb0: "r14 = B + 0xc2eb5u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0xc2eb5u, swd_advance_animation(s, &swd_map_objects.roles[r4].animation));",
    0xc2ec2: "r3 = swd_map_objects.roles[r0].flags;",
    0xc2ed0: "r4 = r3;",
    0xc2ed4: "r3 = swd_map_objects.roles[r4].flags;",
    0xc2eda: "swd_map_objects.roles[r4].flags = r3;",
    0xc3086: "r5 = swd_map_objects.roles[r4].animation.action_id;",
    0xc3088: "r3 = swd_map_objects.roles[r4].animation.file_id;",
    0xc308e: "r2 = swd_map_objects.roles[r2].actor_id;",
    0xc3092: "r4 = swd_map_objects.roles[r4].animation.sequence_id;",
}


DIALOGUE_ROLE_INDICES = {
    # Dialogue placement previously recovered the GOT base from sp + 0x1c.
    **dict.fromkeys((0xcb0d0, 0xcb0dc, 0xcb0e6, 0xcb1d2, 0xcb210, 0xcb244,
                     0xcb2b8, 0xcb300, 0xcb304, 0xcb306, 0xcb310, 0xcb314,
                     0xcb32a, 0xcb32c, 0xcb330, 0xcb336, 0xcb3ea, 0xcb3ee,
                     0xcb3f0, 0xcb3f2, 0xcb3f6, 0xcb49e, 0xcb4a2, 0xcb4a6,
                     0xcb4a8, 0xcb4ae, 0xcb5a2, 0xcb5c4, 0xcb5e0, 0xcb682,
                     0xcb6aa, 0xcb6ae, 0xcb6b4, 0xcb6b8, 0xcb6be, 0xcb6f0,
                     0xcb708, 0xcb70c, 0xcb710), ""),
    0xcb318: "r0 = swd_map_objects.roles[r3].animation.sequence_id;",
    0xcb33e: "swd_map_objects.roles[0].position.x = r0;",
    0xcb340: "swd_map_objects.roles[0].position.y = r1;",
    0xcb402: "r6 = r3;",
    0xcb40c: "r2 = swd_map_objects.roles[r6].position.x;",
    0xcb41a: "r6 = swd_map_objects.roles[r6].position.y;",
    0xcb4ba: "r8 = r4;",
    0xcb4c2: "r4 = swd_map_objects.roles[r8].position.x;",
    0xcb4e0: "r2 = swd_map_objects.roles[r8].position.y;",
    0xcb4f6: "r4 = swd_map_objects.roles[r8].animation.sequence_id;",
    0xcb510: "r6 = swd_map_objects.roles[r8].animation.sequence_id;",
    0xcb6c2: "r6 = swd_map_objects.roles[r3].animation.sequence_id;",
    0xcb6d2: "r3 = swd_map_objects.roles[r3].animation.sequence_id;",
    # The sentinel speaker uses the script actor's position rather than a role index.
    0xcb716: "r2 = (uint16_t)swd_map_objects.script_actor.position.x;",
    0xcb718: "r3 = (uint16_t)swd_map_objects.script_actor.position.y;",
}


def port_talk_role_indices(lifted):
    for shard, edits in ((27, TALK_ROLE_INDICES), (29, DIALOGUE_ROLE_INDICES)):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = replace_role_instructions(path.read_text(encoding="utf-8"), edits)
        write_changed(path, source.encode("utf-8"))


def retire_role_address_data(lifted, module, got):
    # These literal loads survived earlier passes because the field access
    # was lowered separately. Their values are dead on each outgoing path.
    dead_loads = {
        21: (0xa0be6,),
        27: (0xbc434, 0xbcc96, 0xbda7e, 0xbe278, 0xbf758, 0xc0524,
             0xc0654, 0xc172a, 0xc2a0e, 0xc2c26),
        28: (0xc62c8,),
        31: (0xd17d2, 0xd1912),
    }
    for shard, pcs in dead_loads.items():
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = replace_role_instructions(path.read_text(encoding="utf-8"), dict.fromkeys(pcs, ""))
        write_changed(path, source.encode("utf-8"))

    record = got[MAP_ROLES_SLOT]
    displacement = (record.offset - SWD_GOT_BASE) & 0xffffffff
    literal_pools = {(address, 4) for address in module.initial if address % 4 == 0
                     and module.initial_word(address) == displacement}
    return literal_pools | {(record.offset, 4), (record.target, record.size)}


def retire_role_dispatch_wrappers(lifted):
    entries = {29: ("ca5dc", "ca6a8"), 30: ("cdca0", "cdd2c")}
    for shard, offsets in entries.items():
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = path.read_text(encoding="utf-8")
        for offset in offsets:
            source = re.sub(rf"^(?:/\* _Z[^\n]+\*/\n)?void swd_f_000{offset}\(rc_state \*s\) {{\n.*?^}}\n\n",
                            "", source, count=1, flags=re.M | re.S)
        write_changed(path, source.encode("utf-8"))

    offsets = "|".join(offset for group in entries.values() for offset in group)
    for filename, pattern in (
        ("swd_decls.h", rf"^void swd_f_000(?:{offsets})\(rc_state \*s\);\n"),
        ("swd_table.c", rf"^  {{0x[0-9a-f]+u, swd_f_000(?:{offsets}), [^\n]+\n"),
    ):
        path = lifted / filename
        source = re.sub(pattern, "", path.read_text(encoding="utf-8"), flags=re.M)
        write_changed(path, source.encode("utf-8"))
