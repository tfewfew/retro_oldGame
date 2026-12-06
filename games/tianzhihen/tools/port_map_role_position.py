"""Use named position and flag fields throughout map-role code."""

import re

from port_events import replace_instructions
from source_inputs import write_changed


POSITION_WRITES = {
    19: (0x979c8, 0x979cc, 0x97f74, 0x97f7c, 0x98518, 0x98538),
    20: (0x98ac6, 0x98acc, 0x99b8e, 0x99b92),
    26: (0xbaffe, 0xbb00a, 0xbb302, 0xbb30e, 0xbb32e, 0xbb330, 0xbb34c, 0xbb352, 0xbb8b4, 0xbb8bc),
    27: (0xbc4fe, 0xbc524, 0xbc62a, 0xbc630, 0xbc6ee, 0xbc6f4, 0xbc74e, 0xbc750, 0xbc7e8,
         0xbc814, 0xbc8ce, 0xbc8d4, 0xbcd14, 0xbcd32, 0xbcd8c, 0xbcdb6, 0xc1d10, 0xc1d32),
    29: (0xc9a22, 0xc9a48, 0xc9ad4, 0xc9ae4, 0xc9be2, 0xc9be6),
    30: (0xcd912, 0xcd936, 0xcdebe, 0xcdee2, 0xce576, 0xce580, 0xced28, 0xced52),
}

FLAG_WRITES = {
    7: (0x53ff6, 0x54978),
    19: (0x97fe6, 0x9800a, 0x982e6, 0x9867e),
    24: (0xb0c68, 0xb0c7a),
    26: (0xbaff2, 0xbb310, 0xbb33c, 0xbb898),
    27: (0xbc44a, 0xbc79a, 0xbca50, 0xbcac2, 0xbcd4a, 0xbd224, 0xbd76e, 0xbd806, 0xbdd54,
         0xbe2b6, 0xbe304, 0xbe556, 0xbecea, 0xbef8e, 0xbf1e0, 0xbf832, 0xc0298, 0xc0484,
         0xc05ca, 0xc0bf2, 0xc0bfa, 0xc0d66, 0xc0f56, 0xc0fae, 0xc0fb2, 0xc1196, 0xc17d2,
         0xc17ec, 0xc1c96, 0xc2400, 0xc2502, 0xc2e92, 0xc2eda),
    28: (0xc5fc4, 0xc60b8),
    29: (0xc9d02, 0xc9d10, 0xc9d24, 0xc9f88, 0xc9f94, 0xc9fa0, 0xca06a, 0xca076, 0xca084,
         0xca14e, 0xca182, 0xca194),
    30: (0xcd94c, 0xcd99e, 0xcdf66, 0xce5a8, 0xce872, 0xce888, 0xcedae),
    31: (0xd192a,),
}

NATIVE_RECEIVER = {0xc5fc4, 0xc60b8}
ROLE_POSITION = {4: "position.x", 8: "position.y"}
ROLE_FIELDS = {**ROLE_POSITION, 0x10: "flags"}
STORE = re.compile(r"(?:(if .+? \{) )?ST32\(\((r\d+) \+ (0x[\da-f]+)u\), (r\d+)\);(?: \})?")
LOAD = re.compile(r"LD32\(\((r\d+) ([+\-]) (0x[\da-f]+)u\)\)")

