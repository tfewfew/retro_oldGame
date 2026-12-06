"""Access both key maps directly and preserve the saved scancode layout."""

import re

from layout_ir import COMMENT
from port_events import replace_instructions
from port_scalar_globals import COMPARE_IMMEDIATE
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


KEY_MAPPING_BINDINGS = {
    0xdf884: ("gkeyMapping", "swd_key_mapping", 64, {
        0x4af88: SWD_GOT_BASE, 0x4b004: 0x4afaa, 0x545fc: SWD_GOT_BASE,
        0x54cdc: SWD_GOT_BASE, 0xb4800: SWD_GOT_BASE, 0xb5f94: SWD_GOT_BASE,
        0xcf718: SWD_GOT_BASE, 0xcf86c: 0xcf81a, 0xcf8cc: 0xcf87c,
        0xcfa64: SWD_GOT_BASE,
    }),
    0xe096c: ("KeyText", "swd_key_labels", 64, {
        0xb42a0: 0xb41cc, 0xb5f58: SWD_GOT_BASE,
    }),
    0xe09a4: ("gkeyMappingTEMP", "swd_pending_key_mapping", 64, {
        0xb4804: SWD_GOT_BASE, 0xb5f5c: SWD_GOT_BASE,
    }),
    0xe09b0: ("KeySerial", "swd_key_label_actions", 32, {0xb5f54: SWD_GOT_BASE}),
    0xe09b8: ("tempStoreKey", None, 4, {0xb62d8: SWD_GOT_BASE}),
}
KEY_LABEL_ACTION_SLOT = 0xe09b0


KEY_SCAN = {
    **dict.fromkeys((0x4ae12, 0x4ae1a, 0x4ae1c, 0x4afa0, 0x4afa6, 0x4afa8), ""),
    0x4ae22: "(void)ADDS(r4, ~(uint32_t)SWD_KEY_MAPPING_COUNT, 1);",
    0x4ae26: "r5 = swd_key_mapping[r4];",
    0x4afaa: "r3 = UINT32_MAX;",
    0x4afac: "r4 = SWD_KEY_MAPPING_COUNT - 1u;",
    0x4afb8: "r1 = swd_key_mapping[++r3];",
}

