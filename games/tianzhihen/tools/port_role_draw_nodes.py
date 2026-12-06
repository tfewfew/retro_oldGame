"""Use the native role links throughout the map draw and reflection paths."""

import re

from port_events import replace_instructions
from source_inputs import write_changed


REFLECTION = {
    0xc61aa: "sp -= sizeof(draw_role); r3 = r3 + (B + 0xc61aeu);",
    0xc61e8: "if (draw_role) goto L_c61f0;",
    0xc61ec: "draw_role = draw_role->next;",
    0xc61ee: "if (!draw_role) goto L_c6202;",
    0xc61f0: "r3 = draw_role->flags;",
    0xc61f6: "memcpy(sp, &draw_role, sizeof(draw_role));",
    0xc61f8: "r14 = B + 0xc61fdu;\n"
             "CALL_WITH_OUTPUT(swd_draw_map_role_reflection, B + 0xc60f9u, B + 0xc61fdu, draw_role);",
    0xc61fc: "draw_role = draw_role->next;",
    0xc61fe: "",
    0xc6200: "if (draw_role) { RC_TICK(); goto L_c61f0; }",
}

DRAW = {
    0xc86e8: "sp -= sizeof(draw_role); r9 = 0;",
    0xc8742: "if (draw_role) goto L_c874a;",
    0xc8746: "draw_role = draw_role->next;",
    0xc8748: "if (!draw_role) goto L_c8762;",
    0xc874a: "memcpy(sp, &draw_role, sizeof(draw_role));",
    0xc874c: "r14 = B + 0xc8751u;\n"
             "CALL_WITH_OUTPUT(swd_draw_map_role, B + 0xc8119u, B + 0xc8751u, draw_role);",
    0xc875c: "draw_role = draw_role->next;",
    0xc875e: "",
    0xc8760: "if (draw_role) { RC_TICK(); goto L_c874a; }",
}

DRAW_ROLE_FRAME = {
    0xc811c: "",
    0xc811e: "r3 = role->flags;",
    0xc8120: "sp -= 0x44u + sizeof(role); memcpy(sp + 0x44u, &role, sizeof(role));",
    0xc8136: "sp += 0x44u + sizeof(role);",
    0xc8140: "r6 = role->position.x;",
    0xc8142: "r8 = role->position.y;",
    **dict.fromkeys((0xc8194, 0xc81b0, 0xc8264, 0xc8346), "r3 = role->flags;"),
    0xc8214: "r0 = role->draw_offset_x;",
    0xc822c: "r11 = role->draw_offset_y;",
    0xc82ec: "r12 = role->draw_offset_y;",
    0xc82f4: "r9 = role->draw_offset_x;",
    0xc8364: "r2 = role->flags;",
    0xc848c: "sp += 0x44u + sizeof(role);",
    0xc84d0: "r2 = role->draw_offset_x;",
    0xc84d6: "r14 = role->draw_offset_y;",
    0xc8512: "r2 = role->draw_offset_y;",
    0xc8514: "r14 = role->draw_offset_x;",
    0xc85b8: "r2 = role->position.x;",
    0xc85c4: "r12 = role->position.y;",
    0xc8638: "",
    0xc8650: "r14 = B + 0xc8655u;\n"
             "CALL_WITH_OUTPUT(swd_draw_map_role_shadow, B + 0xc693du, B + 0xc8655u, role);",
    **dict.fromkeys((0xc85f6, 0xc8656, 0xc866c), "r2 = role->position.y;"),
    **dict.fromkeys((0xc85f8, 0xc865a), "r1 = role->position.x;"),
}

