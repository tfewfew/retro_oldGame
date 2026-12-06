"""Access map collision cells with native pointers and name the animation footprint."""

from port_events import replace_instructions
from source_inputs import write_changed


ANIMATION_FOOTPRINT = {
    **{pc: "((SwdActData*)(m + r4))->collision_width = r3;"
       for pc in (0x51674, 0x5170e, 0x517a6, 0x51b18)},
    **{pc: "((SwdActData*)(m + r4))->collision_height = r3;"
       for pc in (0x51676, 0x51710, 0x517a8, 0x51b1e)},
}

COLLISION_CELLS = {
    0xca5f4: "collision = (uint32_t*)(m + LD32(r0 + 0xcu));",
    0xca5fe: "r1 = *collision;",
    0xca60e: "*collision = r1;",
    0xca63e: "column = 0;",
    0xca64a: "",
    0xca650: "if ((!fz && fn == fv)) { r1 = collision[row_offset + column]; }",
    0xca656: "if ((!fz && fn == fv)) { collision[row_offset + column] = r1; }",
    0xca65a: "if ((!fz && fn == fv)) { r1 = swd_map_objects.map.width; }\n++column;",
    0xca662: "row_offset += r1;",
    0xca676: "r2 = collision[r3];",
    0xca67c: "collision[r3] = r2;",
    0xca694: "r3 = collision[1];",
    0xca698: "collision[1] = r3;",
    0xca6e0: "collision = (uint32_t*)(m + LD32(r0 + 0xcu));",
    0xca6ee: "r1 = *collision;",
    0xca6f6: "*collision = r1;",
    0xca726: "column = 0;",
    0xca732: "",
    0xca738: "if ((!fz && fn == fv)) { r1 = collision[row_offset + column]; }",
    0xca73e: "if ((!fz && fn == fv)) { collision[row_offset + column] = r1; }",
    0xca742: "if ((!fz && fn == fv)) { r1 = swd_map_objects.map.width; }\n++column;",
    0xca74a: "row_offset += r1;",
    0xca75e: "r2 = collision[r3];",
    0xca764: "collision[r3] = r2;",
    0xca77c: "r3 = collision[1];",
    0xca780: "collision[1] = r3;",
}

COLLISION_ROLE_WRITES = {
    19: {0x97f90: ("r4", "swd_map_objects.map.collision + (int32_t)(r3 - r1) / 4")},
    20: {0x98b22: ("r5", "swd_map_objects.map.collision + (int32_t)(r3 - r2) / 4")},
    26: {
        0xbb01c: ("r5", "(uint32_t*)swd_game_pointer(m, r11)"),
        0xbb8fc: ("r4", "(uint32_t*)swd_game_pointer(m, r2)"),
        0xbb990: ("r4", "NULL"),
    },
    27: {
        0xbc6bc: ("r5", "swd_map_objects.map.collision + (int32_t)(r3 - r1) / 4"),
        0xbc71c: ("r5", "swd_map_objects.map.collision + (int32_t)r2"),
        0xbc774: ("r5", "swd_map_objects.map.collision + (int32_t)(r3 - r4) / 4"),
        0xbc8e8: ("r5", "swd_map_objects.map.collision + (int32_t)r2"),
    },
    29: {
        0xc9cd2: ("r8", "(uint32_t*)swd_game_pointer(m, r2)"),
        0xc9f62: ("r5", "(uint32_t*)swd_game_pointer(m, r3)"),
        0xc9ff4: ("r0", "(uint32_t*)swd_game_pointer(m, r3)"),
    },
}

COLLISION_ROLE_READS = {
    7: {
        0x540f4: "uint32_t* collision_cell = swd_map_objects.roles[r3].collision_cell;",
        0x540f6: "r9 = (uint8_t)*collision_cell;",
    },
    29: {
        0xc9cf6: "uint32_t* role_cell = swd_map_role_from_original_address(B, r8)->collision_cell;",
        0xc9d06: "r3 = *role_cell;",
        0xc9f7e: "uint32_t* companion_cell = swd_map_role_from_original_address(B, r5)->collision_cell;",
        0xc9f8a: "r3 = *companion_cell;",
        0xca060: "uint32_t* previous_cell = swd_map_role_from_original_address(B, r5)->collision_cell;",
        0xca06c: "r2 = *previous_cell;",
    },
}

