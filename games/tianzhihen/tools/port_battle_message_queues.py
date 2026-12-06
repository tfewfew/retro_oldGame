"""Lower battle command records and queues to their native C/C++ definitions."""

import re

from port_android import FUNCTION
from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import write_changed


ACTIVE = "swd_active_battle_command"
QUEUE = "swd_battle_commands"
DEFERRED = "swd_deferred_battle_commands"
MESSAGE_QUEUE_BINDINGS = {
    0xdfc5c: ("ActMsg", ACTIVE, 0x10, (
        0x5902c, 0x596c4, 0x59e60, 0x5aa98, 0x5ae7c, 0x5bc10, 0x5d13c, 0x5e0c0,
        0x5ed9c, 0x5ee6c, 0x5f7dc, 0x5ff84, 0x605d0, 0x60994, 0x60cb4, 0x619ec,
        0x646f8, 0x65370, 0x66dec, 0x68800, 0x69d48, 0x72610, 0x7daac, 0x7e5ec, 0x94afc,
    )),
    0xdfc64: ("MsgList", QUEUE, 0x1e0, (
        0x59034, 0x59e5c, 0x5bcc4, 0x5f7ec, 0x5ff70, 0x60a38, 0x653d4, 0x69d40, 0x69f34, 0x7e610,
    )),
    0xdfc88: ("BakMsgList", DEFERRED, 0x1e0, (0x59e4c, 0x5bc70)),
}

PC_RELATIVE_POOLS = {
    0x6a050: (0xdfc64, 0x69f50),
    0x6a0b4: (0xdfc64, 0x6a06a),
    0x6a168: (0xdfc64, 0x6a0c4),
    0x6a1b0: (0xdfc64, 0x6a178),
    0x6a608: (0xdfc64, 0x6a5a4),
    0x6a60c: (0xdfc88, 0x6a5bc),
    0x6a69c: (0xdfc88, 0x6a628),
    0x6a6a0: (0xdfc64, 0x6a64c),
}

ROUTINES = {
    0x69ea4: "swd_send_battle_command(s->r[0], s->r[1]);",
    0x69f3c: "swd_insert_battle_command(s->r[0], s->r[1], (int32_t)s->r[2]);",
    0x6a060: "swd_delete_battle_command(s->r[0]);",
    0x6a0b8: None,
    0x6a170: "s->r[0] = swd_has_battle_command();",
    0x6a598: "swd_defer_battle_command(s->r[0]);",
    0x6a610: "swd_restore_battle_commands(s->r[0]);",
}

RETIRED_ENTRIES = (0x69f9c, 0x69fe2, 0x6a08e, 0x6a0b8, 0x6a0f0, 0x6a11a, 0x6a13e, 0x6a1a4,
                   0x6a5f0, 0x6a678)