KEY_MENU = {
    # Reset, back up or apply the pending table as a unit.
    **dict.fromkeys((0xb4672, 0xb4674, 0xb4676, 0xb4678, 0xb467a, 0xb467c,
                     0xb4684, 0xb4686, 0xb468a, 0xb468e, 0xb4690, 0xb4694,
                     0xb4696, 0xb469a, 0xb469c, 0xb46a0, 0xb46a2, 0xb46a4,
                     0xb46bc, 0xb46be, 0xb46c0, 0xb46c4, 0xb46c6, 0xb46cc,
                     0xb46ce, 0xb46d0, 0xb46d4, 0xb46d6, 0xb46da, 0xb46de, 0xb46e2,
                     0xb46e6, 0xb4702, 0xb4704, 0xb470c, 0xb470e, 0xb4710,
                     0xb4716, 0xb4718, 0xb471c, 0xb471e, 0xb4722, 0xb4724,
                     0xb4728, 0xb472a, 0xb472c), ""),
    0xb468c: "memcpy(swd_pending_key_mapping, swd_key_mapping, sizeof(swd_key_mapping));",
    0xb46ca: "memcpy(swd_key_mapping, swd_pending_key_mapping, sizeof(swd_key_mapping));",
    0xb4714: "memcpy(swd_pending_key_mapping, swd_key_mapping, sizeof(swd_key_mapping));",
    # The key configuration dialog saved the pending table address in a private
    # stack word. The same word is reused for other objects in later dialogs.
    **dict.fromkeys((0xb5470, 0xb5484, 0xb5492, 0xb5494, 0xb56b6, 0xb56bc,
                     0xb56d4, 0xb572c, 0xb5740, 0xb5756, 0xb576c, 0xb5780,
                     0xb5792, 0xb57a8, 0xb57be, 0xb57d4, 0xb57ea, 0xb5800,
                     0xb5816, 0xb582c, 0xb5842, 0xb5858, 0xb586e, 0xb5880,
                     0xb6174, 0xb6240), ""),
    0xb56c2: "r3 = swd_key_mapping[r0];",
    **{pc: "r3 = swd_pending_key_mapping[r3];" for pc in (0xb54c4, 0xb617a)},
    0xb5782: "r3 = swd_pending_key_mapping[r0];",
    0xb56d6: "r3 = swd_pending_key_mapping[r7];",
    **{pc: "r3 = swd_pending_key_mapping[r1];" for pc in (
        0xb5730, 0xb5746, 0xb575c, 0xb5772, 0xb5798, 0xb57ae, 0xb57c4,
        0xb57da, 0xb57f0, 0xb5806, 0xb581c, 0xb5832, 0xb5848, 0xb585e, 0xb5872,
    )},
    **{pc: "swd_pending_key_mapping[r7] = (uint16_t)r6;" for pc in (0xb588a, 0xb6248)},
    0xb6244: "swd_pending_key_mapping[r1] = (uint16_t)r14;",
    # The label and action tables are parallel. The action code selects the
    # corresponding entry in the active or pending scancode table.
    **dict.fromkeys((0xb41ba, 0xb41c8, 0xb41ca, 0xb5468, 0xb546c, 0xb5474, 0xb5478,
                     0xb547c, 0xb547e, 0xb5480, 0xb5488, 0xb5490, 0xb56ba, 0xb56cc,
                     0xb5724, 0xb573e, 0xb5754, 0xb576a, 0xb5790, 0xb57a6, 0xb57bc,
                     0xb57d2, 0xb57e8, 0xb57fe, 0xb5814, 0xb582a, 0xb5840, 0xb5856,
                     0xb586c, 0xb6172, 0xb622a, 0xb623a, 0xb6242), ""),
    **{pc: f"swd_key_labels[{index}] = (const char*)swd_game_pointer(m, r0);"
       for index, pc in enumerate((0xb41cc, 0xb41d6, 0xb41e0, 0xb41ea, 0xb41f4, 0xb41fe,
                                   0xb4208, 0xb4212, 0xb421c, 0xb4226, 0xb4230, 0xb423a,
                                   0xb4244, 0xb424e, 0xb4258, 0xb4262))},
    0xb548e: "r5 = UINT32_MAX;",
    0xb549c: "++r5; r6 = swd_game_offset(swd_key_labels[r5]);",
    0xb54b6: "r3 = swd_key_label_actions[r5];",
    0xb56c0: "r0 = swd_key_label_actions[4];",
    0xb56d0: "r7 = swd_key_label_actions[r2];",
    0xb6176: "r3 = swd_key_label_actions[r3];",
    **{pc: f"r1 = swd_key_label_actions[{index}];" for index, pc in enumerate((
        0xb5728, 0xb5744, 0xb575a, 0xb5770, None, 0xb5796, 0xb57ac, 0xb57c2,
        0xb57d8, 0xb57ee, 0xb5804, 0xb581a, 0xb5830, 0xb5846, 0xb585c, 0xb5870,
    )) if pc is not None},
}

