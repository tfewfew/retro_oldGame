"""Store each battle actor's pending command metadata in a native record."""

from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import write_changed


MONSTER_COMMAND_TYPES_SLOT = 0xdff4c
MONSTER_COMMAND_TYPES = "swd_monster_command_types"
PARTY_COMMAND_TYPES_SLOT = 0xdff48
PARTY_COMMAND_TYPES = "swd_party_command_types"


def port_monster_command_types(lifted, module, got):
    commands = MONSTER_COMMAND_TYPES
    regions = retired_damage_regions(module, got, {
        MONSTER_COMMAND_TYPES_SLOT: ("cType1", commands, 0xa0, (0x5bc58, 0x6887c, 0x69f38)),
    })
    edits = {
        9: {0x5b120: "", 0x5b128: "",
            0x5b12c: f"r14 = B + 0x5b131u; memset({commands}, 0, sizeof({commands}));"},
        11: {
            **dict.fromkeys((0x6804c, 0x6805a, 0x6805c, 0x6805e, 0x683f6, 0x6841c, 0x68420,
                             0x68516, 0x68518, 0x6868a, 0x686aa, 0x686b4, 0x68c4c, 0x68c6a,
                             0x68c74, 0x68c7c, 0x68c80, 0x68dca, 0x68de6, 0x68e3e, 0x68e40,
                             0x68f0c, 0x68f28, 0x69ecc, 0x69eda, 0x69edc, 0x69f04), ""),
            0x68060: f"{commands}[r11].all_targets = (uint8_t)r0;",
            0x68424: f"{commands}[r5].all_targets = (uint8_t)r3;",
            0x6851a: f"r2 = {commands}[r5].kind;",
            0x6868c: "r6 = r3 >> 3;",
            0x68690: f"{commands}[r6].recall = (uint8_t)r3;",
            0x6869c: f"{commands}[r6].recall = (uint8_t)r3;",
            0x686b6: f"{commands}[r6 >> 3].all_targets = (uint8_t)r0;",
            0x68c52: f"{commands}[r11].kind = (uint8_t)r2;",
            0x68c76: f"{commands}[r6 >> 3].all_targets = (uint8_t)r0;",
            0x68c82: f"r3 = {commands}[r6 >> 3].all_targets;",
            0x68dcc: f"r2 = {commands}[r11].kind;",
            0x68dec: f"{commands}[r11].kind = (uint8_t)r2;",
            # This private word carries the selected monster's index across the calls below.
            0x68e42: "ST32(sp + 0x20u, r14 >> 3);",
            0x68e76: f"{commands}[r1].recall = (uint8_t)r6;",
            0x68e84: f"{commands}[r6].recall = (uint8_t)r3;",
            0x68f0e: f"r2 = {commands}[r11].kind;",
            0x68f2e: f"{commands}[r11].kind = (uint8_t)r2;",
            0x69ee0: f"r8 = {commands}[r1].kind;",
            0x69ee4: f"r5 = {commands}[r1].target_count;",
            0x69ee6: f"r9 = {commands}[r1].all_targets;",
            0x69eea: f"r12 = {commands}[r1].recall;",
            0x69eee: f"r7 = {commands}[r1].uses_scroll;",
            0x69efe: f"{commands}[r1] = (SwdBattleCommandType){{0}};",
        },
    }
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_party_command_types(lifted, module, got):
    commands = PARTY_COMMAND_TYPES
    regions = retired_damage_regions(module, got, {
        PARTY_COMMAND_TYPES_SLOT: ("cType", commands, 0x50, (
            0x5bc54, 0x607f8, 0x60ccc, 0x65378, 0x6600c, 0x688a8, 0x6bfc0, 0x6ce58, 0x6d76c,
            0x6e1e4, 0x6fd30, 0x709b0, 0x715f8, 0x72af0, 0x734c4, 0x7506c, 0x7bf78, 0x7cd74,
            0x7da60, 0x7e648,
        )),
    })
    if read_word(module.initial, 0x6a054, 4) != PARTY_COMMAND_TYPES_SLOT - 0x69ff2:
        raise ValueError("Unexpected party command type displacement")

    address_only = {
        9: (0x5b0aa, 0x5b118),
        10: (0x60718, 0x6072c, 0x60c76, 0x60c8a, 0x647c4, 0x647cc, 0x647d0, 0x647d2, 0x647d4,
             0x64802, 0x6483a, 0x64842, 0x64c42, 0x64cd8, 0x64f88, 0x64f8a, 0x64f96, 0x65016,
             0x65dc8, 0x65dcc, 0x65dd0, 0x65dde, 0x65de2, 0x65de6, 0x65df8, 0x65e00, 0x65e50,
             0x65e56, 0x65e5a, 0x65e64, 0x65e68, 0x65e72, 0x65e7e, 0x65eec, 0x65ef2, 0x65ef4,
             0x65f1c, 0x65f28, 0x65f30, 0x65f5a, 0x65f96, 0x65fa2),
        11: (0x68256, 0x68266, 0x682d0, 0x682da, 0x69fe2, 0x69fee, 0x69ff0, 0x69ff4, 0x6a03e),
        12: (0x6b8fe, 0x6b906, 0x6c86a, 0x6c872, 0x6d108, 0x6d110, 0x6e060, 0x6e068, 0x6e0f0,
             0x6e0fa, 0x6e0fe, 0x6e122, 0x6f8dc, 0x6f8f8, 0x6f994, 0x6f99c, 0x6f9a0, 0x6f9a2,
             0x6fb7e, 0x6fb84, 0x6fe72, 0x6fe7a, 0x6ff36, 0x6ff52, 0x700ec, 0x700f6, 0x700fa,
             0x700fe, 0x7023c, 0x70248, 0x7024c, 0x70260, 0x70266, 0x70272, 0x70292, 0x70298,
             0x702b8, 0x702be, 0x704ec, 0x704fc, 0x7070c, 0x7072e, 0x707ac, 0x707ca, 0x70b1a,
             0x70b24, 0x70bf6, 0x70c00, 0x70d00, 0x70da4, 0x70daa, 0x70df0, 0x70df8, 0x70e42,
             0x70e5c, 0x710da, 0x712ac, 0x712b4, 0x71426, 0x7142e, 0x71432, 0x71446, 0x7144c,
             0x71458, 0x71478, 0x7147e, 0x71580, 0x715a0),
        13: (0x72976, 0x72980, 0x72df2, 0x72df8, 0x7316e, 0x73172, 0x7317a, 0x731a4, 0x74e2c, 0x74e46),
        14: (0x7b322, 0x7b32e, 0x7bb80, 0x7bb90, 0x7c3be, 0x7c3ca, 0x7d07e, 0x7d086, 0x7d0e0,
             0x7e182, 0x7e19a, 0x7e1a8),
    }
    edits = {shard: dict.fromkeys(sites, "") for shard, sites in address_only.items()}
    edits[9][0x5b11c] = f"r14 = B + 0x5b121u; memset({commands}, 0, sizeof({commands}));"
    edits[10][0x65f4e] = f"{commands}[r5] = (SwdBattleCommandType){{0}};"
    edits[11][0x6a02c] = f"{commands}[r12] = (SwdBattleCommandType){{0}};"

    for shard, field, reads in (
        (10, "all_targets", ((0x647d6, "r3", "r5"), (0x65f3a, "r14", "r5"))),
        (10, "kind", ((0x64c46, "r3", "r5"), (0x65f34, "r6", "r5"))),
        (10, "target_count", ((0x64844, "r3", "r2 >> 3"), (0x64d30, "r3", "r5"),
                            (0x64fb8, "r1", "LD32(sp + 0xcu) >> 3"),
                            (0x65018, "r2", "LD32(sp + 0xcu) >> 3"), (0x65f48, "r7", "r5"))),
        (10, "recall", ((0x65f38, "r7", "r5"),)),
        (10, "uses_scroll", ((0x65f46, "r6", "r5"),)),
        (11, "kind", ((0x6a000, "r10", "r12"),)),
        (11, "recall", ((0x6a004, "r9", "r12"),)),
        (11, "target_count", ((0x6a00c, "r8", "r12"),)),
        (11, "all_targets", ((0x6a014, "r11", "r12"),)),
        (11, "uses_scroll", ((0x6a020, "r9", "r12"),)),
        (12, "kind", ((0x6b90e, "r2", "r1"), (0x6c87a, "r2", "r1"), (0x6d118, "r1", "r1"),
                      (0x6fe7c, "r1", "r2"), (0x6ff60, "r3", "r2"), (0x70d0e, "r3", "r1"),
                      (0x713b0, "r3", "r2"))),
        (13, "kind", ((0x72dfc, "r3", "r2"), (0x73176, "r3", "r3"), (0x731a8, "r2", "r2"),
                      (0x74e4c, "r3", "r2"))),
    ):
        edits[shard].update({pc: f"{out} = {commands}[{index}].{field};" for pc, out, index in reads})

    for shard, field, writes in (
        (10, "kind", ((0x60732, "r3", "r10"), (0x60c8e, "r3", "r14"), (0x65e06, "r5", "r2"),
                      (0x65e76, "r5", "r2"), (0x65e82, "r5", "r3"), (0x65fa6, "r5", "r2"))),
        (10, "all_targets", ((0x65dea, "r5", "r2"), (0x65e6c, "r5", "r2"))),
        (10, "recall", ((0x65dd4, "r5", "r2"), (0x65ef8, "r5", "r2"))),
        (11, "kind", ((0x6826a, "r11", "r3"), (0x682dc, "r14", "r7"))),
        (12, "kind", ((0x6e06e, "r0", "r7"), (0x6e10c, "r2", "r3"), (0x6f8fe, "r12", "r3"),
                      (0x6fb8e, "r2", "r9"), (0x702fa, "r0", "r2"), (0x70506, "r9", "r0"),
                      (0x70732, "r9", "r0"), (0x707d2, "r2", "r14"), (0x70b30, "r1", "r6"),
                      (0x70d72, "r2", "r0"), (0x70d7a, "r2", "r1"), (0x70d88, "r2", "r1"),
                      (0x70e38, "r2", "r12"), (0x710e2, "r9", "r6"), (0x712c0, "r1", "r2"),
                      (0x714a2, "r5", "r7"), (0x714b6, "r5", "r2"), (0x714e6, "r1", "r0"),
                      (0x714f8, "r1", "r7"), (0x71546, "r5", "r2"), (0x715a8, "r12", "r2"))),
        (12, "all_targets", ((0x70d08, "r1", "r11"),)),
        (12, "recall", ((0x6e102, "r2", "r3"), (0x70276, "r1 - SWD_BATTLE_MONSTER_CAPACITY", "r2"),
                        (0x70dae, "r3", "r2"), (0x70dfc, "r3", "r2"),
                        (0x7145c, "r1 - SWD_BATTLE_MONSTER_CAPACITY", "r2"))),
        (12, "uses_scroll", ((0x6f9ac, "r9", "r0"), (0x70108, "r6", "r0"), (0x70256, "r7", "r0"),
                         (0x7143c, "r7", "r0"))),
        (13, "kind", ((0x72984, "r2", "r10"),)),
        (14, "kind", ((0x7b334, "r3", "r2"), (0x7bb96, "r6", "r3"), (0x7c3d0, "r3", "r2"), (0x7e1ac, "r2", "r0"))),
        (14, "recall", ((0x7e188, "r3", "r2"),)),
        (14, "uses_scroll", ((0x7d0ec, "r7", "r0"),)),
    ):
        edits[shard].update({pc: f"{commands}[{index}].{field} = (uint8_t){value};" for pc, index, value in writes})

    edits[10][0x64d36] = f"{commands}[r5].target_count = r3;"
    edits[10][0x6501c] = f"{commands}[LD32(sp + 0xcu) >> 3].target_count = r2;"
    edits[12][0x70d0c] = f"{commands}[r1].target_count = r0;"

    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        write_changed(path, source.encode("utf-8"))
    return regions | {(0x6a054, 4)}
