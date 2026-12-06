"""Move battle field and item working records to native game objects."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


BATTLE_STORAGE_BINDINGS = {
    0xdffbc: ("ftf", "swd_battle_field", 0x3c84, ((0x2b460, SWD_GOT_BASE), (0x5bd0c, SWD_GOT_BASE))),
    0xdffc8: ("mdatas", "swd_monster_item_data", 0xa8, ((0x5bd28, SWD_GOT_BASE), (0x5d110, SWD_GOT_BASE))),
    0xe004c: ("tItem", "swd_battle_selected_item", 0xa8, tuple((pc, SWD_GOT_BASE) for pc in (
        0x5d1e0, 0x61a44, 0x75ad0, 0x75c44, 0x789c8, 0x796b8,
    ))),
    0xe0178: ("cf", "swd_auxiliary_file", 0x7c, ((0x2b464, SWD_GOT_BASE),)),
}

GHOST_STORAGE_BINDINGS = {
    0xdfa28: ("gGHOST", "swd_current_ghost", 0x148, (
        *((pc, SWD_GOT_BASE) for pc in (0x5c120, 0x9a318, 0x9ba10, 0xa1680, 0xaa13c,
                                        0xaa79c, 0xb5f88, 0xb62d0, 0xc2e54, 0xd13d8, 0xd19a8)),
        (0xa92e4, 0xa9122), (0xaa5b0, 0xaa446), (0xab7a4, 0xab748),
        (0xaba04, 0xab7b8), (0xabb2c, 0xaba46),
    )),
}


def apply_storage_edits(lifted, edits):
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        for header in ("swd_game_objects.h", "swd_runtime.h"):
            include = f'#include "{header}"\n'
            if include not in source:
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))


def port_battle_storage(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_STORAGE_BINDINGS)
    selected_item = "swd_game_offset(swd_battle_selected_item)"
    clear_monster_item = "*swd_monster_item_data = (SwdBattleItemData){0};"
    first_loader = "((SwdBattleField*)(m + r5))->index"
    field_loader = "((SwdBattleField*)(m + r7))->index"

    edits = {
        9: {
            **dict.fromkeys((0x5b5c6, 0x5b68a, 0x5b6a0, 0x5b6a4, 0x5b6f6, 0x5c784, 0x5c790, 0x5d078), ""),
            0x5b5ce: "r5 = swd_game_offset(swd_battle_field);",
            0x5b6f8: f"r14 = B + 0x5b6fdu; {clear_monster_item}",
            0x5c78c: "r9 = swd_game_offset(swd_monster_item_data);",
            0x5c792: f"r14 = B + 0x5c797u; {clear_monster_item}",
            0x5d07a: f"r6 = {selected_item};",
        },
        10: {0x61202: "", 0x61208: f"r8 = {selected_item};"},
        11: {
            **dict.fromkeys((0x6acf0, 0x6acf2, 0x6ad00, 0x6ad52, 0x6ad54, 0x6ad5e, 0x6ad62,
                             0x6ad78, 0x6ad7c, 0x6ad98), ""),
            0x6acf8: "r14 = B + 0x6acfdu; r0 = (uint32_t)swd_store_transfer_count("
                     f"swd_read_file(swd_load_stream(sp + 0x30u), &{first_loader}, sizeof(SwdBattleFieldIndex)), "
                     "swd_game_pointer(m, r3));",
            0x6acfc: f"r3 = swd_game_offset({first_loader}.group_counts);",
            0x6ad5a: "r14 = B + 0x6ad5fu; r0 = (uint32_t)swd_store_transfer_count("
                     f"swd_read_file(swd_load_stream(sp + 0x48u), &{field_loader}, sizeof(SwdBattleFieldIndex)), "
                     "swd_game_pointer(m, r3));",
            0x6ad66: f"r3 = (uint32_t)(int32_t){field_loader}.group_counts[r11];",
            0x6ad84: f"r3 = (uint32_t)(int32_t){field_loader}.group_counts[r4 - 1u];",
            0x6ad9e: f"r1 = {field_loader}.record_indices[r6];",
        },
        13: {
            **dict.fromkeys((0x7598e, 0x759f0, 0x75b66), ""),
            0x7599a: f"r9 = {selected_item};",
            0x759f4: f"r7 = {selected_item};",
            0x75b6c: f"r4 = {selected_item};",
        },
        14: {
            0x78762: "", 0x78764: f"r6 = {selected_item};",
            0x79472: "", 0x79474: f"r6 = {selected_item};",
        },
    }

    apply_storage_edits(lifted, edits)
    return regions


def port_ghost_storage(lifted, module, got):
    regions = menu_array_regions(module, got, GHOST_STORAGE_BINDINGS)
    offset = "swd_game_offset(swd_current_ghost)"
    edits = {
        9: {
            0x5be2e: "", 0x5be3a: "",
            0x5be4c: "swd_current_ghost->kind = (uint16_t)r2; swd_current_ghost->field_10a = (uint16_t)(r2 >> 16);",
            0x5be52: "swd_current_ghost->field_10c = r2;",
            0x5be60: f"r2 = {offset};",
        },
        20: {0x99bce: "", 0x99bd4: f"r4 = {offset};", 0x9b94c: "", 0x9b950: f"r0 = {offset};"},
        21: {
            **dict.fromkeys((0xa1322, 0xa1326, 0xa1328), ""),
            **dict.fromkeys((0xa132c, 0xa13b4, 0xa13e6, 0xa145c, 0xa14d4, 0xa154c), f"r0 = {offset};"),
        },
        23: {
            **dict.fromkeys((0xa911a, 0xa911e, 0xa9120, 0xaa01c, 0xaa032, 0xaa03c, 0xaa416,
                             0xaa420, 0xaa440, 0xaa442, 0xaa444, 0xaa446, 0xaa72c, 0xab740,
                             0xab744, 0xab746, 0xab7ac, 0xab7b4, 0xab7b6, 0xaba3c, 0xaba42), ""),
            0xaa040: "r0 = swd_current_ghost->magic_ids[4]; r1 = swd_current_ghost->magic_ids[5]; "
                     "r2 = swd_current_ghost->magic_ids[6];",
            0xaa44c: f"r0 = {offset};",
            0xaa738: f"r5 = {offset};",
            0xaba44: f"r0 = {offset};",
        },
        25: {0xb5678: "", 0xb5680: f"r0 = {offset};", 0xb6216: "", 0xb621a: f"r0 = {offset};"},
        27: {0xc2ac6: "", 0xc2acc: f"r0 = {offset};"},
        31: {0xd15c4: "", 0xd15ca: ""},
    }
    fields = {0xbc: "field_bc", 0xc0: "field_c0", 0xc4: "field_c4", 0xc8: "field_c8", 0x110: "field_110"}
    fields.update({0xf0 + index * 4: f"stats[{index}]" for index in range(5)})
    fields.update({0x118 + index * 4: f"magic_ids[{index}]" for index in range(7)})
    # These bounded regions track a single receiver register from its original load.
    for shard, start, end, register in ((23, 0xa9124, 0xa92dc, "r8"), (23, 0xab748, 0xab798, "r3"),
                                        (23, 0xab7bc, 0xab9f8, "r4"), (31, 0xd15ce, 0xd15f8, "r9")):
        source = (lifted / f"swd_funcs_{shard:03}.c").read_text(encoding="utf-8")
        field_access = rf"\(\({register} \+ (0x[0-9a-f]+)u\)"

        def load(match):
            return f"swd_current_ghost->{fields[int(match[1], 16)]}"

        def store(match):
            return f"swd_current_ghost->{fields[int(match[1], 16)]} = {match[2]}"

        for pc_text, line in re.findall(r"^  /\*([0-9a-f]+)\*/ (.*)$", source, re.M):
            pc = int(pc_text, 16)
            if start <= pc <= end:
                rewritten = re.sub(rf"LD32{field_access}\)", load, line)
                rewritten = re.sub(rf"ST32{field_access}, (r\d+)\)", store, rewritten)
                if rewritten != line:
                    edits[shard][pc] = rewritten

    apply_storage_edits(lifted, edits)
    return regions
