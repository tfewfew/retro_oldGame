"""Give map role audio its own native fields through initialization and playback."""

from port_events import replace_instructions
from source_inputs import write_changed


SOUND = {
    0xc5f3c: "",
    0xc5f40: "sp -= 0x24u + sizeof(role); memcpy(sp + 0x24u, &role, sizeof(role));",
    **dict.fromkeys((0xc5f44, 0xc5f46, 0xc5f4e, 0xc5f52, 0xc5f54, 0xc5f58,
                     0xc601e, 0xc6020, 0xc6036, 0xc607c, 0xc608a, 0xc6092), ""),
    0xc5f4a: "r2 = role->position.y;",
    0xc5f50: "r0 = role->position.x;",
    0xc5f5c: "r7 = swd_map_objects.roles[r3].position.y;",
    0xc5f5e: "r3 = swd_map_objects.roles[r3].position.x;",
    0xc5f84: "r3 = (uint32_t)role->sound.frames_until_restart | ((uint32_t)role->sound.repeat_interval << 16);",
    **dict.fromkeys((0xc5fa8, 0xc5fbe, 0xc5fde), "r3 = role->flags;"),
    **{pc: f"r{register} = role->sound.effect_id;"
       for pc, register in ((0xc5fb6, 1), (0xc6004, 2), (0xc6078, 1), (0xc6090, 1), (0xc60bc, 2))},
    0xc5fc6: "sp += 0x24u + sizeof(role);",
    0xc5fd2: "role->sound.frames_until_restart = (uint16_t)r3;\n"
             "role->sound.repeat_interval = (uint16_t)(r3 >> 16);",
    0xc5fd6: "r0 = role->actor_id;",
    0xc5fec: "r2 = role->sound.repeat_interval;",
    0xc5ff2: "role->sound.frames_until_restart = (uint16_t)r2;",
    0xc6048: "r2 = swd_map_objects.roles[r0].position.y;",
    0xc604c: "r5 = role->position.y;",
    0xc608e: "r2 = role->position.x;",
    0xc6096: "r3 = swd_map_objects.roles[r3].position.x;",
    0xc60aa: "sp += 0x24u + sizeof(role);",
}

DRAW = {
    0xc8750: "r3 = draw_role->sound.effect_id;",
    0xc8756: "",
    0xc8758: "r14 = B + 0xc875du;\n"
             "CALL_WITH_OUTPUT(swd_play_map_role_sound, B + 0xc5f39u, B + 0xc875du, draw_role);",
}

MAP_LOAD = {
    0xce5b4: "r14 = B + 0xce5b9u;\n"
             "SwdMapRole* role = swd_map_role_from_original_address(B, r0);\n"
             "r0 = role ? swd_load_map_role_sound(&role->sound, role->actor_id) : 0;",
}


def port_role_sound(lifted):
    path = lifted / "swd_funcs_028.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), SOUND)
    entry = "void swd_f_000c5f38(rc_state *s) {\n  RC_LOCALS(swd_base);\n  RC_SYNC_IN();\n"
    source = source.replace(entry, """void swd_f_000c5f38(rc_state *s) {
  swd_play_map_role_sound(s, NULL);
}

void swd_play_map_role_sound(rc_state *s, SwdMapRole* role) {
  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  if (rc_entry_offset(s, B) != 0xc5f38u) memcpy(&role, sp + 0x24u, sizeof(role));
""", 1)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), DRAW)
    start = source.index("/* _Z14GetRoleSoundIDP5_role */\n")
    end = source.index("/* _Z15CenterMainActorv */\n", start)
    write_changed(path, (source[:start] + source[end:]).encode("utf-8"))

    path = lifted / "swd_funcs_030.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), MAP_LOAD)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8")
    entry = "void swd_f_000c5f38(rc_state *s);\n"
    source = source.replace("struct SwdMapRole;\n", "", 1)
    source = source.replace(entry, "struct SwdMapRole;\n" + entry +
                            "void swd_play_map_role_sound(rc_state *s, struct SwdMapRole* role);\n", 1)
    source = source.replace("void swd_f_000cb984(rc_state *s);\n", "", 1)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_table.c"
    source = path.read_text(encoding="utf-8")
    for entry in ('  {0x000c5f39u, swd_f_000c5f38, "_Z12PlaySoundObjP5_role"},\n',
                  '  {0x000cb985u, swd_f_000cb984, "_Z14GetRoleSoundIDP5_role"},\n'):
        if entry not in source:
            raise ValueError(f"Missing obsolete map role audio entry {entry.strip()}")
        source = source.replace(entry, "", 1)
    write_changed(path, source.encode("utf-8"))