# Confirmed live-role reads, grouped by shard and field displacement.
POSITION_READS = {
    7: {
        0x4: (0x53064, 0x530e6, 0x53250, 0x532b6, 0x535ba, 0x53c6e, 0x53d10, 0x53e32, 0x546de, 0x549cc,),
        0x8: (0x53076, 0x530fa, 0x53254, 0x532b8, 0x535be, 0x53ca2, 0x53d26, 0x53e3e, 0x546e0, 0x549ce,),
        0x10: (0x53248, 0x5357e, 0x53e12, 0x53e4e, 0x53ebc, 0x53fec, 0x54700, 0x54766, 0x5496e,),
    },
    19: {
        0x4: (0x97988, 0x97d48, 0x97d50, 0x97e50, 0x97e9e, 0x97ebe, 0x982b6, 0x984ce, 0x984ee, 0x98608,
               0x98636,),
        0x8: (0x9798e, 0x97d46, 0x97d4e, 0x97e52, 0x97e9c, 0x97ec4, 0x982be, 0x984d4, 0x9851a, 0x9860a,
               0x98638,),
        0x10: (0x97fa4, 0x97fe0, 0x98002, 0x982a4, 0x982d8, 0x9853a, 0x98676,),
    },
    20: {
        0x4: (0x9884e, 0x98a18, 0x98a80, 0x9b354, 0x9b52a,),
        0x8: (0x9884c, 0x98a22, 0x98a88, 0x9b356, 0x9b53c,),
        0x10: (0x98b28, 0x98c22,),
    },
    21: {
        0x4: (0xa0c28,),
        0x8: (0xa0c2a,),
        0x10: (0xa0c26,),
    },
    24: {
        0x4: (0xb0b32, 0xb0c00, 0xb0e6a,),
        0x8: (0xb0b3c, 0xb0c0c, 0xb0e6c,),
        0x10: (0xb0bb0, 0xb0c60, 0xb0c6e, 0xb0c84, 0xb0cba, 0xb0e84,),
    },
    26: {
        0x10: (0xbb998,),
    },
    27: {
        0x4: (0xbbcf6, 0xbbd16, 0xbbdfe, 0xbbf80, 0xbbfee, 0xbc3c0, 0xbc49e, 0xbc4c6, 0xbc59c, 0xbc5e4,
               0xbc706, 0xbc75e, 0xbc7ac, 0xbca66, 0xbca9c, 0xbcccc, 0xbcce8, 0xbcd52, 0xbcf1a, 0xbd202,
               0xbd722, 0xbdaa6, 0xbf7b0, 0xc0388, 0xc0398, 0xc1cc4, 0xc2278, 0xc247e, 0xc24e4, 0xc24e8,
               0xc2616, 0xc27f0, 0xc2cfc, 0xc2d00, 0xc30c0,),
        0x8: (0xbbcf2, 0xbbd14, 0xbbe08, 0xbbf82, 0xbbff0, 0xbc3c6, 0xbc4a4, 0xbc4c0, 0xbc596, 0xbc604,
               0xbc702, 0xbc75a, 0xbc7aa, 0xbca72, 0xbca94, 0xbccd2, 0xbcce6, 0xbcd50, 0xbcede, 0xbd200,
               0xbd72c, 0xbf7d6, 0xc038a, 0xc039a, 0xc11a2, 0xc1cc6, 0xc227a, 0xc242e, 0xc2480, 0xc24ee,
               0xc24f2, 0xc25f2, 0xc27f2, 0xc2cfa, 0xc2cfe, 0xc30c8,),
        0x10: (0xbbdd8, 0xbbe56, 0xbbf90, 0xbbfec, 0xbc348, 0xbc444, 0xbc526, 0xbc58e, 0xbc6c2, 0xbc782,
               0xbc792, 0xbc8ee, 0xbca04, 0xbcab6, 0xbcaf6, 0xbcd34, 0xbcd42, 0xbcdb8, 0xbd21e, 0xbd75a,
               0xbd7fc, 0xbdd4e, 0xbe298, 0xbe2aa, 0xbe2fe, 0xbe54e, 0xbece4, 0xbef88, 0xbf1da, 0xbf82c,
               0xbfb74, 0xc0292, 0xc047e, 0xc052a, 0xc0538, 0xc05c2, 0xc0926, 0xc0bec, 0xc0cdc, 0xc0d5c,
               0xc0f50, 0xc0f9a, 0xc0fdc, 0xc0ff2, 0xc1180, 0xc1760, 0xc17ca, 0xc17e2, 0xc1cd2, 0xc23f6,
               0xc24dc, 0xc26b0, 0xc26ce, 0xc2d90, 0xc2dd0, 0xc2e8a, 0xc2ec2, 0xc2ed4, 0xc30c2,),
    },
    28: {
        0x4: (0xc6626,),
        0x8: (0xc663a,),
        0x10: (0xc6708,),
    },
    29: {
        0x4: (0xc7efe, 0xc99fc, 0xc9ac8, 0xc9bcc, 0xc9c92, 0xc9de2, 0xc9e64, 0xca012, 0xcb9da, 0xcbecc,),
        0x8: (0xc7f00, 0xc9a10, 0xc9ade, 0xc9bd8, 0xc9de4, 0xc9fa4, 0xca020, 0xca124, 0xca298, 0xcb9ec,
               0xcbed0,),
        0x10: (0xc9b3e, 0xc9ce0, 0xc9d60, 0xc9e6c, 0xc9f26, 0xc9f6a, 0xc9fac, 0xca058, 0xca088, 0xca132,
               0xca174, 0xca2e2,),
    },
    30: {
        0x4: (0xcd8c2, 0xcd8e6, 0xcde7a, 0xcde96, 0xce5f6, 0xce974, 0xcecda, 0xced06, 0xcf2ec,),
        0x8: (0xcd8ca, 0xcd916, 0xcde88, 0xcdec0, 0xce5fa, 0xce978, 0xcece2, 0xced00, 0xced2c, 0xcf2ee,),
        0x10: (0xcd882, 0xcd93a, 0xcd972, 0xcd994, 0xcdee4, 0xcdf52, 0xce5bc, 0xce5d8, 0xce868, 0xced56,),
    },
    31: {
        0x10: (0xd1920,),
    },
}

