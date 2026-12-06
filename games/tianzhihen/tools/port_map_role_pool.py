"""Keep role pool writeback on a named snapshot of the fields it persists."""

from port_events import replace_instructions
from source_inputs import write_changed


ROUTE_MARKERS = {
    0xafcde: "",
    0xafcf2: "r14 = B + 0xafcf7u;",
    0xafd1c: "r10 = 0;",
    0xafdaa: "",
    0xafdb4: "r14 = B + 0xafdb9u; r0 = swd_read_map_role_action((uint16_t)r1, &r10);",
    0xafdc2: "r3 = r10;",
    0xaff2e: "",
    0xaff30: "r14 = B + 0xaff35u; r0 = 0;",
    0xb1070: "r6 = 0;",
    0xb1072: "r14 = B + 0xb1077u;",
    0xb1084: "",
    0xb1086: "r14 = B + 0xb108bu; r0 = swd_read_map_role_action((uint16_t)r1, &r6);",
    0xb1096: "r2 = r6;",
    0xb10b0: "",
    0xb10b8: "r0 = 0; EXIT(r14);",
}

SCRIPT_ACTION_TEST = {
    0xc11ec: "r6 = r2 * r3 + r6; r9 = LD32(r6 + 0x48u);",
    0xc11f6: "",
    0xc1ec8: "",
    0xc1ece: "r14 = B + 0xc1ed3u;",
    0xc1ed4: "r9 = 0;",
    0xc1ed6: "r14 = B + 0xc1edbu; r0 = swd_read_map_role_action((uint16_t)r1, &r9);",
    0xc2ae2: "",
    0xc2ae4: "r14 = B + 0xc2ae9u; r0 = 0;",
}

STORE = {
    0xcbac4: "sp -= sizeof(role); memcpy(sp, &role, sizeof(role));",
    0xcbad0: "r3 = role->actor_id;",
    0xcbafa: "r2 = role->actor_id;",
    0xcbb08: "r3 = role->animation.file_id;",
    0xcbb0c: "r3 = role->animation.action_id;",
    0xcbb10: "r3 = role->animation.sequence_id;",
    0xcbb14: "r3 = (uint16_t)role->position.x;",
    0xcbb1a: "r3 = (uint16_t)role->position.y;",
    0xcbb20: "r3 = role->dialogue_script;",
    0xcbb24: "r3 = role->movement_script;",
    0xcbb28: "r3 = role->movement_cursor;",
    0xcbb2c: "r3 = role->flags;",
}

WRITEBACK = {
    0xcbc34: "sp -= role_frame_size;",
    0xcbc46: "role = (SwdMapRole*)(sp + 0x28u);",
    **dict.fromkeys((0xcbc36, 0xcbc40, 0xcbc42, 0xcbc52, 0xcbc5a, 0xcbc60, 0xcbc62,
                     0xcbcc8, 0xcbcd0), ""),
    0xcbc64: "*role = swd_map_objects.roles[r11];",
    0xcbc68: "r3 = role->flags;",
    0xcbc70: "r0 = role->actor_id;",
    0xcbc8a: "r3 = role->movement_script;",
    0xcbc94: "r6 = role->movement_cursor;",
    0xcbc9a: "r2 = role->position.x;",
    0xcbca6: "role->position.x = r2;",
    0xcbcae: "r3 = role->position.y;",
    0xcbcb4: "role->position.y = r3;",
    0xcbcbe: "",
    0xcbcc0: "r14 = B + 0xcbcc5u;\n"
             "RC_DIRECT_CALL(B + 0xcbabdu, B + 0xcbcc5u, swd_store_role_in_pool(s, role));",
    0xcbcd8: "sp += role_frame_size;",
    0xcbce4: "r6 = role->dialogue_script;",
    0xcbce8: "r12 = role->movement_script;",
    0xcbd0e: "r1 = (uint16_t)role->animation.file_id;",
    0xcbd12: "r2 = (uint16_t)role->animation.action_id;",
    0xcbd18: "r3 = (uint16_t)role->animation.sequence_id;",
    0xcbd50: "role->position.x = r1;",
    0xcbd52: "role->position.y = r3;",
    0xcbd56: "role->movement_cursor = r6;",
}


def port_map_role_pool(lifted):
    for shard, instructions in ((24, ROUTE_MARKERS), (27, SCRIPT_ACTION_TEST)):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), instructions)
        write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), STORE | WRITEBACK)
    store_marker = "/* _Z14StoreRole2PoolPK5_role */\n"
    store_entry = "void swd_f_000cbabc(rc_state *s) {\n  RC_LOCALS(swd_base);\n  RC_SYNC_IN();\n"
    store_typed = ("static void swd_store_role_in_pool(rc_state *s, const SwdMapRole* role) {\n"
                   "  RC_LOCALS(swd_base);\n  RC_SYNC_IN();\n"
                   "  if (rc_entry_offset(s, B) != 0xcbabcu) memcpy(&role, sp, sizeof(role));\n")
    writeback_entry = "void swd_f_000cbc30(rc_state *s) {\n  RC_LOCALS(swd_base);\n  RC_SYNC_IN();\n"
    if store_marker + store_entry not in source or writeback_entry not in source:
        raise ValueError("Missing map role pool entry")
    source = source.replace(store_marker + store_entry, store_marker + store_typed, 1)
    for pc in ("cbb00", "cbb30"):
        source = source.replace(f"  /*{pc}*/ {{ uint8_t *a_ = sp;",
                                f"  /*{pc}*/ {{ sp += sizeof(role); uint8_t *a_ = sp;", 1)
    source = source.replace("/* _Z12iRolePoolSettttttttttttt */\n",
                            "void swd_f_000cbabc(rc_state *s) {\n  swd_store_role_in_pool(s, NULL);\n}\n\n"
                            "/* _Z12iRolePoolSettttttttttttt */\n", 1)
    source = source.replace(writeback_entry, writeback_entry +
                            "  const size_t role_frame_size = 0x2cu + ((sizeof(SwdMapRole) + 7u) & ~(size_t)7u);\n"
                            "  SwdMapRole* role = (SwdMapRole*)(sp + 0x28u);\n", 1)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_table.c"
    source = path.read_text(encoding="utf-8")
    entry = '  {0x000cbabdu, swd_f_000cbabc, "_Z14StoreRole2PoolPK5_role"},\n'
    if entry not in source:
        raise ValueError("Missing map role pool store dispatch entry")
    write_changed(path, source.replace(entry, "", 1).encode("utf-8"))
