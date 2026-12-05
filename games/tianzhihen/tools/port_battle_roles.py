"""Move ROLE's borrowed battle data references into native pointer fields."""
import re

from port_events import replace_instructions


LIMIT_ACCESS = {
    0x586a8: ("r3 = LD32((r6 + 0x8u));", ""),
    0x586aa: ("r3 = LD32((r3 + 0x0u));", "r3 = ((const SwdBattleRole*)(m + r6))->party->man_data2->limit;"),
    0x58bde: ("r2 = LD32((r6 + 0x8u));", ""),
    0x58be4: ("r2 = LD32((r2 + 0x0u));", "r2 = ((const SwdBattleRole*)(m + r6))->party->man_data2->limit;"),
    0x5baf0: ("r4 = LD32((r4 + 0x8u));", "const SwdManData2* man_data2 = ((const SwdBattleRole*)(m + r4))->party->man_data2;"),
    0x5bb12: ("r2 = LD32((r4 + 0x0u));", "r2 = man_data2->limit;"),
    0x7812a: ("r3 = LD32((r0 + 0x8u));", ""),
    0x7812c: ("r3 = LD32((r3 + 0x0u));", "r3 = ((const SwdBattleRole*)(m + r0))->party->man_data2->limit;"),
    0x7e7c4: ("ST32((r4 + 0x8u), r2);",
              "((SwdBattleRole*)(m + r4))->party->man_data2 = (SwdManData2*)swd_game_pointer(m, r2);"),
    0x8df70: ("r3 = LD32((r0 + 0x8u));", "SwdManData2* man_data2 = ((const SwdBattleRole*)(m + r0))->party->man_data2;"),
    0x8df78: ("if (fz) { ST32((r3 + 0x0u), r2); }", "if (fz) { man_data2->limit = r2; }"),
    0x8df7e: ("ST32((r3 + 0x0u), r1);", "man_data2->limit = r1;"),
    0x8df84: ("r2 = LD32((r3 + 0x0u));", "r2 = man_data2->limit;"),
    0x8df9a: ("if ((fn == fv)) { ST32((r3 + 0x0u), r2); }", "if ((fn == fv)) { man_data2->limit = r2; }"),
    0x8dfd8: ("ST32((r3 + 0x0u), r2);", "man_data2->limit = r2;"),
    0x8dfe4: ("r3 = LD32((r0 + 0x8u));", "man_data2 = ((const SwdBattleRole*)(m + r0))->party->man_data2;"),
    0x8dfe6: ("r2 = LD32((r3 + 0x0u));", "r2 = man_data2->limit;"),
    0x8dff4: ("ST32((r3 + 0x0u), r1);", "man_data2->limit = r1;"),
    0x8e00c: ("r3 = LD32((r0 + 0x8u));", ""),
    0x8e00e: ("r0 = LD32((r3 + 0x0u));", "r0 = ((const SwdBattleRole*)(m + r0))->party->man_data2->limit;"),
}

# Include both incoming paths at the shared AssignMagic checks. They use
# the same receiver, which remains in r4 across calls and branches.
GHOST_ACCESS = {
    0x7ec80: (0x7ec84,),
    0x7ec8a: (0x7ec8e,),
    0x7ec94: (0x7ec98,),
    0x7ec9e: (0x7eca2,),
    0x7eca8: (0x7ecaa,),
    0x7ecda: (0x7ecdc,),
    0x7ed26: (0x7ed28,),
    0x7ed7c: (0x7ed7e, 0x7ed80),
    0x7ed8c: (0x7ed8e,),
    0x85598: (0x8559a,),
    0x855ce: (0x855d0,),
    0x855f8: (0x855fa,),
    0x85640: (0x85642,),
    0x8570a: (0x8570e,),
    0x857d0: (0x857d2,),
    0x8583a: (0x8583c,),
    0x8587c: (0x85888,),
    0x858da: (0x858dc,),
    0x8591a: (0x85926,),
    0x8598a: (0x8598e,),
    0x859bc: (0x859c0,),
    0x859d8: (0x858e4,),
    0x859f2: (0x859f6,),
    0x85a26: (0x85a2a,),
    0x85a42: (0x85846,),
    0x85c80: (0x85c82,),
    0x85d70: (0x85d74,),
}
GHOST_STORE = 0x7ec64
GHOST_FIELDS = {
    "0x10u": "initial_health", "0xc8u": "field_c8",
    "0xf0u": "stats[0]", "0xf4u": "stats[1]", "0xfcu": "stats[3]", "0x100u": "stats[4]",
    "0x104u": "health", "0x10cu": "field_10c",
    "0x118u": "magic_ids[0]", "0x11cu": "magic_ids[1]", "0x120u": "magic_ids[2]",
    "(r2 << 2)": "magic_ids[r2 - 0x46u]",
}


def port_battle_role_source(source):
    changes = {}
    instructions = {int(pc, 16): code for pc, code in re.findall(
        r"^  /\*([0-9a-f]+)\*/ (.*)$", source, re.M)}
    for pc, (before, after) in LIMIT_ACCESS.items():
        if pc in instructions:
            if instructions[pc] != before:
                raise ValueError(f"Unexpected _TAG_MAN2 access at {pc:#x}")
            changes[pc] = after
    if GHOST_STORE in instructions:
        if instructions[GHOST_STORE] != "ST32((r4 + 0x10u), r14);":
            raise ValueError(f"Unexpected cGHOST assignment at {GHOST_STORE:#x}")
        changes[GHOST_STORE] = "((SwdBattleRole*)(m + r4))->party->ghost = (SwdGhost*)swd_game_pointer(m, r14);"
    for pc, consumers in GHOST_ACCESS.items():
        if pc not in instructions:
            continue
        load = re.fullmatch(r"(r\d+) = LD32\(\((r\d+) \+ 0x10u\)\);", instructions[pc])
        if not load:
            raise ValueError(f"Unexpected cGHOST pointer read at {pc:#x}")
        register, owner = load.groups()
        changes[pc] = ""
        for consumer in consumers:
            use = re.fullmatch(
                rf"(?:(r\d+) = )?(LD16|LD32|ST32)\(\({register} \+ "
                r"(0x[0-9a-f]+u|\(r\d+ << 2\))\)(?:, (r\d+))?\);",
                instructions.get(consumer, ""))
            if not use:
                raise ValueError(f"Unexpected cGHOST data access at {consumer:#x}")
            target, operation, offset, value = use.groups()
            member = f"((const SwdBattleRole*)(m + {owner}))->party->ghost"
            field = f"{member}->{GHOST_FIELDS[offset]}"
            if operation == "ST32":
                changes[consumer] = f"{field} = {value};"
            elif operation == "LD16":
                changes[consumer] = f"{target} = (uint16_t){field};"
            else:
                changes[consumer] = f"{target} = {field};"
    return replace_instructions(source, changes)