POSITIONAL_SOUND = {
    **dict.fromkeys((0x45ce0, 0x45ce6, 0x45cf0, 0x45cf2, 0x45cf6, 0x45d8e, 0x45d94), ""),
    0x45cfa: "r6 = swd_map_objects.roles[r3].position.y;",
    0x45cfc: "r3 = swd_map_objects.roles[r3].position.x;",
    0x45d98: "r3 = swd_map_objects.roles[r3].position.x;",
}

INDEXED_ROLE_READS = {
    20: {
        **dict.fromkeys((0x9b32c, 0x9b332, 0x9b350, 0x9b526, 0x9b538), ""),
        0x9b354: "r0 = swd_map_objects.roles[r3].position.x;",
        0x9b356: "r1 = swd_map_objects.roles[r3].position.y;",
        0x9b52a: "r1 = swd_map_objects.roles[r3].position.x;",
        0x9b53c: "r1 = swd_map_objects.roles[r3].position.y;",
    },
    21: {
        0xa0c1a: "const SwdMapRole* main_role = &swd_map_objects.roles[r1];",
        0xa0c26: "r4 = main_role->flags;",
        0xa0c28: "r0 = main_role->position.x;",
        0xa0c2a: "r3 = main_role->position.y;",
    },
    29: {
        **dict.fromkeys((0xc7eea, 0xc7eee, 0xc7ef8, 0xc7efa, 0xc7f00,
                         0xcb9ca, 0xcb9ce, 0xcb9d2, 0xcb9d6,
                         0xcbebc, 0xcbebe, 0xcbec2, 0xcbec6), ""),
        0xc7efe: "const SwdActorPosition position = swd_map_objects.roles[r2].position;\n"
                 "r2 = position.x;\n"
                 "r3 = position.y;",
        0xcb9da: "r3 = swd_map_objects.roles[r1].position.x;",
        0xcb9ec: "r1 = swd_map_objects.roles[r1].position.y;",
        0xcbecc: "r1 = swd_map_objects.roles[r8].position.x;",
        0xcbed0: "r0 = swd_map_objects.roles[r8].position.y;",
    },
}

RESTORE_SAVED_ACTOR = {
    **dict.fromkeys((0x99b68, 0x99b72, 0x99b7c, 0x99b7e, 0x99b80, 0x99b82, 0x99c22,
                     0x9a12c, 0x9a130, 0x9a13a), ""),
    0x99b88: "SwdMapRole* saved_role = &swd_map_objects.roles[r1];",
    0x99b96: "saved_role->animation.file_id = r3;",
    0x99b9a: "saved_role->animation.action_id = r3;",
    0x99b9e: "saved_role->animation.sequence_id = r3;",
    0x99c24: "const SwdMapRole* main_role = &swd_map_objects.roles[r3];",
    0x99c28: "r7 = main_role->animation.action_id;",
    0x99c2a: "r2 = main_role->position.y;",
    0x99c2c: "r3 = main_role->animation.file_id;",
    0x99c2e: "r1 = main_role->position.x;",
    0x99c32: "r4 = main_role->animation.sequence_id;",
    0x9a144: "r2 = swd_map_objects.roles[r7].position.x;",
    0x9a146: "r3 = swd_map_objects.roles[r7].position.y;",
}