def port_battle_message_queues(lifted, module, got):
    regions = retired_damage_regions(module, got, MESSAGE_QUEUE_BINDINGS)
    for pool, (slot, pc) in PC_RELATIVE_POOLS.items():
        if read_word(module.initial, pool, 4) != slot - pc:
            raise ValueError(f"Unexpected battle command displacement at {pool:#x}")

    # GetCommandList has one caller. Its typed output needs no encoded
    # address or continuation after the implementation moves to native C++.
    edits = {
        8: dict.fromkeys((0x58fc0, 0x58ff6, 0x59308, 0x59876, 0x598d8, 0x598ec, 0x598ee, 0x598f0,
                          0x598f6, 0x598f8, 0x598fc), ""),
        9: dict.fromkeys((0x5a956, 0x5ac44, 0x5b01e, 0x5b022, 0x5b024, 0x5b02a, 0x5b02c, 0x5b030,
                          0x5b1aa, 0x5b40a, 0x5b40e, 0x5b414, 0x5b416, 0x5b41a, 0x5b41e, 0x5b422,
                          0x5b426, 0x5b42a, 0x5b42c, 0x5c95e, 0x5cb60, 0x5cd24, 0x5d71e,
                          0x5e2c4, 0x5e2c6, 0x5e552, 0x5e554, 0x5e558, 0x5e642, 0x5e644, 0x5e646,
                          0x5e8fc, 0x5e8fe, 0x5ea5e, 0x5eb46, 0x5ee60, 0x5ee62, 0x5ee64,
                          0x5f5f6, 0x5f65c, 0x5f65e, 0x5f6ba, 0x5f6bc, 0x5f6c4, 0x5f6c8, 0x5faa0,
                          0x5fc24, 0x5fc26, 0x5fe1e), ""),
        10: dict.fromkeys((0x60562, 0x6082e, 0x60a04, 0x60c24, 0x60d7e, 0x64404, 0x647a0, 0x6493a,
                           0x64ab0, 0x64b88, 0x651b4, 0x651d8, 0x651e0, 0x651e6), ""),
        11: dict.fromkeys((0x662ca, 0x662d0, 0x66306, 0x66312, 0x6642a, 0x664b4, 0x664ca, 0x66606,
                           0x666d4, 0x666e2, 0x66a50, 0x66d80, 0x67cbe, 0x68720, 0x68d84, 0x68e00,
                           0x69ab8, 0x69ad4, 0x69c3e, 0x69c42), ""),
        13: {0x721de: ""},
        14: dict.fromkeys((0x7d770, 0x7dcae, 0x7de22, 0x7de26, 0x7de7a), ""),
        19: dict.fromkeys((0x942d8, 0x943c4, 0x94478, 0x9449e, 0x9450e, 0x94568, 0x945c2, 0x94796,
                           0x947f4, 0x94852, 0x948dc, 0x9494a), ""),
    }

    for shard, field, out, pcs in (
        (8, "actor_id", "r9", (0x5931a,)),
        (8, "party_kind", "r3", (0x5930a, 0x59344)),
        (8, "monster_kind", "r3", (0x59312, 0x59630)),
        (9, "scroll_parameter", "r3", (0x5a958, 0x5ac46, 0x5d720, 0x5e564, 0x5ea60)),
        (9, "party_kind", "r3", (0x5e900, 0x5eb48)),
        (9, "monster_kind", "r3", (0x5c96e,)),
        (9, "monster_kind", "r8", (0x5cb62,)),
        (9, "all_targets", "r2", (0x5c960,)),
        (9, "actor_id", "r2", (0x5cd26, 0x5f6ec, 0x5fc2a)),
        (9, "target_count", "r2", (0x5fe24,)),
        (10, "actor_id", "r3", (0x60830, 0x648d4, 0x6493e, 0x64ad2)),
        (10, "actor_id", "r1", (0x60c28, 0x64406)),
        (10, "actor_id", "r2", (0x64bf0,)),
        (10, "party_kind", "r8", (0x60d82,)),
        (10, "party_kind", "r3", (0x62192, 0x6236a, 0x64c02)),
        (10, "all_targets", "r3", (0x60d8c, 0x623a6, 0x62efc)),
        (10, "target_count", "r2", (0x621aa, 0x6237a, 0x62f0a, 0x631b4)),
        (10, "target_count", "r3", (0x623f0,)),
        (11, "actor_id", "r2", (0x69ad8,)),
        (11, "actor_id", "r3", (0x67cc2, 0x67dec, 0x683c6, 0x69c48)),
        (11, "actor_id", "r9", (0x662cc,)),
        (11, "actor_id", "r11", (0x67dac, 0x67f30, 0x67f70, 0x680be, 0x68718, 0x6878e, 0x68924, 0x68cc0)),
        (11, "actor_id", "r1", (0x6896a,)),
        (11, "all_targets", "r5", (0x66308,)),
        (11, "all_targets", "r10", (0x664b6,)),
        (11, "all_targets", "r2", (0x67f42,)),
        (11, "recall", "r5", (0x66316, 0x664c2, 0x6660a, 0x666d6)),
        (11, "party_kind", "r5", (0x66320, 0x6680a)),
        (11, "party_kind", "r8", (0x66614,)),
        (11, "party_kind", "r3", (0x66d84,)),
        (11, "monster_kind", "r5", (0x664ce, 0x666e4)),
        (11, "monster_kind", "r1", (0x67f52,)),
        (11, "monster_kind", "r2", (0x686c0,)),
        (11, "monster_kind", "r3", (0x6813a, 0x68c8a)),
        (11, "monster_kind", "r7", (0x682a8,)),
        (11, "target_count", "r1", (0x66432, 0x66a58)),
        (13, "actor_id", "r2", (0x721e6,)),
        (19, "all_targets", "r3", (0x942dc, 0x943c8, 0x9447c, 0x944a2, 0x94512, 0x9456c, 0x945c6,
                                  0x9479a, 0x947f8, 0x94856, 0x948e0, 0x9494e)),
    ):
        value = f"{ACTIVE}.{field}"
        if field == "scroll_parameter":
            value = f"(uint32_t)(int32_t){value}"
        edits[shard].update({pc: f"{out} = {value};" for pc in pcs})

    for shard, field, value, pcs in (
        (8, "actor_id", "r1", (0x58fc4,)),
        (9, "actor_id", "r2", (0x5b2e0, 0x5cd36)),
        (9, "actor_id", "r8", (0x5f5fa,)),
        (10, "actor_id", "r12", (0x60566,)),
        (10, "actor_id", "r1", (0x64552,)),
        (10, "actor_id", "r8", (0x64a7c,)),
        (10, "actor_id", "r6", (0x65f20,)),
        (10, "actor_category", "(uint16_t)r0", (0x65f24,)),
        (10, "party_kind", "(uint8_t)r6", (0x65f3e,)),
        (10, "recall", "(uint8_t)r7", (0x65f42,)),
        (10, "all_targets", "(uint8_t)r14", (0x65f4a,)),
        (10, "scroll_parameter", "(int16_t)r6", (0x65f52,)),
        (10, "target_count", "r7", (0x65f56,)),
        (10, "target_count", "r2", (0x623be,)),
        (10, "target_count", "r3", (0x621be, 0x623fa)),
        (11, "actor_id", "r1", (0x67ef0, 0x68bf2, 0x68e4e)),
        (11, "actor_id", "r2", (0x680ea,)),
        (11, "actor_id", "r3", (0x6872c, 0x68b9e)),
        (11, "monster_kind", "(uint8_t)r2", (0x68038, 0x68c4e, 0x68de8, 0x68f2a)),
        (11, "monster_kind", "(uint8_t)r0", (0x6865c,)),
        (14, "actor_id", "r5", (0x7d772, 0x7d77a)),
        (14, "actor_id", "r3", (0x7dcb2,)),
        (14, "actor_id", "r7", (0x7de7e,)),
    ):
        edits[shard].update({pc: f"{ACTIVE}.{field} = {value};" for pc in pcs})

    edits[8].update({
        0x58ffa: f"r14 = B + 0x58fffu; memset({QUEUE}, (int)r1, sizeof({QUEUE}));",
        0x5987a: f"r14 = B + 0x5987fu; memset({DEFERRED}, (int)r1, sizeof({DEFERRED}));",
        0x598da: f"r14 = B + 0x598dfu; memset({QUEUE}, (int)r1, sizeof({QUEUE}));",
        0x598f4: f"{ACTIVE} = (SwdBattleCommand){{0}}; (void)ADDS(4u, 4u, 0);",
    })
    edits[9].update({
        0x5b028: f"{ACTIVE} = (SwdBattleCommand){{0}}; (void)ADDS(4u, 4u, 0);",
        0x5b1ae: f"r14 = B + 0x5b1b3u; memset({DEFERRED}, (int)r1, sizeof({DEFERRED}));",
        # This reset keeps the category and target count for each entry.
        0x5b412: f"for (unsigned i = 0; i < SWD_BATTLE_COMMAND_CAPACITY; ++i) {{\n"
                 f"  SwdBattleCommand *command = &{QUEUE}[i];\n"
                 "  command->actor_id = r0;\n"
                 "  command->scroll_parameter = 0;\n"
                 "  command->party_kind = 0;\n"
                 "  command->monster_kind = 0;\n"
                 "  command->all_targets = 0;\n"
                 "  command->recall = 0;\n"
                 "}",
        0x5f660: f"r14 = B + 0x5f665u; memset({QUEUE}, (int)r1, sizeof({QUEUE}));",
        0x5f666: f"{QUEUE}[r6 >> 4].actor_id = r3;",
        0x5f6c0: f"{ACTIVE} = (SwdBattleCommand){{.actor_id = r0, .target_count = 1, "
                 ".actor_category = 1, .party_kind = 1};",
        0x5fab2: f"r2 = {QUEUE}[r3 >> 4].actor_id;",
    })
    edits[10].update({
        0x60a06: f"r14 = B + 0x60a0bu; memset({QUEUE}, (int)r1, sizeof({QUEUE}));",
        0x6238c: f"if ((!fz && fn == fv)) {{ {ACTIVE}.target_count = r3; }}",
        0x62f16: f"if ((!fz && fn == fv)) {{ {ACTIVE}.target_count = r3; }}",
        0x64ab4: f"r14 = B + 0x64ab9u; memset({QUEUE}, (int)r1, sizeof({QUEUE}));",
        0x64b8c: f"r3 = {QUEUE}[0].actor_id;",
        0x651dc: f"{ACTIVE} = (SwdBattleCommand){{.actor_id = r14}};",
    })
    edits[11].update({
        0x68724: f"r14 = B + 0x68729u; {ACTIVE} = (SwdBattleCommand){{0}};",
        0x69aba: f"r3 = {QUEUE}[0].actor_id;",
        0x69c44: f"r14 = B + 0x69c49u; swd_take_battle_command(&{ACTIVE});",
    })
    edits[14].update({
        0x7de28: f"r14 = B + 0x7de2du; memset({QUEUE}, (int)r1, sizeof({QUEUE}));",
        0x7de30: f"{QUEUE}[r5 >> 4].actor_id = r3;",
    })

    pools = "|".join(f"{pool:x}" for _, _, _, addresses in MESSAGE_QUEUE_BINDINGS.values()
                     for pool in addresses)
    obsolete_load = re.compile(rf"^  /\*[0-9a-f]+\*/ /\* =(?:{pools}) \*/ r\d+ = 0x[0-9a-f]+u;\n", re.M)

    def replace_routine(match):
        address = int(match[2], 16)
        if address not in ROUTINES:
            return match[0]
        operation = ROUTINES[address]
        if operation is None:
            return ""
        return (f"{match[0].splitlines()[0]}\n"
                f"void swd_f_{address:08x}(rc_state *s) {{\n"
                "  RC_TICK();\n"
                f"  RC_BLOCK(0x{address:x}u);\n"
                f"  {operation}\n"
                "  rc_return(s);\n"
                "}\n\n")

    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        source = obsolete_load.sub("", source)
        if shard == 11:
            source = FUNCTION.sub(replace_routine, source)
        write_changed(path, source.encode("utf-8"))

    table = lifted / "swd_table.c"
    entries = "|".join(f"{entry | 1:08x}" for entry in RETIRED_ENTRIES)
    source = re.sub(rf"^  \{{0x(?:{entries})u, [^\n]+\n", "", table.read_text(encoding="utf-8"), flags=re.M)
    write_changed(table, source.encode("utf-8"))
    header = lifted / "swd_decls.h"
    source = header.read_text(encoding="utf-8").replace("void swd_f_0006a0b8(rc_state *s);\n", "")
    write_changed(header, source.encode("utf-8"))
    return regions | {(pool, 4) for pool in PC_RELATIVE_POOLS}
