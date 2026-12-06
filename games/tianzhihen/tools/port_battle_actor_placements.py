"""Use named battle placements for spawning actors and matching their resources."""

from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from port_result_outputs import port_result_routines
from source_inputs import write_changed


MONSTERS = "swd_monster_placements"
PARTY = "swd_party_placements"
ROLE = "((SwdBattleRole*)(m + r4))"
COPY_PLACEMENT = f"{ROLE}->placement = *output; {ROLE}->alternate_placement = *output;"
MONSTER_PLACEMENT_BINDINGS = {
    0xdfc90: ("MonsterSt", MONSTERS, 0x230, (0x59e54, 0x5bd30, 0x5d114, 0x63510, 0x69a40)),
}
PARTY_PLACEMENT_BINDINGS = {
    0xdfc94: ("ManSt", PARTY, 0x118, (0x59e58, 0x5bd34, 0x5c134, 0x62730, 0x6346c, 0x646e0,
                                      0x688b0, 0x7160c, 0x77ce4)),
}


def port_monster_placements(lifted, module, got):
    regions = retired_damage_regions(module, got, MONSTER_PLACEMENT_BINDINGS)
    edits = {
        8: {
            **dict.fromkeys((0x59882, 0x598b6), ""),
            0x598ba: f"r14 = B + 0x598bfu; memset({MONSTERS}, 0, sizeof({MONSTERS}));",
        },
        9: {
            **dict.fromkeys((0x5b696, 0x5b6aa, 0x5b6b6, 0x5b6c0, 0x5b704, 0x5b712, 0x5b71e, 0x5b722,
                             0x5c798, 0x5c7a6, 0x5c7a8, 0x5c7ac, 0x5c7e2, 0x5c7ea, 0x5c84e, 0x5c852,
                             0x5c86a, 0x5c876, 0x5c890, 0x5c894), ""),
            0x5b6c4: "r14 = B + 0x5b6c9u; CALL_WITH_OUTPUT(swd_f_000869e0_body, "
                     f"B + 0x869e1u, B + 0x5b6c9u, &{MONSTERS}[r6]);",
            0x5b728: f"{MONSTERS}[r4].position.x = (int16_t)r1;",
            0x5b736: f"{MONSTERS}[r4].resource_id = (uint16_t)r2;",
            0x5b738: f"{MONSTERS}[r4].position.y = (int16_t)r14;",
            0x5b740: f"{MONSTERS}[r4].use_actor_position = (uint8_t)r3;",
            0x5b756: f"r3 = (uint16_t){MONSTERS}[r6].position.x;",
            0x5b760: f"{MONSTERS}[r6].position.x = (int16_t)r3;",
            0x5c7b0: f"{MONSTERS}[r0].resource_id = (uint16_t)r12;",
            0x5c7b8: f"{MONSTERS}[r0].position.y = (int16_t)r14;",
            0x5c7bc: f"{MONSTERS}[r0].position.x = (int16_t)r12;",
            0x5c7ee: "r14 = B + 0x5c7f3u; CALL_WITH_OUTPUT(swd_f_000869e0_body, "
                     f"B + 0x869e1u, B + 0x5c7f3u, &{MONSTERS}[swd_MaxMonsterNumber]);",
            0x5c858: f"if (!fz) {{ {MONSTERS}[r0].position.y = (int16_t)r12; }}",
            0x5c860: f"{MONSTERS}[r0].position.x = (int16_t)r5;",
            0x5c862: f"{MONSTERS}[r0].resource_id = (uint16_t)r1;",
            0x5c866: f"if (fz) {{ {MONSTERS}[r0].position.y = (int16_t)r14; }}",
            0x5c87a: f"{MONSTERS}[r0].use_actor_position = (uint8_t)r5;",
            0x5c898: f"r2 = (uint16_t){MONSTERS}[r3].position.x;",
            0x5c89e: f"{MONSTERS}[r3].position.x = (int16_t)r2;",
        },
        10: {
            **dict.fromkeys((0x63324, 0x63330, 0x63332, 0x633e6, 0x633f4), ""),
            0x63336: f"r0 = {MONSTERS}[r7].resource_id;",
        },
        11: {
            **dict.fromkeys((0x69556, 0x6955e, 0x6956a, 0x6956c, 0x6956e, 0x6957c, 0x695ca), ""),
            0x6958e: f"r2 = {MONSTERS}[r7].resource_id;",
            0x69592: f"r3 = {MONSTERS}[r5 - 1u].resource_id;",
            0x6959e: "(void)ADDS(0u, 1u, 0);",
        },
    }
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        write_changed(path, source.encode("utf-8"))

    header = lifted / "swd_decls.h"
    declaration = "extern uint32_t swd_base;"
    write_changed(header, header.read_text(encoding="utf-8").replace(
        declaration, "struct SwdBattleActorPlacement;\n" + declaration, 1,
    ).encode("utf-8"))
    port_result_routines(lifted, {
        0x869e0: ("const struct SwdBattleActorPlacement", 40, (0x86b06,), {
            **dict.fromkeys((0x869e6, 0x869ea, 0x869ec, 0x869f4, 0x869f8, 0x86a06, 0x86a0e, 0x86a12,
                             0x86a16, 0x86a1a, 0x86a1e, 0x86a22, 0x86a24, 0x86a28, 0x86a2c, 0x86a30,
                             0x86a34, 0x86a38, 0x86a3c, 0x86a40, 0x86a44, 0x86a48, 0x86a4c, 0x86a50,
                             0x86a54, 0x86a58, 0x86a5c, 0x86a60), ""),
            0x869fe: COPY_PLACEMENT,
            0x86a76: "r3 = output->use_actor_position;",
            0x86a98: "r2 = output->resource_id;",
        }),
    }, (16,))
    return regions


