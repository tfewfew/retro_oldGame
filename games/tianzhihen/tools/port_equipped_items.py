"""Store each character's equipped property heads in a native pointer array."""

import re

from port_events import replace_instructions
from port_live_stock_list import include_properties
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


ARRAY = "swd_equipped_items"
ROW = "SWD_EQUIPMENT_SLOTS_PER_ROLE"
SIZE = "SWD_EQUIPPED_ITEM_COUNT"

EQUIPPED_ITEM_BINDINGS = {
    0xdffd8: (
        "body", ARRAY, 0x100,
        ((0xa7d58, 0xa7d28), (0xa8048, 0xa801a), (0xa814c, 0xa806a),
         (0xb6818, 0xb67f0), (0xcd6d4, 0xcd68a),
         *((pc, SWD_GOT_BASE) for pc in (
             0x5bd50, 0x6f030, 0x75c58, 0x9a348, 0x9b9ac, 0xa6944, 0xa6a20, 0xa7260, 0xa7aa8,
             0xa7c54, 0xa7e4c, 0xa8380, 0xa8484, 0xa8564, 0xa8640, 0xa8718, 0xa8868, 0xa8b78,
             0xa8cb8, 0xb3704, 0xb7120, 0xb74b0, 0xbe1f0, 0xccfd8))),
    ),
}


def read(result, index):
    return f"{result} = swd_game_offset({ARRAY}[{index}]);"


def write(index, value):
    return f"{ARRAY}[{index}] = (SwdItemProperty*)swd_game_pointer(m, {value});"


def fields_for_reload(counter, index, initializer):
    return f"{counter} = {initializer};\n{index} = {counter} + 11u;"


