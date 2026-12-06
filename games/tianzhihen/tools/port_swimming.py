"""Move swimming state, actors and animation ownership to native records."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


SWIMMING_BINDINGS = {
    0xe0418: ("pSwim", "swd_swimming", 4, (
        (0x9dff0, 0x9df64), (0x9e01c, 0x9dffc), (0x9e0b8, 0x9e028),
        (0x9e2bc, 0x9e14c), (0x9e4a8, 0x9e3aa), (0x9e6fc, 0x9e6ec), (0x9ec48, 0x9ec0e),
        *((pc, SWD_GOT_BASE) for pc in (0x9e58c, 0x9e640, 0x9e994, 0x9ebfc)),
    )),
}

SWIMMING_ACCESSES = (
    ('pointer', 'swd_swimming',
     (0x9df64, 0x9df74, 0x9df7c, 0x9df8e, 0x9df96, 0x9dfa8, 0x9dfb0, 0x9dfce, 0x9dfd8, 0x9dffc, 0x9e028,
      0x9e07e, 0x9e096, 0x9e158, 0x9e17e, 0x9e192, 0x9e1cc, 0x9e1da, 0x9e1ec, 0x9e21e, 0x9e228, 0x9e23a,
      0x9e26c, 0x9e276, 0x9e288, 0x9e3b6, 0x9e472, 0x9e4be, 0x9e4de, 0x9e570, 0x9e5f2, 0x9e60e, 0x9e6f0,
      0x9e71e, 0x9e742, 0x9e74a, 0x9e756, 0x9e7d0, 0x9e7dc, 0x9e7ee, 0x9e808, 0x9e816, 0x9e824, 0x9e83c,
      0x9e850, 0x9e866, 0x9e874, 0x9e882, 0x9e89a, 0x9e8ae, 0x9e8c4, 0x9e8d2, 0x9e8e0, 0x9e8fa, 0x9e908,
      0x9e922, 0x9e936, 0x9e942, 0x9e9be, 0x9e9d6, 0x9e9f0, 0x9ea38, 0x9ea46, 0x9ea52, 0x9ea62, 0x9ea76,
      0x9ea80, 0x9eac4, 0x9ead2, 0x9eaf0, 0x9eb08, 0x9eb42, 0x9eb68, 0x9eb72, 0x9eb98, 0x9ebb8, 0x9ebe4,
      0x9ec0e, 0x9ec2c, 0x9ec44)),
    ('pointer', 'swd_swimming->player',
     (0x9df6a, 0x9df76, 0x9e26e, 0x9e278, 0x9e28e, 0x9e3c4, 0x9e4e8, 0x9e6f2, 0x9e7ea, 0x9e7f2, 0x9e7f8,
      0x9e7fc, 0x9e800, 0x9e80e, 0x9e81e, 0x9e828, 0x9e830, 0x9e976, 0x9ea2e, 0x9ea40, 0x9ea48, 0x9ea54,
      0x9ea64, 0x9eae8, 0x9eb48)),
    ('pointer', 'swd_swimming->player->animation',
     (0x9df6e, 0x9e270, 0x9e27a, 0x9e29a, 0x9e810, 0x9e820, 0x9e82c, 0x9e834)),
    ('actor', 'swd_swimming->player', (0x9df82, 0x9e7e4)),
    ('pointer', 'swd_swimming->first_companion',
     (0x9df84, 0x9df90, 0x9e1d0, 0x9e1dc, 0x9e1ee, 0x9e84c, 0x9e852, 0x9e856, 0x9e85a, 0x9e85e, 0x9e86c,
      0x9e87c, 0x9e886, 0x9e88e, 0x9ea66)),
    ('pointer', 'swd_swimming->first_companion->animation',
     (0x9df88, 0x9e1d4, 0x9e1de, 0x9e1fa, 0x9e86e, 0x9e87e, 0x9e88a, 0x9e892)),
    ('actor', 'swd_swimming->first_companion', (0x9df9c, 0x9e846)),
    ('pointer', 'swd_swimming->second_companion',
     (0x9df9e, 0x9dfaa, 0x9e220, 0x9e22a, 0x9e23c, 0x9e8aa, 0x9e8b0, 0x9e8b4, 0x9e8b8, 0x9e8bc, 0x9e8ca,
      0x9e8da, 0x9e8e2, 0x9e8ea, 0x9ea78, 0x9eb6a)),
    ('pointer', 'swd_swimming->second_companion->animation',
     (0x9dfa2, 0x9e222, 0x9e22c, 0x9e248, 0x9e8cc, 0x9e8dc, 0x9e8e6, 0x9e8ec)),
    ('actor', 'swd_swimming->second_companion', (0x9dfb6, 0x9e8a4)),
    ('word', 'swd_swimming->stamina', (0x9e080, 0x9e0a8, 0x9e482, 0x9e5f4, 0x9e5fe, 0x9e610, 0x9e61a, 0x9e966)),
    ('word', 'swd_swimming->flags',
     (0x9e09a, 0x9e0a2, 0x9e4e0, 0x9e57c, 0x9e582, 0x9e764, 0x9e9c2, 0x9eb52, 0x9eb5c, 0x9ec2e)),
    ('word', 'swd_swimming->flash_frames', (0x9e09c, 0x9e572, 0x9e576, 0x9eb56)),
    ('word', 'swd_swimming->first_companion->animation->frame_id', (0x9e1e0,)),
    ('word', 'swd_swimming->first_companion->animation->frame_file_id', (0x9e1e4,)),
    ('word', 'swd_swimming->first_companion->y', (0x9e1f0, 0x9e854)),
    ('word', 'swd_swimming->first_companion->x', (0x9e1fe, 0x9e84e, 0x9ea6a, 0x9ea74, 0x9eb66)),
    ('word', 'swd_swimming->first_companion->animation->offset_y', (0x9e200,)),
    ('word', 'swd_swimming->first_companion->animation->offset_x', (0x9e202,)),
    ('word', 'swd_swimming->second_companion->animation->frame_id', (0x9e22e,)),
    ('word', 'swd_swimming->second_companion->animation->frame_file_id', (0x9e232,)),
    ('word', 'swd_swimming->second_companion->y', (0x9e23e, 0x9e8b2)),
    ('word', 'swd_swimming->second_companion->x', (0x9e24c, 0x9e8ac, 0x9ea7a, 0x9ea7e, 0x9eb6c, 0x9eb70)),
    ('word', 'swd_swimming->second_companion->animation->offset_y', (0x9e24e,)),
    ('word', 'swd_swimming->second_companion->animation->offset_x', (0x9e250,)),
    ('word', 'swd_swimming->player->animation->frame_id', (0x9e27c,)),
    ('word', 'swd_swimming->player->animation->frame_file_id', (0x9e280,)),
    ('word', 'swd_swimming->player->y',
     (0x9e290, 0x9e3c6, 0x9e4ee, 0x9e6f4, 0x9e7f6, 0x9e97c, 0x9ea56, 0x9ea5c, 0x9eb4a)),
    ('word', 'swd_swimming->player->x', (0x9e29e, 0x9e7ec, 0x9ea4a, 0x9ea50, 0x9ea68)),
    ('word', 'swd_swimming->player->animation->offset_y', (0x9e2a0,)),
    ('word', 'swd_swimming->player->animation->offset_x', (0x9e2a2,)),
    ('word', 'swd_swimming->water_x', (0x9e4ea, 0x9e760, 0x9ea2a, 0x9ea32)),
    ('word', 'swd_swimming->water_y', (0x9e4ec, 0x9e762, 0x9ea1a, 0x9ea28)),
    ('word', '((SwdSwimActor*)(m + r0))->velocity_x', (0x9e5a6, 0x9e5b8, 0x9e5d0, 0x9e626)),
    ('word', '((SwdSwimActor*)(m + r0))->velocity_y', (0x9e5ba, 0x9e5c8, 0x9e5ea, 0x9e62c, 0x9e638)),
    ('word', '((SwdSwimActor*)(m + r1))->y', (0x9e648, 0x9e6b6)),
    ('word', '((SwdSwimActor*)(m + r0))->y', (0x9e64c,)),
    ('word', '((SwdSwimActor*)(m + r4))->x', (0x9e64e, 0x9e68a, 0x9e6b4)),
    ('word', '((SwdSwimActor*)(m + r1))->x', (0x9e656, 0x9e690)),
    ('word', '((SwdSwimActor*)(m + r4))->y', (0x9e692, 0x9e6c6)),
    ('word', 'swd_swimming->score', (0x9e744,)),
    ('word', 'swd_swimming->current_x', (0x9e74e, 0x9e9d8, 0x9e9e4, 0x9ea16, 0x9eaa2, 0x9eb7c, 0x9eb82)),
    ('word', 'swd_swimming->current_y', (0x9e75e, 0x9e9f2, 0x9e9fe, 0x9ea06, 0x9ea14, 0x9eaa6)),
    ('word', 'swd_swimming->player->velocity_x', (0x9e7fa, 0x9ea4c)),
    ('word', 'swd_swimming->player->velocity_y', (0x9e7fe, 0x9ea58)),
    ('animation', 'swd_swimming->player->animation', (0x9e80a,)),
    ('word', 'swd_swimming->player->animation->file_id', (0x9e822,)),
    ('word', 'swd_swimming->player->animation->action_id', (0x9e82e,)),
    ('word', 'swd_swimming->player->animation->sequence_id', (0x9e836,)),
    ('word', 'swd_swimming->first_companion->velocity_x', (0x9e858,)),
    ('word', 'swd_swimming->first_companion->velocity_y', (0x9e85c,)),
    ('animation', 'swd_swimming->first_companion->animation', (0x9e868,)),
    ('word', 'swd_swimming->first_companion->animation->file_id', (0x9e880,)),
    ('word', 'swd_swimming->first_companion->animation->action_id', (0x9e88c,)),
    ('word', 'swd_swimming->first_companion->animation->sequence_id', (0x9e894,)),
    ('word', 'swd_swimming->second_companion->velocity_x', (0x9e8b6,)),
    ('word', 'swd_swimming->second_companion->velocity_y', (0x9e8ba,)),
    ('animation', 'swd_swimming->second_companion->animation', (0x9e8c6,)),
    ('word', 'swd_swimming->second_companion->animation->file_id', (0x9e8de,)),
    ('word', 'swd_swimming->second_companion->animation->action_id', (0x9e8e8,)),
    ('word', 'swd_swimming->second_companion->animation->sequence_id', (0x9e8ee,)),
)

SWIMMING_DECLARATIONS = """
typedef struct {
  uint32_t x, y, velocity_x, velocity_y;
  SwdActData* animation;
} SwdSwimActor;

