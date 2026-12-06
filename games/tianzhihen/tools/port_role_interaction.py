"""Use native actors for keyboard interaction and automatic direction selection."""

from port_native_role_lifecycle import replace_role_instructions, use_role_indices
from source_inputs import write_changed


AUTO_DIRECTION = {
    0x53028: "sp -= 0xccu + sizeof(role); memcpy(sp + 0xccu, &role, sizeof(role));",
    0x53032: "",
    **dict.fromkeys((0x530d4, 0x5317c, 0x53200), "sp += 0xccu + sizeof(role);"),
}


KEYBOARD_ROLES = {
    **dict.fromkeys((0x53c46, 0x53c4a, 0x53c54, 0x53c5e, 0x53c62, 0x53e06, 0x53e08, 0x53e0c,
                     0x53e1c, 0x53e2a, 0x53e42, 0x53e52, 0x53e72, 0x53ea6, 0x53ea8, 0x53eac,
                     0x53fdc, 0x53fe0, 0x53fe2, 0x53fe8, 0x540e4, 0x540ea, 0x540ee,
                     0x546c4, 0x546c8, 0x546cc, 0x546d0, 0x546d2, 0x546d4, 0x546d8,
                     0x546fa, 0x546fc, 0x5471c, 0x54754, 0x54758, 0x5475a, 0x54774,
                     0x54962, 0x54964, 0x5496a, 0x549a8, 0x549bc, 0x549c0, 0x54a4a,
                     0x54a7a, 0x54a88, 0x54af4, 0x54b1a), ""),
    # r4 is already the main actor index through the keyboard movement path.
    0x53e10: "r9 = r6;",
    0x53e20: "ST32(sp + 0x24u, r9);",
    0x53e22: "r2 = swd_map_objects.roles[r9].dialogue_phase;",
    0x53e80: "r14 = B + 0x53e85u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0x53e85u, swd_advance_animation(s, &swd_map_objects.roles[r4].animation));",
    0x53fe4: "r1 = r2 - 1u; r3 = 0;",
    0x53fec: "r2 = swd_map_objects.roles[r3 + 1u].flags;",
    0x53ff0: "r3 += 1u;",
    0x540f0: "r4 = r3;",
    # The interaction target at sp + 0x54 identifies the other actor's animation.
    0x546e6: "ST32(sp + 0x14u, LD32(sp + 0x54u));",
    0x54728: "r14 = B + 0x5472du;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0x5472du, swd_advance_animation(s, &swd_map_objects.roles[r12].animation));",
    0x5477a: "r14 = B + 0x5477fu;\n"
             "RC_DIRECT_CALL(B + 0x53025u, B + 0x5477fu, swd_choose_map_role_direction(s, &swd_map_objects.roles[r4]));",
    # Original Role + 0x74 is the embedded animation's sequence selection.
    0x547de: "swd_map_objects.roles[r4].animation.sequence_id = r3;",
    0x5483e: "r3 = swd_map_objects.roles[r4].animation.sequence_id;",
    0x54846: "if (fz) { swd_map_objects.roles[r4].animation.sequence_id = r3; }",
    0x54966: "r2 -= 1u; r3 = 0;",
    0x5496e: "r1 = swd_map_objects.roles[r3 + 1u].flags;",
    0x54972: "r3 += 1u;",
    0x54986: "swd_map_objects.roles[r4].animation.sequence_id = r2;",
    0x549f0: "swd_map_objects.roles[r4].animation.sequence_id = r3;",
    0x54a14: "r3 = swd_map_objects.roles[r4].animation.sequence_id;",
    0x54a1c: "if (fz) { swd_map_objects.roles[r4].animation.sequence_id = r3; }",
    0x54a26: "if (fz) { swd_map_objects.roles[r4].animation.sequence_id = r3; }",
    0x54a2c: "swd_map_objects.roles[r4].animation.sequence_id = r3;",
    0x54a64: "r14 = B + 0x54a69u;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0x54a69u, swd_advance_animation(s, &swd_map_objects.roles[r12].animation));",
    0x54a84: "r3 = swd_map_objects.roles[r12].animation.file_id;",
    0x54b06: "r14 = B + 0x54b0bu;\n"
             "RC_DIRECT_CALL(B + 0x51629u, B + 0x54b0bu, swd_advance_animation(s, &swd_map_objects.roles[r9].animation));",
    0x54b1e: "r2 = swd_map_objects.roles[r3].actor_id;",
    0x54b20: "r3 = swd_map_objects.roles[r9].animation.file_id;",
}


def port_auto_direction(source):
    signature = "void swd_f_00053024(rc_state *s) {\n"
    start = source.index(signature)
    end = source.index("\n}\n", start) + 3
    body = replace_role_instructions(source[start:end], AUTO_DIRECTION)
    body = body.replace(signature, "static void swd_choose_map_role_direction(rc_state *s, const SwdMapRole* role) {\n", 1)
    body = body.replace("  RC_SYNC_IN();\n",
                        "  RC_SYNC_IN();\n"
                        "  if (rc_entry_offset(s, B) != 0x53024u) memcpy(&role, sp + 0xccu, sizeof(role));\n", 1)
    body = body.replace("swd_map_role_from_original_address(B, r4)->", "role->")
    wrapper = "\n" + signature + "  swd_choose_map_role_direction(s, NULL);\n}\n"
    return source[:start] + body + wrapper + source[end:]


def port_keyboard_roles(source):
    source = replace_role_instructions(source, KEYBOARD_ROLES)
    start = source.index("void swd_f_00053a50(rc_state *s) {\n")
    end = source.index("\n}\n", start) + 3
    body = source[start:end]
    body = body.replace("swd_map_role_from_original_address(B, r12 - 0x40u)->", "swd_map_objects.roles[r12].")
    body = body.replace("swd_map_role_from_original_address(B, r5 - 0x40u)->", "swd_map_objects.roles[r9].")
    body = body.replace("SwdMapRole* role = swd_map_role_from_original_address(B, r4);", "SwdMapRole* role = &swd_map_objects.roles[r4];")
    body = use_role_indices(body, {0x53a50: ("r1", "r2", "r3", "r4", "r6", "r9")})
    return source[:start] + body + source[end:]


def port_role_interaction(lifted):
    path = lifted / "swd_funcs_007.c"
    source = port_keyboard_roles(port_auto_direction(path.read_text(encoding="utf-8")))
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_table.c"
    source = path.read_text(encoding="utf-8").replace(
        '  {0x00053025u, swd_f_00053024, "_Z13AutoDirectionPK5_rolePiS2_"},\n', "", 1
    )
    write_changed(path, source.encode("utf-8"))
