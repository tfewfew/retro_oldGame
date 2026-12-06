"""Load the battle field resource into the named record used by the engine."""

from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from source_inputs import write_changed


FIELD_RECORD = "swd_battle_field_record"
FIELD_RECORD_BINDINGS = {
    0xdfb20: ("ffd", FIELD_RECORD, 0x1ec, (0x576e4, 0x59e70, 0x5bd14, 0x7bf8c)),
}


def port_battle_field_record(lifted, module, got):
    regions = retired_damage_regions(module, got, FIELD_RECORD_BINDINGS)
    edits = {
        8: {
            **dict.fromkeys((0x57682, 0x5768a, 0x5768c, 0x59926, 0x59936), ""),
            0x5768e: f"r2 = (uint32_t){FIELD_RECORD}.background_object_x[r5];",
            0x5769c: f"r14 = (uint16_t){FIELD_RECORD}.background_object_files[r5 - 1u];",
            0x576a0: f"r3 = (uint32_t){FIELD_RECORD}.background_object_y[r5 - 1u];",
            0x59938: f"r14 = B + 0x5993du; {FIELD_RECORD} = (SwdBattleFieldRecord){{0}};",
        },
        9: {
            **dict.fromkeys((0x5b5e0, 0x5b5ea, 0x5b5f0, 0x5b6ba, 0x5b6fc, 0x5b700, 0x5b708,
                             0x5b71a, 0x5b74a, 0x5b752), ""),
            0x5b5f2: "r14 = B + 0x5b5f7u; CALL_WITH_OUTPUT(swd_f_0006ad1c_body, "
                     f"B + 0x6ad1du, B + 0x5b5f7u, &{FIELD_RECORD});",
            0x5b5fa: f"r3 = {FIELD_RECORD}.monster_count;\n"
                     "if (r3 > SWD_BATTLE_MONSTER_CAPACITY) r3 = SWD_BATTLE_MONSTER_CAPACITY;",
            0x5b60a: f"r1 = {FIELD_RECORD}.background_object_count;\n"
                     "if (r1 > SWD_BATTLE_BACKGROUND_OBJECT_COUNT) r1 = SWD_BATTLE_BACKGROUND_OBJECT_COUNT;",
            0x5b66a: f"r0 = {FIELD_RECORD}.background_id;",
            0x5b6c8: f"r1 = {FIELD_RECORD}.monster_hidden[r6];",
            0x5b70e: f"r2 = (uint32_t){FIELD_RECORD}.monster_y[r4];",
            0x5b716: f"r1 = (uint32_t){FIELD_RECORD}.monster_x[r4];",
            0x5b72a: f"r2 = (uint16_t){FIELD_RECORD}.monster_initial_actions[r4];",
            0x5b758: f"r2 = (uint16_t){FIELD_RECORD}.monster_initial_actions[r6];",
        },
        11: {
            0x6ad26: "",
            0x6ad90: "r4 = (uint32_t)sizeof(*output);",
            0x6adae: "",
            0x6adb0: "",
            0x6adb6: "r14 = B + 0x6adbbu; r0 = (uint32_t)swd_store_transfer_count("
                     "swd_read_file(swd_load_stream(sp + 0x48u), output, sizeof(*output)), swd_game_pointer(m, r3));",
        },
        14: {
            0x7b376: "",
            0x7b382: "",
            0x7b384: f"r0 = {FIELD_RECORD}.background_id;",
        },
    }

    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        if shard == 11:
            source = source.replace("void swd_f_0006ad1c(rc_state *s) {",
                                    "void swd_f_0006ad1c_body(rc_state *s, SwdBattleFieldRecord *output) {", 1)
        write_changed(path, source.encode("utf-8"))

    header = lifted / "swd_decls.h"
    source = header.read_text(encoding="utf-8").replace(
        "void swd_f_0006ad1c(rc_state *s);",
        "struct SwdBattleFieldRecord;\n"
        "void swd_f_0006ad1c_body(rc_state *s, struct SwdBattleFieldRecord *output);",
        1,
    )
    write_changed(header, source.encode("utf-8"))
    table = lifted / "swd_table.c"
    source = table.read_text(encoding="utf-8")
    write_changed(table, "".join(line for line in source.splitlines(keepends=True)
                                 if "0x0006ad1du, swd_f_0006ad1c," not in line).encode("utf-8"))
    return regions