# These readers feed the remaining collision routines that use arena indices.
COLLISION_OFFSET_READS = {
    7: {
        0x53044: ("r0", "r4"),
        0x535f0: ("r2", "r10"), 0x53656: ("r3", "r10"), 0x536c8: ("r3", "r10"),
        0x53714: ("r3", "r10"), 0x53762: ("r2", "r10"), 0x537b2: ("r2", "r10"),
        0x53810: ("r1", "r10"), 0x5387a: ("r3", "r10"), 0x538de: ("r2", "r10"),
        0x5392c: ("r1", "r10"), 0x539c2: ("r2", "r10"),
    },
    19: {0x97a78: ("r0", "r3"), 0x97c2e: ("r0", "r4")},
    20: {0x9898a: ("r0", "r5")},
    27: {0xbcae2: ("r0", "r8")},
    29: {0xc9cca: ("r0", "r8"), 0xc9d34: ("r0", "r8"), 0xc9f56: ("r3", "r5"), 0xc9fee: ("r3", "r0")},
}


def port_map_role_collision_fields(lifted):
    shards = COLLISION_ROLE_WRITES.keys() | COLLISION_ROLE_READS.keys() | COLLISION_OFFSET_READS.keys()
    for shard in sorted(shards):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        edits = dict(COLLISION_ROLE_READS.get(shard, {}))
        for pc, (role, pointer) in COLLISION_ROLE_WRITES.get(shard, {}).items():
            edits[pc] = f"swd_map_role_from_original_address(B, {role})->collision_cell = {pointer};"
        for pc, (target, role) in COLLISION_OFFSET_READS.get(shard, {}).items():
            edits[pc] = f"{target} = swd_game_offset(swd_map_role_from_original_address(B, {role})->collision_cell);"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if shard == 7:
            source = source.replace("uint32_t offset = LD32(r4 + 0xcu)",
                                    "uint32_t offset = swd_game_offset(\n"
                                    "            swd_map_role_from_original_address(B, r4)->collision_cell)", 1)
        write_changed(path, source.encode("utf-8"))


COLLISION_RECEIVERS = {
    0xca5e2: "r12 = role->animation.collision_width;",
    0xca5f4: "",
    0xca5f6: "r6 = role->actor_id;",
    0xca5fa: "r2 = role->animation.collision_height;",
    0xca608: "r4 = role->position.y;",
    0xca632: "r3 = role->position.x;",
    0xca6ae: "r2 = role->flags;",
    0xca6bc: "r5 = role->actor_id;",
    0xca6dc: "r2 = role->animation.collision_height;",
    0xca6e0: "",
    0xca6ea: "r12 = role->animation.collision_width;",
    0xca6f0: "r4 = role->position.y;",
    0xca71a: "r3 = role->position.x;",
}

COLLISION_ENTRY_NAMES = {
    0xca5dc: "swd_clear_map_role_attributes",
    0xca6a8: "swd_set_map_role_attributes",
}


# The ring scan keeps signed byte displacements from its native origin. The
# working rows in its private frame still use the existing stack accesses.
COLLISION_RING = {
    0xcaa5e: "",
    0xcaa7c: "",
    0xcaa80: "",
    0xcaaa2: "r7 = r3 << 2;",
    0xcaaa8: "r9 = r2;",
    0xcaac0: "r5 = collision[(int32_t)r0 / 4]; r0 += 4u;",
    0xcaac6: "r6 = collision[(int32_t)r7 / 4]; r7 += 4u;",
    0xcac1a: "",
    0xcac20: "r0 = r6 << 2;",
    0xcac44: "r2 = collision[(int32_t)r9 / 4];",
    0xcac4a: "r6 = collision[(int32_t)r0 / 4];",
    0xcadc6: "r4 = collision[(int32_t)(r3 << 2) / 4];",
    0xcadca: "r2 = collision[(int32_t)r2 / 4];",
    0xcadce: "r5 = collision[(int32_t)(r9 + 4u) / 4];",
    0xcadd6: "r1 = collision[(int32_t)(r9 + 8u) / 4];",
    0xcadde: "r6 = collision[(int32_t)(r7 + 4u) / 4];",
    0xcade4: "r3 = collision[(int32_t)(r7 + 8u) / 4];",
    0xcae34: "",
    0xcae3a: "r6 = collision[(int32_t)(r6 << 2) / 4];",
    0xcae46: "r5 = collision[(int32_t)r8 / 4];",
    0xcae58: "r9 = collision[(int32_t)(r9 + (r5 << 2)) / 4];",
    0xcae68: "r5 = collision[(int32_t)(r7 + (r5 << 2)) / 4];",
    0xcae76: "r12 = collision[(int32_t)(r0 + (r5 << 2)) / 4];",
    0xcae84: "r0 = collision[(int32_t)(r8 + (r0 << 2)) / 4];",
    0xcaefc: "r0 = collision[(int32_t)(r7 + 12u) / 4];",
    0xcaf08: "r2 = collision[(int32_t)(r9 + 12u) / 4];",
    0xcaf86: "r7 = collision[(int32_t)(r3 + (r8 << 2)) / 4];",
    0xcafc4: "r0 = collision[(int32_t)(r7 + (r4 << 2)) / 4];",
}