EDITS = {
    9: dict.fromkeys((0x5b8fe, 0x5b916, 0x5b938, 0x5b944), ""),
    12: {
        **dict.fromkeys((0x6eb90, 0x6eb9a, 0x6eba2, 0x6ebd0, 0x6ed54, 0x6ed56), ""),
        0x6eba6: read("r3", f"r3 * {ROW} + 7u"),
        0x6ebd4: read("r2", f"r2 * {ROW} + 8u"),
        0x6ed5a: read("r3", "7u"),
        0x6ed7a: read("r3", "8u"),
    },
    13: {
        **dict.fromkeys((0x75b9e, 0x75ba2), ""),
        **{pc: read("r1", "r2") for pc in (0x75bac, 0x75bba, 0x75bca, 0x75bd8, 0x75bde)},
        **{pc: read("r5", "r2") for pc in (0x75be4, 0x75bf0)},
    },
    15: {
        # The battle loader receives a role index in r1 and walks its 16 equipment slots.
        0x7f0ca: f"r5 = r1 * {ROW};",
        0x7f0e8: f"if (r5 >= {SIZE}) goto L_7f1da;",
        0x7f0ea: "",
        **{pc: read("r2", "r5 + r4") for pc in (0x7f0f4, 0x7f100, 0x7f10c, 0x7f118, 0x7f124,
                                                0x7f130, 0x7f14a, 0x7f164)},
        **{pc: read("r3", "r5 + r4") for pc in (0x7f13a, 0x7f154, 0x7f1f0, 0x7f20a, 0x7f21c, 0x7f28c)},
        **{pc: read("r1", "r5 + r4") for pc in (0x7f180, 0x7f27c)},
        0x7f1e2: "r4 += 1u;",
        0x7f232: read("r1", "r5"),
        0x7f244: read("r3", "r5"),
    },
    20: {
        **dict.fromkeys((0x99de6, 0x99e0a, 0x99e0c, 0x99eae, 0x9b582, 0x9b5e8), ""),
        0x99e10: "r6 = 0;",
        0x99e12: read("r3", "r6++"),
        0x99e2c: read("r3", "r6 - 1u"),
        0x99e3e: read("r0", "r6 - 1u"),
        0x99e46: f"{ARRAY}[r6 - 1u] = NULL;",
        0x99e4e: f"(void)ADDS(r6, ~((uint32_t){SIZE}), 1);",
        0x99e50: write("r6 - 1u", "r0"),
        0x99e6e: read("r0", "r10"),
        **{pc: read("r3", "r10") for pc in (0x99e7e, 0x99e86, 0x99e9a, 0x99ebe, 0x99ec8, 0x99efe)},
        0x99e9e: "r10 += 1u;",
        0x99ea8: read("r0", "r10"),
        0x99eee: read("r2", "r10"),
        0x99ef8: read("r2", "r10"),
        0x9b5ec: read("r2", "r1"),
    },
    22: {
        **dict.fromkeys((0xa68e0, 0xa68ea, 0xa69ce, 0xa6fac, 0xa7034, 0xa7038, 0xa70b6,
                         0xa71be, 0xa72d6, 0xa72e6, 0xa72e8, 0xa7456, 0xa7932, 0xa7940, 0xa7942,
                         0xa7a48, 0xa7a50, 0xa7a52, 0xa7a74, 0xa7a90, 0xa7a92), ""),
        0xa68f0: read("r3", "r0"),
        0xa69d8: "r3 = 0u;",
        0xa69da: f"r1 = {SIZE};",
        0xa69de: read("r2", "r3"),
        0xa69e4: "r3 += 1u;",
        0xa70c2: read("r2", "r3"),
        0xa71ca: read("r2", "r0"),
        0xa745e: read("r3", "r3"),
        0xa7a60: read("r3", "r0"),
    },
    23: {
        **dict.fromkeys((0xa7c28, 0xa7c2c, 0xa7d22, 0xa7d24, 0xa7d26, 0xa7dd6, 0xa7dde, 0xa7e12,
                         0xa8008, 0xa8016, 0xa8018, 0xa8058, 0xa8066, 0xa8068, 0xa82a0, 0xa82aa,
                         0xa8434, 0xa8438, 0xa8516, 0xa851a, 0xa85f0, 0xa85f4, 0xa86ca, 0xa86ce,
                         0xa881e, 0xa8822, 0xa88f4, 0xa88fc, 0xa8c26, 0xa8c2a), ""),
        **{pc: read("r0", "r0") for pc in (0xa7c34, 0xa82b4, 0xa843e, 0xa8520, 0xa85fa, 0xa86d4, 0xa882a, 0xa8c32)},
        0xa7d28: f"r6 *= {ROW};",
        0xa7d32: read("r1", "r6 + r4"),
        0xa7d34: "r4 = ADDS(r4, 1u, 0);",
        0xa7d3e: f"(void)ADDS(r4, ~((uint32_t){ROW}), 1);",
        0xa7de6: f"r8 *= {ROW};",
        0xa7dee: "if (!fz) { " + read("r1", "r8 + r4") + " }",
        0xa7e18: f"r8 *= {ROW};",
        0xa7e20: read("r1", "r8 + r4"),
        0xa802c: read("r1", "r3"),
        0xa8076: "r11 = 0u;",
        0xa80ba: read("r3", "r11 + r4"),
        0xa80cc: read("r3", "r11 + r4"),
        0xa80fe: "r4 = ADDS(r4, 1u, 0);",
        0xa8110: f"r11 += {ROW};",
        **{pc: read(register, "r11") for pc, register in (
            (0xa8904, "r3"), (0xa891a, "r2"), (0xa8928, "r0"), (0xa8936, "r2"), (0xa8954, "r2"),
            (0xa895e, "r1"), (0xa8968, "r1"), (0xa896e, "r1"), (0xa8974, "r3"),
        )},
        0xa8994: read("r3", "r0"),
        0xa8a2a: read("r0", "r0"),
        0xa8b02: read("r3", "r0"),
    },
    25: {
        **dict.fromkeys((0xb326e, 0xb3288, 0xb3546, 0xb67ea, 0xb67ec, 0xb67ee), ""),
        0xb3296: read("r1", "r3"),
        0xb3348: read("r3", "r1"),
        **{pc: read("r3", "r8") for pc in (0xb339e, 0xb33e8, 0xb3432, 0xb347c, 0xb34c6)},
        0xb3510: read("r0", "r8"),
        0xb3550: read("r4", "r2"),
        0xb356a: read("r4", "r2"),
        0xb67f0: "r3 = UINT32_MAX;",
        0xb67f2: f"r4 = {SIZE} - 1u;",
        0xb67fa: read("r2", "++r3"),
    },
    26: {
        **dict.fromkeys((0xb6fcc, 0xb6fd0, 0xb729c), ""),
        0xb6fd2: "r5 = 0u;",
        **{pc: read("r3", f"r5 + {i}u") for i, pc in enumerate(range(0xb6fde, 0xb70cf, 0x10))},
        0xb70de: f"r5 = ADDS(r5, {ROW}, 0);",
        0xb72a4: "r6 = 0u;",
        0xb72fa: read("r1", "r6 + r4"),
        0xb72fe: "r4 = ADDS(r4, 1u, 0);",
        0xb7306: f"(void)ADDS(r4, ~((uint32_t){ROW}), 1);",
        0xb7342: "r3 = swd_lookup_equipment_types[r4];",
        0xb734a: "if (!fz) { " + read("r1", "r6 + r4") + " }",
        0xb735c: "",
        0xb7470: f"r6 = ADDS(r6, {ROW}, 0);",
    },
    27: {
        **dict.fromkeys((0xbd96a, 0xbd978), ""),
        **{pc: read(register, "r3") for pc, register in (
            (0xbd982, "r1"), (0xbd994, "r3"), (0xbd9b2, "r3"), (0xbd9ca, "r0"), (0xbd9de, "r2"),
            (0xbd9e6, "r2"), (0xbd9ec, "r2"), (0xbd9f2, "r1"), (0xbda14, "r3"),
        )},
    },
    29: {
        **dict.fromkeys((0xcccf4, 0xcccf8, 0xccd02, 0xccd50, 0xccd98, 0xccde0, 0xcce28), ""),
        0xcccfc: f"r6 = {SIZE};",
        0xccd00: "r5 = 0u;",
        0xccd04: read("r0", "r5++"),
        0xccd1e: read("r0", "r5 - 1u"),
        0xccd30: read("r0", "r5 - 1u"),
        0xccd38: f"{ARRAY}[r5 - 1u] = NULL;",
        0xccd42: write("r5 - 1u", "r0"),
        # The map stores eleven default equipment IDs for each character.
        0xccd4c: fields_for_reload("r11", "r6", "0u"),
        0xccd94: fields_for_reload("r11", "r6", ROW),
        0xccddc: fields_for_reload("r11", "r6", f"2u * {ROW}"),
        0xcce24: fields_for_reload("r9", "r10", f"3u * {ROW}"),
        **{pc: read("r0", "r11") for pc in (0xccd6a, 0xccdb2, 0xccdfa)},
        **{pc: write("r11++", "r3") for pc in (0xccd76, 0xccdbe, 0xcce06)},
        0xcce42: read("r0", "r9"),
        0xcce4e: write("r9++", "r3"),
    },
    30: {
        **dict.fromkeys((0xcd682, 0xcd686), ""),
        0xcd688: "r5 = 0u;",
        0xcd68a: f"r6 = {SIZE};",
        0xcd68e: read("r3", "r5++"),
        0xcd6a8: read("r3", "r5 - 1u"),
        0xcd6ba: read("r0", "r5 - 1u"),
        0xcd6c2: f"{ARRAY}[r5 - 1u] = NULL;",
    },
}


def port_equipped_items(lifted, module, got):
    regions = menu_array_regions(module, got, EQUIPPED_ITEM_BINDINGS)
    for shard, edits in EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = include_properties(path.read_text(encoding="utf-8"))
        write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    legacy = re.compile(r"\b(?:0x129bb4u|0xfffff300u)\b|/\* body \*/")
    for path in lifted.glob("swd_funcs_*.c"):
        if legacy.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy equipped item access in {path.name}")
    return regions