KEY_REGISTRY = {
    # These three copies serialize or restore exactly 32 little-endian scancodes.
    **dict.fromkeys((0xcf65e, 0xcf6a2, 0xcf6a6, 0xcf6ae, 0xcf6b0, 0xcf6b4,
                     0xcf6b6, 0xcf6ba, 0xcf6be, 0xcf6c0, 0xcf6c4, 0xcf6c8,
                     0xcf6cc, 0xcf6d0, 0xcf812, 0xcf814, 0xcf816, 0xcf818,
                     0xcf81a, 0xcf81e, 0xcf824, 0xcf826, 0xcf82a, 0xcf82c,
                     0xcf830, 0xcf834, 0xcf836, 0xcf83a, 0xcf83e, 0xcf842, 0xcf846,
                     0xcf9ae, 0xcf9b4, 0xcf9d2, 0xcfa28, 0xcfa2a, 0xcfa2e,
                     0xcfa30, 0xcfa34, 0xcfa38, 0xcfa3a, 0xcfa3e, 0xcfa42,
                     0xcfa46, 0xcfa4a), ""),
    0xcf6aa: "memcpy(swd_game_pointer(m, r1), swd_key_mapping, sizeof(swd_key_mapping));",
    0xcf820: "memcpy(swd_game_pointer(m, r6) + LD32(sp + 4u), swd_key_mapping, sizeof(swd_key_mapping));",
    0xcfa26: "memcpy(swd_key_mapping, swd_game_pointer(m, r6) + 0x16u, sizeof(swd_key_mapping));",
    **dict.fromkeys((0xcf874, 0xcf878, 0xcf87a, 0xcf87c,
                     0xcf90c, 0xcf912, 0xcf914, 0xcf916), ""),
    0xcf87e: "r14 = B + 0xcf883u; memset(swd_key_mapping, 0, sizeof(swd_key_mapping));",
    0xcf918: "r14 = B + 0xcf91du; memset(swd_key_mapping, 0, sizeof(swd_key_mapping));",
    **{pc: f"swd_key_mapping[{index}] = (uint16_t){register};" for pc, index, register in (
        (0xcf886, 0, "r2"), (0xcf888, 1, "r3"), (0xcf88e, 2, "r2"), (0xcf890, 3, "r3"),
        (0xcf896, 4, "r2"), (0xcf898, 5, "r3"), (0xcf89e, 6, "r2"), (0xcf8a0, 7, "r3"),
        (0xcf8a6, 8, "r2"), (0xcf8a8, 9, "r3"), (0xcf8ae, 10, "r2"), (0xcf8b0, 12, "r3"),
        (0xcf8b6, 16, "r2"), (0xcf8b8, 17, "r3"), (0xcf8be, 18, "r2"), (0xcf8c0, 19, "r3"),
        (0xcf8c6, 15, "r2"), (0xcf8c8, 14, "r3"),
    )},
}


def port_key_mapping(lifted, module, got):
    regions = set()
    old_addresses = set()
    for slot, (symbol, _, size, pools) in KEY_MAPPING_BINDINGS.items():
        entry = got[slot]
        if (entry.symbol != symbol or entry.size != size or
                (slot != KEY_LABEL_ACTION_SLOT and read_word(module.initial, entry.target, size))):
            raise ValueError(f"Unexpected key mapping storage for {symbol}")
        aliases = {address for address in module.initial
                   if entry.target <= read_word(module.initial, address, 4) - module.base < entry.target + entry.size}
        if aliases != {slot}:
            raise ValueError(f"Unexpected static key mapping references for {symbol}: {sorted(aliases)}")
        regions.update(((slot, 4), (entry.target, size)))
        old_addresses.update((slot, entry.target))
        for pool, base in pools.items():
            displacement = (slot - base) & 0xffffffff
            if read_word(module.initial, pool, 4) != displacement:
                raise ValueError(f"Unexpected key mapping displacement at {pool:#x}")
            old_addresses.add(displacement)
            regions.add((pool, 4))

    for shard, edits in {
        6: KEY_SCAN,
        7: {0x53baa: "", 0x53bb0: "", 0x53bb2: "r1 = swd_key_mapping[16];"},
        8: {
            0x54bdc: "", 0x54bec: "", 0x54bf4: "r3 = UINT32_MAX;",
            0x54bf6: "r0 = SWD_KEY_MAPPING_COUNT - 1u;",
            0x54bf8: "r1 = swd_key_mapping[++r3];",
        },
        25: KEY_MENU,
        30: KEY_REGISTRY,
    }.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_input.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n',
                                    '#include "swd_decls.h"\n#include "swd_input.h"\n', 1)
        if shard == 25:
            labels = got[KEY_LABEL_ACTION_SLOT]
            count = labels.size // 2
            actions = [read_word(module.initial, labels.target + 2 * index, 2) for index in range(count)]
            numbers = ", ".join(map(str, actions))
            declarations = (f"static const uint16_t swd_key_label_actions[{count}] = {{{numbers}}};\n"
                            f"static const char* swd_key_labels[{count}];\n\n")
            first = source.index("/* _Z", source.index('#include "swd_decls.h"'))
            source = source[:first] + declarations + source[first:]
        write_changed(path, source.encode("utf-8"))

    old = "|".join(f"{address:x}" for address in sorted(old_addresses))
    for path in lifted.glob("swd_funcs_*.c"):
        code = COMPARE_IMMEDIATE.sub("", COMMENT.sub("", path.read_text(encoding="utf-8")))
        if match := re.search(rf"\b0x0*(?:{old})u\b", code):
            raise ValueError(f"Old key mapping address {match[0]} in {path.name}")
    return regions