def read_role_field(source, pc, offset):
    instruction = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)
    if instruction is None:
        raise ValueError(f"Missing map role field read at {pc:#x}")

    def named_field(load):
        register, operator, displacement = load.groups()
        adjustment = (1 if operator == "+" else -1) * int(displacement, 16) - offset
        receiver = register
        if adjustment:
            receiver += f" {'+' if adjustment > 0 else '-'} {abs(adjustment):#x}u"
        return f"swd_map_role_from_original_address(B, {receiver})->{ROLE_FIELDS[offset]}"

    updated, count = LOAD.subn(named_field, instruction[1])
    if count != 1:
        raise ValueError(f"Unexpected map role field read at {pc:#x}")
    return updated


def field_store(source, pc, flags):
    instruction = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)
    if instruction is None or (store := STORE.fullmatch(instruction[1])) is None:
        raise ValueError(f"Missing map role field write at {pc:#x}")
    condition, register, displacement, value = store.groups()
    offset = int(displacement, 16)
    receiver = register
    if flags and offset == 0xe8:
        receiver += " + 0xd8u"
        offset -= 0xd8
    field = "flags" if flags and offset == 0x10 else ROLE_POSITION.get(offset)
    if not field or flags != (field == "flags"):
        raise ValueError(f"Unexpected map role field offset at {pc:#x}: {offset:#x}")

    if pc in NATIVE_RECEIVER:
        assignment = f"role->{field} = {value};"
    elif pc in (0x99b8e, 0x99b92):
        assignment = f"saved_role->{field} = {value};"
    else:
        assignment = f"swd_map_role_from_original_address(B, {receiver})->{field} = {value};"

    if condition:
        body = "\n".join("  " + line for line in assignment.splitlines())
        return f"{condition}\n{body}\n}}"
    return assignment


def port_map_role_position(lifted):
    for shard in sorted(POSITION_WRITES.keys() | FLAG_WRITES.keys()):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = path.read_text(encoding="utf-8")
        edits = {pc: field_store(source, pc, False) for pc in POSITION_WRITES.get(shard, ())}
        edits.update({pc: field_store(source, pc, True) for pc in FLAG_WRITES.get(shard, ())})
        source = replace_instructions(source, edits)
        if shard == 7:
            tile_snap = "            ST32(r4 + 4u, tile_x);\n            ST32(r4 + 8u, tile_y);"
            if tile_snap not in source:
                raise ValueError("Missing main actor tile snap")
            source = source.replace(tile_snap, """            SwdMapRole* role = swd_map_role_from_original_address(B, r4);
            role->position = (SwdActorPosition){tile_x, tile_y};""", 1)
        write_changed(path, source.encode("utf-8"))


def port_map_role_position_readers(lifted):
    path = lifted / "swd_funcs_004.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), POSITIONAL_SOUND)
    if '#include "swd_map_objects.h"' not in source:
        source = source.replace('#include "swd_game_state.h"',
                                '#include "swd_game_state.h"\n#include "swd_map_objects.h"', 1)
    write_changed(path, source.encode("utf-8"))

    for shard, fields in POSITION_READS.items():
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = path.read_text(encoding="utf-8")
        edits = {pc: read_role_field(source, pc, offset)
                 for offset, sites in fields.items() for pc in sites if pc not in INDEXED_ROLE_READS.get(shard, {})}
        edits.update(INDEXED_ROLE_READS.get(shard, {}))
        if shard == 20:
            edits.update(RESTORE_SAVED_ACTOR)
        if shard == 28:
            edits[0xc62f0] = "s->ext[14] = swd_map_role_from_original_address(B, r12)->position.x;"
            edits[0xc630e] = "s->ext[14] = swd_map_role_from_original_address(B, r12)->position.y;"
        source = replace_instructions(source, edits)
        if shard == 7:
            source = source.replace("uint32_t x = LD32(r4 + 4u);\n    uint32_t y = LD32(r4 + 8u);",
                                    "const SwdActorPosition position = "
                                    "swd_map_role_from_original_address(B, r4)->position;\n"
                                    "    uint32_t x = position.x;\n    uint32_t y = position.y;", 1)
        write_changed(path, source.encode("utf-8"))
