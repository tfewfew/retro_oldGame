"""Pass native ACTDATA pointers to the animation interpreter."""

import re

from port_events import replace_instructions
from source_inputs import write_changed


FIELDS = {
    (32, 0x00): "file_id",
    (32, 0x04): "previous_file_id",
    (32, 0x08): "action_id",
    (32, 0x0c): "previous_action_id",
    (32, 0x10): "offset_x",
    (32, 0x14): "offset_y",
    (32, 0x18): "draw_flags",
    (32, 0x1c): "saved_file_id",
    (32, 0x20): "saved_action_id",
    (32, 0x2c): "collision_width",
    (32, 0x30): "collision_height",
    (32, 0x34): "sequence_id",
    (32, 0x38): "previous_sequence_id",
    (32, 0x3c): "saved_sequence_id",
    (16, 0x40): "loop_state",
    (16, 0x42): "script_cursor",
    (16, 0x44): "frame_delay",
    (16, 0x46): "default_frame_delay",
    (16, 0x48): "frame_delay_override",
    (16, 0x4a): "frame_file_id",
    (16, 0x4c): "frame_id",
    (32, 0x54): "action_script_offset",
    (16, 0x58): "pending_wave",
    (8, 0x90): "wave",
    (8, 0x91): "state_91",
    (8, 0x92): "ghost",
    (8, 0x95): "finished",
    (8, 0x96): "hold_frame",
    (8, 0x97): "state_97",
}

LOAD = re.compile(r"\b(LDS?(8|16|32))\(\(r4 \+ (0x[\da-f]+)u\)\)")
STORE = re.compile(r"\bST(8|16|32)\(\(r4 \+ (0x[\da-f]+)u\), (r\d+)\)")


def read_field(match):
    op, width, offset = match.groups()
    field = FIELDS.get((int(width), int(offset, 16)))
    if field is None:
        return f"{op}(animation_bytes + {offset}u)"
    if op.startswith("LDS"):
        return f"(uint32_t)(int{width}_t)animation->{field}"
    return f"(uint32_t)animation->{field}"


def write_field(match):
    width, offset, value = match.groups()
    field = FIELDS.get((int(width), int(offset, 16)))
    if field is None:
        return f"ST{width}(animation_bytes + {offset}u, {value})"
    sign = "" if field in ("offset_x", "offset_y") else "u"
    return f"animation->{field} = ({sign}int{width}_t){value}"


ANIMATION_ENTRY = """void swd_f_00051628(rc_state *s) {
  SwdActData* animation = rc_entry_offset(s, swd_base) == 0x51628u
      ? (SwdActData*)(s->memory + s->r[0]) : NULL;
  swd_advance_animation(s, animation);
}

void swd_advance_animation(rc_state *s, SwdActData* animation) {
  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  if (rc_entry_offset(s, B) != 0x51628u) memcpy(&animation, sp + 0xcu, sizeof(animation));
  uint8_t* const animation_bytes = (uint8_t*)animation;
"""

ANIMATION_EDITS = {
    0x5162c: "",
    0x51632: "sp -= 0xcu + sizeof(animation);\nmemcpy(sp + 0xcu, &animation, sizeof(animation));",
    0x51634: "r3 = animation->hold_frame;",
    0x5163c: "r3 = animation->frame_file_id;",
    0x5177e: "r0 = animation->file_id; r3 = animation->previous_file_id;",
    0x518f2: "sp += 0xcu + sizeof(animation);",
    0x51a74: "sp += 0xcu + sizeof(animation);",
}

HEAD_SIGNS = (
    (0xca1a8, 0xca1aa, 0), (0xca1b2, 0xca1b6, 1), (0xca1be, 0xca1c2, 10),
    (0xca1d0, 0xca1d4, 9), (0xca1e2, 0xca1e6, 8), (0xca1f4, 0xca1f8, 7),
    (0xca206, 0xca20a, 6), (0xca218, 0xca21c, 5), (0xca22a, 0xca22e, 4),
    (0xca23c, 0xca240, 3), (0xca24e, 0xca252, 2), (0xca25a, 0xca25e, 11),
)

ROLE_INITIALIZATION = {
    0xcd4c0: "",
    0xcd4c2: "animation->draw_flags = r3;",
    0xcd4c4: "r14 = B + 0xcd4c9u;\n"
             "CALL_WITH_OUTPUT(swd_advance_animation, B + 0x51629u, B + 0xcd4c9u, animation);",
    0xcd4ea: "uint32_t* collision_cell = swd_map_objects.map.collision + r0;",
    0xcd4f6: "r3 = *collision_cell;",
}

ANIMATION_RESET = {
    0xcc00a: "swd_reset_animation_high_part((SwdActData*)(m + r0));",
    **dict.fromkeys((0xcc00e, 0xcc010, 0xcc012, 0xcc014, 0xcc018, 0xcc01c, 0xcc020), ""),
}


def port_role_animation_receiver(lifted):
    path = lifted / "swd_funcs_007.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("void swd_f_00051628(rc_state *s) {\n")
    end = source.index("/* _Z12FreeActIndexv */\n", start)
    body = source[start:end]
    old_entry = "void swd_f_00051628(rc_state *s) {\n  RC_LOCALS(swd_base);\n  RC_SYNC_IN();\n"
    if not body.startswith(old_entry):
        raise ValueError("Unexpected ACTDATA entry")
    body = ANIMATION_ENTRY + body[len(old_entry):]
    body = replace_instructions(body, ANIMATION_EDITS)
    body = LOAD.sub(read_field, body)
    body = STORE.sub(write_field, body)
    body = body.replace("((SwdActData*)(m + r4))->", "animation->")
    if re.search(r"\br4\b.*(?:\+ 0x|animation)|= r4;", body):
        raise ValueError("Unconverted ACTDATA receiver")
    write_changed(path, (source[:start] + body + source[end:]).encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8")
    entry = "void swd_f_00051628(rc_state *s);\n"
    write_changed(path, source.replace(entry, "struct SwdActData;\n" + entry +
                                        "void swd_advance_animation(rc_state *s, struct SwdActData* animation);\n",
                                        1).encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    edits = ANIMATION_RESET | {load: "" for load, _, _ in HEAD_SIGNS}
    for _, call, index in HEAD_SIGNS:
        return_pc = call + 5
        edits[call] = (f"r14 = B + {return_pc:#x}u;\n"
                       f"CALL_WITH_OUTPUT(swd_advance_animation, B + 0x51629u, B + {return_pc:#x}u, "
                       f"&swd_overlay_animations->head_signs[{index}]);")
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_030.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), ROLE_INITIALIZATION)
    write_changed(path, source.encode("utf-8"))