enum { SWD_SWIM_OBSTACLE_COUNT = 9, SWD_SWIM_ANIMATION_COUNT = 8 };

typedef struct {
  uint32_t file_id, action_id;
} SwdSwimAnimationId;

typedef struct {
  uint32_t mode, score;
  uint32_t current_x, current_y, water_x, water_y, stamina;
  SwdSwimAnimationId obstacle_animations[SWD_SWIM_ANIMATION_COUNT];
  uint32_t flash_frames, flags;
  SwdSwimActor* player;
  SwdSwimActor* first_companion;
  SwdSwimActor* second_companion;
  SwdSwimActor* obstacles[SWD_SWIM_OBSTACLE_COUNT];
} SwdSwimming;

static SwdSwimming* swd_swimming;
"""

SWIMMING_EDITS = {
    **dict.fromkeys((
        0x9df5e, 0x9df60, 0x9df62, 0x9dff4, 0x9dff8, 0x9dffa, 0x9e020, 0x9e024, 0x9e026,
        0x9e13e, 0x9e148, 0x9e14a, 0x9e39c, 0x9e3a6, 0x9e3a8, 0x9e4b8, 0x9e4bc,
        0x9e5ee, 0x9e5f0, 0x9e60a, 0x9e60c, 0x9e6e4, 0x9e6e8, 0x9e6ea,
        0x9e710, 0x9e71a, 0x9e73c, 0x9e90a, 0x9e944, 0x9e948, 0x9e950,
        0x9e9b6, 0x9e9bc, 0x9ead4, 0x9eb9e, 0x9ebac, 0x9ebbe, 0x9ebc2, 0x9ebc6,
        0x9ebda, 0x9ebe6, 0x9ec08, 0x9ec0a, 0x9ec0c,
    ), ""),
    0x9dfbc: "r5 = r4;",
    0x9dfc2: "r3 = swd_swimming->obstacles[r5] != NULL;",
    0x9dfc8: "r0 = swd_game_offset(swd_swimming->obstacles[r5]->animation);",
    0x9dfd0: "r0 = swd_game_offset(swd_swimming->obstacles[r5]);",
    0x9dfdc: "swd_swimming->obstacles[r5] = NULL;",
    0x9dfe4: "r14 = B + 0x9dfe9u; swd_heap_release(swd_swimming); r0 = 0;",
    0x9dfea: "swd_swimming = NULL;",
    0x9e000: "(void)ADDS(r0, ~((uint32_t)SWD_SWIM_ANIMATION_COUNT), 1);",
    0x9e004: "r4 = r0;",
    # The original index eight addressed the two flash-state words.
    0x9e00a: "if (r4 < SWD_SWIM_ANIMATION_COUNT) swd_swimming->obstacle_animations[r4].file_id = r1;\n"
             "else swd_swimming->flash_frames = r1;",
    0x9e00c: "if (r4 < SWD_SWIM_ANIMATION_COUNT) swd_swimming->obstacle_animations[r4].action_id = r2;\n"
             "else swd_swimming->flags = r2;",
    0x9e168: "r5 = r4;",
    0x9e16e: "",
    0x9e172: "r2 = swd_swimming->obstacles[r5]->y;",
    0x9e178: "r0 = swd_game_offset(swd_swimming->obstacles[r5]->animation);",
    0x9e180: "",
    0x9e184: "",
    0x9e186: "r1 = swd_swimming->obstacles[r5]->animation->frame_id;",
    0x9e18a: "r0 = swd_swimming->obstacles[r5]->animation->frame_file_id;",
    0x9e194: "",
    0x9e198: "r12 = swd_swimming->obstacles[r5]->y;",
    0x9e1a2: "",
    0x9e1a6: "",
    0x9e1a8: "r1 = (uint32_t)swd_swimming->obstacles[r5]->animation->offset_y;",
    0x9e1aa: "r11 = (uint32_t)swd_swimming->obstacles[r5]->animation->offset_x; r5 = swd_swimming->obstacles[r5]->x;",
    0x9e728: "r0 = (uint32_t)sizeof(SwdSwimming); NZ(r0);",
    0x9e738: "r14 = B + 0x9e73du; swd_swimming = swd_allocate_zeroed_buffer((int32_t)r0);",
    0x9e73e: "swd_swimming->mode = r5;",
    **dict.fromkeys((0x9e7c4, 0x9e81a, 0x9e878, 0x9e8f0),
                    "r0 = (uint32_t)sizeof(SwdSwimActor); NZ(r0);"),
    0x9e8f2: "r7 = r11;",
    0x9e8fc: "swd_swimming->obstacles[r7] = (SwdSwimActor*)swd_game_pointer(m, r0);",
    0x9e902: "",
    0x9e906: "swd_swimming->obstacles[r7]->x = r6;",
    0x9e90e: "",
    0x9e910: "swd_swimming->obstacles[r7]->y = r6;",
    0x9e912: "",
    0x9e914: "swd_swimming->obstacles[r7]->velocity_x = r5;",
    0x9e916: "",
    0x9e918: "swd_swimming->obstacles[r7]->velocity_y = r5;",
    0x9e91a: "",
    0x9e928: "swd_swimming->obstacles[r7]->animation = (SwdActData*)swd_game_pointer(m, r0);",
    0x9e92c: "",
    0x9e930: "r0 = swd_game_offset(swd_swimming->obstacles[r7]->animation);",
    0x9e938: "",
    0x9e93c: "r0 = swd_game_offset(swd_swimming->obstacles[r7]->animation);",
    0x9e95a: "if (r11 <= SWD_SWIM_ANIMATION_COUNT) swd_swimming->obstacle_animations[r11 - 1u].file_id = r5;\n"
             "else swd_swimming->flash_frames = r5;",
    0x9e95c: "if (r11 <= SWD_SWIM_ANIMATION_COUNT) swd_swimming->obstacle_animations[r11 - 1u].action_id = r5;\n"
             "else swd_swimming->flags = r5;",
    0x9eac6: "",
    0x9eaca: "r1 = swd_swimming->obstacles[r6]->x;",
    0x9eacc: "r2 = swd_swimming->obstacles[r6]->velocity_x;",
    0x9ead0: "swd_swimming->obstacles[r6]->x = r2;",
    0x9ead8: "",
    0x9eada: "r1 = swd_swimming->obstacles[r6]->y;",
    0x9eadc: "r14 = swd_swimming->obstacles[r6]->velocity_y;",
    0x9eae2: "swd_swimming->obstacles[r6]->y = r14;",
    0x9eae6: "r1 = swd_game_offset(swd_swimming->obstacles[r6]);",
    0x9eaf4: "",
    0x9eafa: "r2 = swd_swimming->obstacles[r6]->y;",
    0x9eb04: "swd_swimming->obstacles[r6]->x = r9;",
    0x9eb0a: "",
    0x9eb0e: "swd_swimming->obstacles[r6]->y = r9;",
    0x9eb18: "r6 = r4;",
    0x9eb1e: "r2 = swd_game_offset(swd_swimming->obstacles[r6]);",
    0x9eb24: "r2 = swd_swimming->obstacles[r6]->y;",
    0x9eb9a: "",
    0x9ebb4: "swd_swimming->obstacles[r6]->x = r0;",
    0x9ebc8: "",
    0x9ebcc: "swd_swimming->obstacles[r6]->y = r0;",
    0x9ebce: "",
    0x9ebd0: "swd_swimming->obstacles[r6]->velocity_x = r12;",
    0x9ebd4: "",
    0x9ebd6: "swd_swimming->obstacles[r6]->velocity_y = r12;",
    0x9ebdc: "",
    0x9ebde: "r1 = swd_swimming->obstacle_animations[r2].file_id;",
    0x9ebe0: "",
    0x9ebe2: "swd_swimming->obstacles[r6]->animation->file_id = r1;",
    0x9ebea: "",
    0x9ebee: "r2 = swd_swimming->obstacle_animations[r2].action_id;",
    0x9ebf0: "",
    0x9ebf2: "swd_swimming->obstacles[r6]->animation->action_id = r2;",
}


def swim_access(line, kind, field):
    if kind in ("actor", "animation"):
        c_type = "SwdSwimActor" if kind == "actor" else "SwdActData"
        return re.sub(r"ST32\(\([^)]*\), (r\d+)\)", rf"{field} = ({c_type}*)swd_game_pointer(m, \1)", line)
    if kind == "pointer":
        return re.sub(r"LD32\(\([^)]*\)\)", f"swd_game_offset({field})", line)
    line = re.sub(r"ST32\(\([^)]*\), (r\d+)\)", rf"{field} = \1", line)
    return re.sub(r"LD(?:32|16)\(\([^)]*\)\)", f"(uint32_t){field}", line)


def port_swimming(lifted, module, got):
    regions = menu_array_regions(module, got, SWIMMING_BINDINGS)
    path = lifted / "swd_funcs_021.c"
    source = path.read_text(encoding="utf-8")
    instructions = {int(pc, 16): line for pc, line in re.findall(r"^  /\*([0-9a-f]+)\*/ (.*)$", source, re.M)}
    edits = {}
    for kind, field, sites in SWIMMING_ACCESSES:
        for pc in sites:
            line = instructions[pc]
            replacement = swim_access(line, kind, field)
            if replacement == line:
                raise ValueError(f"Unexpected swimming access at {pc:#x}")
            edits[pc] = replacement
    edits.update(SWIMMING_EDITS)
    source = replace_instructions(source, edits)
    declarations_at = source.index("\n", source.rindex("#include ")) + 1
    source = source[:declarations_at] + SWIMMING_DECLARATIONS + source[declarations_at:]
    write_changed(path, source.encode("utf-8"))
    return regions
