"""Read battle item attributes without allocating the inventory help text."""

import re

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


# These receivers use item names, attributes and action IDs. Help text is
# displayed by the inventory and shop calls to ReadItemData.
BATTLE_ITEM_READS = {
    0x7e8ca, 0x7ea00, 0x7eaa0, 0x801f6, 0x85728, 0x857e8, 0x8588e, 0x8592c, 0x85992,
    0x859c4, 0x859fa, 0x85a2e, 0x85dac, 0x864d8, 0x86a6a, 0x86b20, 0x876b2, 0x87b1e,
    0x87b58, 0x87b8a, 0x95d66, 0x9601e, 0x96148, 0x96216, 0x962c2, 0x96356,
}
BATTLE_ITEM_RELEASES = {
    0x7e8d0, 0x7ea06, 0x7eaa6, 0x801fc, 0x8572e, 0x857ee, 0x85894, 0x85932, 0x85998,
    0x859ca, 0x85a00, 0x85a34, 0x85db2, 0x864de, 0x86ab6, 0x86b46, 0x95d6c, 0x96060,
    0x96102, 0x962c8,
}

# The original constants also appear elsewhere as ordinary field offsets.
# Rebase only addresses passed to ReadItemData and their interior aliases.
ROLE_ITEM_ADDRESSES = {
    0x7e9f4: ((0x7e9f6, "r5", "r0", "command_item", " - 0x38u"),),
    0x856f0: (
        (0x8571a, "r5", "r4", "command_item", " - 0x38u"),
        (0x85722, "r6", "r4", "command_item", " + 8u"),
    ),
    0x85794: (
        (0x857da, "r7", "r0", "command_item", " - 0x38u"),
        (0x857e2, "r8", "r0", "command_item", " + 8u"),
        (0x85878, "r6", "r4", "command_item", " - 0x38u"),
        (0x85884, "r8", "r4", "command_item", " + 8u"),
        (0x85916, "r6", "r4", "command_item", " - 0x38u"),
        (0x85922, "r8", "r4", "command_item", " + 8u"),
    ),
    0x85d3c: ((0x85da0, "r10", "r4", "command_item", ""), (0x85da4, "r11", "r4", "command_item", " + 8u")),
    0x876a4: ((0x876a6, "r5", "r0", "base_stats", ""),),
    0x87af4: ((0x87b18, "r4", "r5", "base_stats", ""), (0x87b52, "r8", "r0", "base_stats", "")),
    0x87b64: ((0x87b84, "r6", "r0", "base_stats", ""),),
    0x95a7c: ((0x95d5c, "r9", "r4", "base_stats", ""), (0x962b8, "r10", "r4", "base_stats", "")),
}


ITEM_READER = 0x883c8
ROLE_DESTRUCTOR = 0x896fc
KEEPER_ITEM_SLOT = 0xe0308
KEEPER_ITEM_BINDING = "swd_keeper_item_data"
BATTLE_DROP_BINDINGS = {
    0xdfe44: ("DropId", "item_id", 20, (0x5a434, 0x762e8, 0x7bfc4)),
    0xdfe48: ("DropNumber", "quantity", 20, (0x5a438, 0x762f4, 0x774e0, 0x7bfcc, 0x7e5f0)),
    0xdfe4c: ("pIname", "name", 40, (0x5a43c, 0x762f0, 0x774dc, 0x77888, 0x7bfd0)),
}

ITEM_CALL = re.compile(
    r"^  /\*([0-9a-f]+)\*/ (r14 = B \+ 0x[0-9a-f]+u;) CALL\("
    r"swd_f_000(883c8|89490), B \+ 0x[0-9a-f]+u, B \+ 0x[0-9a-f]+u\);$", re.M,
)