REFLECTION_FRAME = {
    0xc60fc: "r4 = swd_map_role_original_address(B, role);",
    0xc60fe: "r3 = role->flags;",
    0xc6100: "sp -= 0xcu + sizeof(role); memcpy(sp + 0xcu, &role, sizeof(role));",
    0xc610e: "sp += 0xcu + sizeof(role);",
    0xc611a: "r2 = role->position.x;",
    0xc6120: "r5 = role->position.y;",
    0xc6130: "r3 = LD32((r4 + 0x40u));",
    0xc6132: "r9 = LD32((r4 + 0x58u));",
    0xc6158: "r1 = role->draw_offset_y;",
    0xc6168: "r14 = role->draw_offset_x;",
    0xc6192: "sp += 0xcu + sizeof(role);",
}

DRAW_OFFSET_WRITES = {
    0xbaff0: "swd_map_role_from_original_address(B, r5)->draw_offset_y = (uint16_t)r0;",
    0xbaff6: "swd_map_role_from_original_address(B, r5)->draw_offset_x = (uint16_t)r2;",
    0xbb308: "swd_map_role_from_original_address(B, r0)->draw_offset_x = (uint16_t)r12;",
    0xbb30c: "swd_map_role_from_original_address(B, r0)->draw_offset_y = (uint16_t)r2;",
    0xbb8a4: "swd_map_role_from_original_address(B, r4)->draw_offset_x = (uint16_t)r2;",
    0xbb8ae: "swd_map_role_from_original_address(B, r4)->draw_offset_y = (uint16_t)r2;",
}

NODE_ENTRIES = """void swd_f_000cdca0(rc_state *s) {
  RC_TICK();
  SwdMapRole* role = swd_map_role_from_original_address(swd_base, s->r[0]);
  swd_insert_map_role_draw_node(role, s->r[1]);
  rc_return(s);
}

/* _Z11DelRoleNodeP5_rolei */
void swd_f_000cdd2c(rc_state *s) {
  RC_TICK();
  SwdMapRole* role = swd_map_role_from_original_address(swd_base, s->r[0]);
  swd_remove_map_role_draw_node(role, s->r[1]);
  rc_return(s);
}

"""


def port_refresh_role_draw_node(lifted):
    # The generated callers discard the detached role. Keep the native return
    # value at the draw-list API and remove its original-address dispatch entry.
    call = re.compile(r"(r14 = B \+ 0x[0-9a-f]+u;) CALL\(swd_f_000cdd90, B \+ 0xcdd91u, B \+ 0x[0-9a-f]+u\);")
    for shard, expected in ((19, 2), (20, 1), (27, 9), (29, 3), (30, 2)):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source, count = call.subn(
            r"\1 RC_TICK(); swd_refresh_map_role_draw_node(r0, r1, (int32_t)r2, r3); r0 = 0;",
            path.read_text(encoding="utf-8"),
        )
        if count != expected:
            raise ValueError(f"Expected {expected} draw-node refresh calls in {path.name}, found {count}")
        write_changed(path, source.encode("utf-8"))

    for filename, entry in (
        ("swd_decls.h", "void swd_f_000cdd90(rc_state *s);\n"),
        ("swd_table.c", '  {0x000cdd91u, swd_f_000cdd90, "_Z23RefreshRoleNodePositioniiii"},\n'),
    ):
        path = lifted / filename
        source = path.read_text(encoding="utf-8").replace(entry, "", 1)
        write_changed(path, source.encode("utf-8"))


def port_traversal(source, entry, epilogues):
    start = f"void swd_f_000{entry:x}(rc_state *s) {{\n  RC_LOCALS(swd_base);\n  RC_SYNC_IN();\n"
    declaration = ("  SwdMapRole* draw_role = NULL;\n"
                   f"  if (rc_entry_offset(s, B) != {entry:#x}u) memcpy(&draw_role, sp, sizeof(draw_role));\n")
    if start not in source:
        raise ValueError(f"Missing map role traversal {entry:#x}")
    source = source.replace(start, start + declaration, 1)
    bucket = "  r4 = bucket ? swd_game_offset(*bucket) : 0;\n"
    if source.count(bucket) != 1:
        raise ValueError(f"Unexpected native row bucket scope in {entry:#x}")
    source = source.replace(bucket, "  draw_role = bucket ? *bucket : NULL;\n", 1)
    for pc in epilogues:
        prefix = f"  /*{pc:x}*/ {{ uint8_t *a_ = sp;"
        if prefix not in source:
            raise ValueError(f"Missing role traversal epilogue at {pc:#x}")
        source = source.replace(prefix, f"  /*{pc:x}*/ {{ sp += sizeof(draw_role); uint8_t *a_ = sp;", 1)
    return source


