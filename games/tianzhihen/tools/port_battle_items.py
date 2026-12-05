"""Read battle item attributes without allocating the inventory help text."""

import re

from port_events import replace_instructions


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

ITEM_CALL = re.compile(
    r"^  /\*([0-9a-f]+)\*/ (r14 = B \+ 0x[0-9a-f]+u;) CALL\("
    r"swd_f_000(883c8|89490), B \+ 0x[0-9a-f]+u, B \+ 0x[0-9a-f]+u\);$", re.M,
)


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