def port_keeper_item(lifted, module, got):
    record = got[KEEPER_ITEM_SLOT]
    if record.symbol != "sItem" or record.size != 0xa8 or read_word(module.initial, record.target, record.size):
        raise ValueError("Unexpected keeper item storage")
    pools = {0x89504: 0x894d2, 0x895f8: 0x89522, 0x89650: 0x89616, 0x89654: 0x89636}
    for pool, base in pools.items():
        if read_word(module.initial, pool, 4) != KEEPER_ITEM_SLOT - base:
            raise ValueError(f"Unexpected keeper item displacement at {pool:#x}")

    edits = dict.fromkeys((0x894c8, 0x894ce, 0x894d0, 0x894dc, 0x894de,
                          0x8951a, 0x8951e, 0x89520, 0x89528, 0x8952a,
                          0x89610, 0x89612, 0x89614, 0x8961c, 0x8961e,
                          0x89630, 0x89632, 0x89634, 0x8963c, 0x8963e), "")
    for pc, resume in ((0x894d8, 0x894dd), (0x89524, 0x89529), (0x89618, 0x8961d), (0x89638, 0x8963d)):
        edits[pc] = (f"r14 = B + {resume:#x}u; "
                     f"CALL(swd_read_battle_item_data, B + 0x883c9u, B + {resume:#x}u);")
    for pc in (0x894d6, 0x89522, 0x89616, 0x89636):
        edits[pc] = f"r0 = swd_game_offset({KEEPER_ITEM_BINDING});"
    rate = f"{KEEPER_ITEM_BINDING}->attributes[SWD_ITEM_KEEPER_RATE]"
    maximum = f"{KEEPER_ITEM_BINDING}->attributes[SWD_ITEM_MAX_EXPERIENCE]"
    edits.update({
        0x894e4: f"r1 = {rate};",
        0x89546: f"r3 = {maximum};",
        0x89550: f"if (fc) {{ r7 = {maximum}; }}",
        0x895a8: f"r2 = {maximum};",
        0x895b2: f"if (fc) {{ r7 = {maximum}; }}",
        0x89622: f"r3 = {maximum};",
        0x89642: f"r3 = {maximum};",
    })
    path = lifted / "swd_funcs_017.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    write_changed(path, source.encode("utf-8"))
    return {(KEEPER_ITEM_SLOT, 4), (record.target, record.size), *((pool, 4) for pool in pools)}