def port_party_placements(lifted, module, got):
    regions = retired_damage_regions(module, got, PARTY_PLACEMENT_BINDINGS)
    edits = {
        8: {
            0x598be: "",
            0x598c8: "",
            0x598ca: f"r14 = B + 0x598cfu; memset({PARTY}, 0, sizeof({PARTY}));",
        },
        9: {
            **dict.fromkeys((0x5b780, 0x5b78e, 0x5b79a, 0x5b7a0, 0x5b86a, 0x5b870, 0x5b8b6, 0x5b8ca,
                             0x5b8cc, 0x5b8d2, 0x5b932, 0x5b986, 0x5ba14, 0x5bb2e, 0x5be36, 0x5be3e,
                             0x5be64, 0x5be6c, 0x5bf60, 0x5bf62), ""),
            0x5b7ac: f"{PARTY}[r3 - 1u].use_actor_position = (uint8_t)r6;",
            0x5b7ae: f"{PARTY}[r3 - 1u].resource_id = (uint16_t)r1;",
            0x5b886: "r14 = B + 0x5b88bu; CALL_WITH_OUTPUT(swd_f_0007e6e8_body, "
                     f"B + 0x7e6e9u, B + 0x5b88bu, &{PARTY}[r6]);",
            0x5b8de: f"r1 = (uint16_t){PARTY}[r6].position.x;",
            0x5b8e4: f"{PARTY}[r6].position.x = (int16_t)r1;",
            0x5be48: f"{PARTY}[swd_MaxManNumber].position.x = (int16_t)r1;",
            0x5be58: f"{PARTY}[swd_MaxManNumber].position.y = (int16_t)r2;",
            0x5be70: "r14 = B + 0x5be75u; CALL_WITH_OUTPUT(swd_f_0007ec04_body, "
                     f"B + 0x7ec05u, B + 0x5be75u, &{PARTY}[swd_MaxManNumber]);",
        },
        10: {
            **dict.fromkeys((0x61d70, 0x61d84, 0x61d96, 0x61d9c, 0x61db6, 0x61dba, 0x61dbe, 0x61dc6,
                             0x61dcc, 0x61dd0, 0x61dd2, 0x61dd6, 0x61dda, 0x61dde, 0x61de2, 0x61de6,
                             0x629dc, 0x629e4, 0x62a22, 0x62a26, 0x62c90, 0x62c9a, 0x62ca0, 0x62ca4,
                             0x63ee2, 0x63eea, 0x642b2, 0x642d2, 0x642e0, 0x642e2, 0x642f8, 0x642fc,
                             0x642fe, 0x64302, 0x6430a, 0x64310, 0x64314, 0x64316, 0x6431a, 0x6431e,
                             0x64322, 0x64326, 0x6432a, 0x64648, 0x64650, 0x64652, 0x64654, 0x6465a,
                             0x6465c, 0x64660, 0x64664, 0x64668, 0x6466c), ""),
            0x61da0: f"{PARTY}[r6].resource_id = (uint16_t)r1;",
            0x61dc2: f"if (r0 < r12 && r12 <= SWD_BATTLE_PARTY_CAPACITY) "
                     f"{PARTY}[r12 - 1u - r0] = (SwdBattleActorPlacement){{0}};",
            0x62a2a: f"r1 = (uint32_t)(int32_t){PARTY}[r3].position.x;",
            0x62a2e: f"r2 = (uint32_t)(int32_t){PARTY}[r3].position.y;",
            0x62cac: "r14 = B + 0x62cb1u; CALL_WITH_OUTPUT(swd_f_0007e8a0_body, "
                     f"B + 0x7e8a1u, B + 0x62cb1u, &{PARTY}[r3]);",
            0x63ef0: f"r14 = B + 0x63ef5u; {PARTY}[r4] = (SwdBattleActorPlacement){{0}};",
            0x642e6: f"{PARTY}[r5].resource_id = (uint16_t)r6;",
            0x64306: f"if (r6 < r14 && r14 <= SWD_BATTLE_PARTY_CAPACITY) "
                     f"{PARTY}[r14 - 1u - r6] = (SwdBattleActorPlacement){{0}};",
            0x64658: f"{PARTY}[r3] = (SwdBattleActorPlacement){{0}};",
        },
        11: {
            **dict.fromkeys((0x68286, 0x68290, 0x68298, 0x6829c, 0x682f4, 0x682f8, 0x68304, 0x6830e), ""),
            0x682a0: f"r0 = {PARTY}[r14].resource_id;",
            0x68312: f"r0 = {PARTY}[r0].resource_id;",
        },
        12: {
            **dict.fromkeys((0x70b54, 0x70b58, 0x70b5c, 0x70b60, 0x70b64, 0x70b70, 0x70b80, 0x70c26,
                             0x70c2a, 0x70c2e, 0x70c32, 0x70c36, 0x70c42, 0x70c52, 0x7134a, 0x71358,
                             0x7135e), ""),
            0x70b68: f"r0 = {PARTY}[r5].resource_id;",
            0x70c3a: f"r0 = {PARTY}[r5].resource_id;",
        },
        14: {
            **dict.fromkeys((0x77a92, 0x77a98, 0x77a9c, 0x77aa4), ""),
            0x77aa8: f"r1 = (uint32_t)(int32_t){PARTY}[r3].position.x;",
            0x77aac: f"r2 = (uint32_t)(int32_t){PARTY}[r3].position.y;",
        },
    }

    # The initial placement patterns and effect marker reads access fixed party slots.
    for index, axis, reads, writes in (
        (0, "x", ((0x5b7c4, "r7"), (0x5bf22, "r7")),
         ((0x5bed0, "r2"), (0x5bf78, "r2"), (0x5bfa0, "r2"), (0x5bfca, "r2"),
          (0x5c002, "r1"), (0x5c074, "r1"), (0x5c0d0, "r1"))),
        (0, "y", ((0x5b7c8, "r5"), (0x5bf26, "r5")),
         ((0x5bed4, "r3"), (0x5bf7e, "r3"), (0x5bfa6, "r3"), (0x5bfce, "r3"),
          (0x5c006, "r2"), (0x5c078, "r2"), (0x5c0d4, "r2"))),
        (1, "x", ((0x5b7cc, "r0"), (0x5bf2a, "r0")),
         ((0x5bf86, "r2"), (0x5bfac, "r2"), (0x5bfd6, "r2"), (0x5c010, "r1"),
          (0x5c084, "r1"), (0x5c0dc, "r1"))),
        (1, "y", ((0x5b7d2, "r1"), (0x5bf30, "r1")),
         ((0x5bf8a, "r3"), (0x5bfb0, "r3"), (0x5bfda, "r3"), (0x5c014, "r2"),
          (0x5c088, "r2"), (0x5c0e0, "r2"))),
        (2, "x", ((0x5b7d8, "r2"), (0x5bf36, "r2")), ((0x5c01c, "r1"), (0x5c090, "r1"), (0x5c0ea, "r1"))),
        (2, "y", ((0x5b7de, "r3"), (0x5bf3c, "r3")), ((0x5c020, "r2"), (0x5c094, "r2"), (0x5c0ee, "r2"))),
        (3, "x", ((0x5b7ec, "r14"),), ()),
        (3, "y", ((0x5b7f0, "r12"),), ()),
    ):
        field = f"{PARTY}[{index}].position.{axis}"
        edits[9].update({pc: f"{reg} = (uint32_t)(int32_t){field};" for pc, reg in reads})
        edits[9].update({pc: f"{field} = (int16_t){reg};" for pc, reg in writes})

    for index, writes in (
        ("r5", ((0x70b8a, "position.x", "int16_t", "r14"), (0x70b8e, "position.y", "int16_t", "r6"),
                (0x70b90, "use_actor_position", "uint8_t", "r0"), (0x70b92, "resource_id", "uint16_t", "r1"),
                (0x70ba2, "position.x", "int16_t", "r2"), (0x70c5a, "position.x", "int16_t", "r6"),
                (0x70c5e, "position.y", "int16_t", "r0"), (0x70c62, "use_actor_position", "uint8_t", "r2"),
                (0x70c66, "resource_id", "uint16_t", "r1"), (0x70c76, "position.x", "int16_t", "r3"))),
        ("r2", ((0x71362, "position.x", "int16_t", "r12"), (0x71366, "position.y", "int16_t", "r6"),
                (0x71368, "resource_id", "uint16_t", "r5"), (0x7136a, "use_actor_position", "uint8_t", "r0"),
                (0x7137a, "position.x", "int16_t", "r1"))),
    ):
        edits[12].update({pc: f"{PARTY}[{index}].{field} = ({value_type}){reg};"
                          for pc, field, value_type, reg in writes})

    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        write_changed(path, source.encode("utf-8"))

    port_result_routines(lifted, {
        0x7e6e8: ("const struct SwdBattleActorPlacement", 48, (0x7e878,), {
            **dict.fromkeys((0x7e6f2, 0x7e70c, 0x7e70e, 0x7e712, 0x7e714, 0x7e718, 0x7e71c, 0x7e720,
                             0x7e724, 0x7e728, 0x7e72c, 0x7e72e, 0x7e732, 0x7e736, 0x7e73a, 0x7e73e,
                             0x7e742, 0x7e746, 0x7e74a, 0x7e74e, 0x7e752, 0x7e756, 0x7e75a, 0x7e75e,
                             0x7e762, 0x7e766, 0x7e76a, 0x7e76e), ""),
            0x7e704: COPY_PLACEMENT,
            0x7e772: "r2 = output->use_actor_position;",
            0x7e7cc: "r2 = output->resource_id;",
        }),
        0x7e8a0: ("const struct SwdBattleActorPlacement", 24, (0x7e9c8,), {
            **dict.fromkeys((0x7e8b2, 0x7e8d6, 0x7e8d8, 0x7e8dc, 0x7e8de, 0x7e8e2, 0x7e8e6, 0x7e8e8,
                             0x7e8ec, 0x7e8f0, 0x7e8f4, 0x7e8f8, 0x7e8fa, 0x7e8fc, 0x7e8fe, 0x7e902,
                             0x7e906, 0x7e90a, 0x7e90e, 0x7e912, 0x7e916), ""),
            0x7e8c6: "r1 = output->resource_id;",
            0x7e8d4: COPY_PLACEMENT,
            0x7e91a: "r3 = output->use_actor_position;",
            0x7e91e: "r2 = output->resource_id;",
        }),
        0x7ec04: ("const struct SwdBattleActorPlacement", 32, (0x7edaa, 0x7eddc), {
            **dict.fromkeys((0x7ec16, 0x7ec1e, 0x7ec20, 0x7ec24, 0x7ec26, 0x7ec28, 0x7ec30, 0x7ec38,
                             0x7ec3c, 0x7ec40, 0x7ec44, 0x7ec46, 0x7ec4a, 0x7ec4c, 0x7ec50, 0x7ec54,
                             0x7ec58, 0x7ec5a, 0x7ec5c, 0x7ec60), ""),
            0x7ec1a: COPY_PLACEMENT,
        }),
    }, (15,))
    return regions