def port_draw_role_receiver(source):
    start = source.index("void swd_f_000c8118(rc_state *s) {\n")
    tick = source.index("  RC_TICK();\n", start)
    typed_entry = """void swd_f_000c8118(rc_state *s) {
  swd_draw_map_role(s, NULL);
}

void swd_draw_map_role(rc_state *s, SwdMapRole* role) {
  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  if (rc_entry_offset(s, B) != 0xc8118u) memcpy(&role, sp + 0x44u, sizeof(role));
  SwdActData* sign;
"""
    source = source[:start] + typed_entry + source[tick:]
    return replace_instructions(source, DRAW_ROLE_FRAME)


def port_reflection_receiver(source):
    start = source.index("void swd_f_000c60f8(rc_state *s) {\n")
    tick = source.index("  RC_TICK();\n", start)
    typed_entry = """static void swd_draw_map_role_reflection(rc_state *s, const SwdMapRole* role) {
  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  if (rc_entry_offset(s, B) != 0xc60f8u) memcpy(&role, sp + 0xcu, sizeof(role));
"""
    wrapper = """void swd_f_000c60f8(rc_state *s) {
  swd_draw_map_role_reflection(s, NULL);
}

"""
    source = source[:start] + typed_entry + source[tick:]
    end = source.index("/* _Z11MirrorPaintv */\n", start)
    source = source[:end] + wrapper + source[end:]
    return replace_instructions(source, REFLECTION_FRAME)


def port_role_draw_nodes(lifted):
    path = lifted / "swd_funcs_026.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), DRAW_OFFSET_WRITES)
    write_changed(path, source.encode("utf-8"))

    for shard, edits, entry, epilogues in (
        (28, REFLECTION, 0xc61a4, (0xc620a, 0xc620e)),
        (29, DRAW, 0xc86e4, (0xc8774,)),
    ):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        source = port_traversal(source, entry, epilogues)
        if shard == 29:
            source = port_draw_role_receiver(source)
        else:
            source = port_reflection_receiver(source)
        write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_030.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("void swd_f_000cdca0(rc_state *s) {\n")
    end = source.index("/* _Z10AddCompanyj */\n", start)
    write_changed(path, (source[:start] + NODE_ENTRIES + source[end:]).encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8")
    entry = "void swd_f_000c8118(rc_state *s);\n"
    source = source.replace(entry, "struct SwdMapRole;\n" + entry +
                            "void swd_draw_map_role(rc_state *s, struct SwdMapRole* role);\n"
                            "void swd_draw_map_role_shadow(rc_state *s, const struct SwdMapRole* role);\n", 1)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_table.c"
    source = path.read_text(encoding="utf-8")
    for entry in ('  {0x000c8119u, swd_f_000c8118, "_Z11DrawOneRoleP5_role"},\n',
                  '  {0x000c60f9u, swd_f_000c60f8, "_Z14DrawMirrorRoleP5_role"},\n',
                  '  {0x000c693du, swd_f_000c693c, "_Z14DrawRoleShadowP5_roleP10tagMEMLISTiiiii"},\n',
                  '  {0x000cde17u, swd_f_000cdd90, 0},\n',
                  '  {0x000cde37u, swd_f_000cdd90, 0},\n'):
        if entry not in source:
            raise ValueError(f"Missing obsolete draw entry {entry.strip()}")
        source = source.replace(entry, "", 1)
    write_changed(path, source.encode("utf-8"))