def port_battle_drops(lifted, module, got):
    regions = set()
    for slot, (symbol, _, size, pools) in BATTLE_DROP_BINDINGS.items():
        record = got[slot]
        if record.symbol != symbol or record.size != size or read_word(module.initial, record.target, size):
            raise ValueError(f"Unexpected battle drop storage for {symbol}")
        aliases = {address for address in module.initial
                   if record.target <= read_word(module.initial, address, 4) - module.base < record.target + size}
        if aliases != {slot}:
            raise ValueError(f"Unexpected battle drop aliases for {symbol}: {sorted(map(hex, aliases))}")
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Unexpected battle drop displacement at {pool:#x}")
        regions.update(((slot, 4), (record.target, size), *((pool, 4) for pool in pools)))

    changes = {
        "swd_funcs_008.c": {
            **dict.fromkeys((0x5a102, 0x5a108, 0x5a10e, 0x5a12a, 0x5a130, 0x5a136, 0x5a138, 0x5a13a,
                             0x5a13e, 0x5a142, 0x5a144, 0x5a148, 0x5a14a, 0x5a14e, 0x5a150, 0x5a152,
                             0x5a156, 0x5a15a, 0x5a15c, 0x5a15e, 0x5a160, 0x5a164, 0x5a166, 0x5a168,
                             0x5a16c, 0x5a170, 0x5a174, 0x5a178, 0x5a17c, 0x5a180, 0x5a184), ""),
            0x5a132: "memset(swd_battle_drops, 0, sizeof(swd_battle_drops));",
        },
        "swd_funcs_013.c": {
            **dict.fromkeys((0x75f26, 0x75f28, 0x75f8e, 0x75f90, 0x75f98, 0x75fa0, 0x761f4, 0x761f6), ""),
            **{pc: f"r3 = swd_battle_drops[{index}].item_id;"
               for index, pc in enumerate((0x75f2a, 0x75f32, 0x75f3a, 0x75f42, 0x75f4a, 0x75f52,
                                           0x75f5a, 0x75f62, 0x75f6a, 0x75f72))},
            0x75f94: "r2 = swd_DropItem; if (r2 >= SWD_BATTLE_DROP_CAPACITY) goto L_75fb6;",
            0x75f9c: "if (r9 < SWD_BATTLE_DROP_CAPACITY) swd_battle_drops[r9].name = (const char*)swd_game_pointer(m, r0);",
            0x75fa8: "swd_battle_drops[r2].item_id = (uint16_t)r5;",
            0x75fac: "r1 = swd_battle_drops[r2].quantity;",
            0x75fb2: "swd_battle_drops[r2].quantity = (uint16_t)r1;",
            0x761f8: "r2 = swd_battle_drops[r7].quantity;",
            0x761fe: "swd_battle_drops[r7].quantity = (uint16_t)r2;",
        },
        "swd_funcs_014.c": {
            **dict.fromkeys((0x7744c, 0x77450, 0x77456, 0x77458, 0x7745c, 0x77462, 0x77842, 0x77844,
                             0x7b57c, 0x7b588, 0x7b5e4, 0x7b5f2, 0x7b5fc, 0x7b608, 0x7dd44, 0x7dd4c), ""),
            **{pc: f"{register} = swd_battle_drops[{index}].item_id;"
               for index, (pc, register) in enumerate(((0x7b58a, "r1"), (0x7b592, "r2"), (0x7b59a, "r2"),
                                                       (0x7b5a2, "r2"), (0x7b5aa, "r2"), (0x7b5b2, "r2"),
                                                       (0x7b5ba, "r2"), (0x7b5c2, "r2"), (0x7b5ca, "r2"), (0x7b5d2, "r2")))},
            0x77466: "if (r5 >= SWD_BATTLE_DROP_CAPACITY) goto L_7749e;\n"
                     "r2 = swd_game_offset(swd_battle_drops[r5].name);",
            0x7746a: "r3 = swd_battle_drops[r5].quantity;",
            0x77846: "r2 = swd_game_offset(swd_battle_drops[0].name);",
            0x7b604: "if (r8 < SWD_BATTLE_DROP_CAPACITY) swd_battle_drops[r8].name = (const char*)swd_game_pointer(m, r0);",
            0x7b60c: "if (r3 >= SWD_BATTLE_DROP_CAPACITY) goto L_7b622;\nswd_DropItem = r9;",
            0x7b610: "r0 = swd_battle_drops[r3].quantity;",
            0x7b616: "swd_battle_drops[r3].quantity = (uint16_t)r0;",
            0x7b61e: "swd_battle_drops[r3].item_id = (uint16_t)r2;",
            0x7dd50: "r2 = swd_battle_drops[r5].quantity;",
            0x7dd56: "swd_battle_drops[r5].quantity = (uint16_t)r2;",
        },
    }
    for file, edits in changes.items():
        path = lifted / file
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_item_reader(source):
    source = replace_instructions(source, {
        # The numeric record has no allocation at the end to release.
        0x883d4: "r0 = read_help ? LD32((r0 + 0xa4u)) : 0;",
        0x883ee: "r14 = B + 0x883f3u;\n"
                 "if (read_help) { r0 = swd_game_offset(swd_memory_fill(swd_game_pointer(m, r0), (int)r1, r2)); }\n"
                 "else { *(SwdBattleItemData*)(m + r0) = (SwdBattleItemData){0}; }",
        # Advance past the closing $$ in either mode. Only the inventory
        # reader materializes the text before continuing to the next tag.
        0x886fc: "if (!read_help) { r4 = r10 + 0x4u; goto L_8872a; }\nr11 = r5 + 0x1u;",
    })
    source = source.replace("void swd_f_000883c8(rc_state *s)",
                            "static void swd_f_000883c8_body(rc_state *s, int read_help)", 1)
    return source + (
        "void swd_f_000883c8(rc_state *s) { swd_f_000883c8_body(s, 1); }\n\n"
        "void swd_read_battle_item_data(rc_state *s) {\n"
        "  swd_f_000883c8_body(s, 0);\n"
        "}\n\n"
    )


def port_battle_item_data(source, address, pending):
    if address == ITEM_READER:
        return port_item_reader(source)
    if address == 0x851dc:
        source = replace_instructions(source, dict.fromkeys(
            (0x851de, 0x851e4, 0x851e6, 0x851e8, 0x851ec, 0x851ee), "",
        ))
    if address == ROLE_DESTRUCTOR:
        start = source[:source.index("L_896fc:")]
        return start + (
            "L_896fc: RC_BLOCK(0x896fcu);\n"
            "  EXIT(r14);\n"
            "L_exit:\n"
            "  RC_SYNC_OUT();\n"
            "  rc_set_pc(s, npc);\n"
            "}\n\n"
        )

    if addresses := ROLE_ITEM_ADDRESSES.get(address):
        source = replace_instructions(source, {
            pc: f"{dest} = swd_game_offset(&((SwdBattleRole*)(m + {base}))->{field}){adjustment};"
            for pc, dest, base, field, adjustment in addresses
        })

    def replace_call(match):
        pc = int(match[1], 16)
        if pc in BATTLE_ITEM_READS and int(match[3], 16) == ITEM_READER:
            pending.remove(pc)
            return match[0].replace("swd_f_000883c8", "swd_read_battle_item_data")
        if pc in BATTLE_ITEM_RELEASES and int(match[3], 16) == 0x89490:
            pending.remove(pc)
            return f"  /*{pc:x}*/ {match[2]} r0 = 0;"
        return match[0]

    return ITEM_CALL.sub(replace_call, source)