COLLISION_RING_CALLS = {
    7: ((0x53044, 0x5304a, 0x5304f, "r4"),),
    19: ((0x97a78, 0x97a88, 0x97a8d, "r3"), (0x97c2e, 0x97c30, 0x97c35, "r4")),
    20: ((0x9898a, 0x9898c, 0x98991, "r5"),),
    27: ((0xbcae2, 0xbcae6, 0xbcaeb, "r8"),),
    29: ((0xc9d34, 0xc9d44, 0xc9d49, "r8"),),
}


def port_collision_ring(lifted):
    for shard, calls in COLLISION_RING_CALLS.items():
        path = lifted / f"swd_funcs_{shard:03d}.c"
        edits = dict(COLLISION_RING) if shard == 29 else {}
        for load, call, resume, role in calls:
            edits[load] = f"const uint32_t* ring_origin = swd_map_role_from_original_address(B, {role})->collision_cell;"
            edits[call] = (
                f"r14 = B + {resume:#x}u; RC_DIRECT_CALL(B + 0xcaa55u, B + {resume:#x}u,\n"
                "    swd_check_map_role_collision_ring(s, ring_origin));"
            )
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if shard == 29:
            source = source.replace(
                "void swd_f_000caa54(rc_state *s) {\n",
                "void swd_check_map_role_collision_ring(rc_state *s, const uint32_t* collision) {\n",
                1,
            ).replace(
                "  if (rc_entry_offset(s, B) != 0xcaa54u) switch (rc_entry_offset(s, B)) {\n"
                "    case 0xcaa6eu: goto L_caa6e;\n"
                "    default: rc_bad_entry(s); return;\n"
                "  }\n",
                "",
                1,
            )
        write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8").replace(
        "void swd_f_000caa54(rc_state *s);\n",
        "void swd_check_map_role_collision_ring(rc_state *s, const uint32_t* collision);\n",
        1,
    )
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_table.c"
    source = path.read_text(encoding="utf-8").replace(
        '  {0x000caa55u, swd_f_000caa54, "_Z16TakeNoncrossRingPjiij"},\n'
        "  {0x000caa6fu, swd_f_000caa54, 0},\n",
        "",
        1,
    )
    write_changed(path, source.encode("utf-8"))


def add_typed_collision_entries(source):
    for entry, name in COLLISION_ENTRY_NAMES.items():
        signature = f"void swd_f_{entry:08x}(rc_state *s) {{\n"
        start = source.index(signature)
        next_function = source.index("\n}\n", start) + len("\n}\n")
        receiver = f"void {name}(rc_state *s, const SwdMapRole* role) {{\n"
        wrapper = (f"\n{signature}"
                   f"  {name}(s, swd_map_role_from_original_address(swd_base, s->r[0]));\n"
                   "}\n")
        body = source[start:next_function].replace(signature, receiver, 1)
        body = body.replace("  uint32_t* collision;\n", "", 1)
        body = body.replace("  RC_TICK();\n", "  RC_TICK();\n"
                            "  uint32_t* collision = role ? role->collision_cell : NULL;\n"
                            "  if (!collision) { rc_return(s); return; }\n", 1)
        source = source[:start] + body + wrapper + source[next_function:]
    return source


def port_map_role_collision_receivers(lifted):
    path = lifted / "swd_funcs_029.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), COLLISION_RECEIVERS)
    write_changed(path, add_typed_collision_entries(source).encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8")
    declarations = "struct SwdMapRole;\n" + "".join(
        f"void {name}(rc_state *s, const struct SwdMapRole* role);\n"
        for name in COLLISION_ENTRY_NAMES.values()
    )
    anchor = "void swd_f_000ca5dc(rc_state *s);\n"
    write_changed(path, source.replace(anchor, declarations + anchor, 1).encode("utf-8"))


def port_map_role_collision(lifted):
    for shard, edits in ((7, ANIMATION_FOOTPRINT), (29, COLLISION_CELLS)):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if shard == 29:
            for entry in ("ca5dc", "ca6a8"):
                signature = f"void swd_f_000{entry}(rc_state *s) {{\n"
                source = source.replace(signature, signature + "  uint32_t* collision;\n"
                                        "  size_t row_offset = 0;\n  size_t column;\n", 1)
        write_changed(path, source.encode("utf-8"))
