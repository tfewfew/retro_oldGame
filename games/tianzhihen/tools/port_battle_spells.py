"""Use the named command and spell arrays in the battle code."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_result_outputs import port_result_routines
from source_inputs import SWD_GOT_BASE, write_changed


BATTLE_SPELL_BINDINGS = {
    0xdfccc: ("MagicNo1", "swd_monster_spell_ids", 80, tuple((pc, SWD_GOT_BASE) for pc in (
        0x59eb8, 0x5d130, 0x627c4, 0x63520, 0x66e40, 0x677e4, 0x68f88, 0x7bfb0, 0x7e5e4,
    ))),
    0xdfff0: ("allcommand", "swd_party_commands", 16, tuple((pc, SWD_GOT_BASE) for pc in (
        0x5c49c, 0x653ec, 0x65fc4, 0x6fd70, 0x709c4, 0x715ec, 0x7260c, 0x72ac0,
        0x7bf84, 0x7cd7c, 0x7da70, 0x7e604,
    ))),
}


def call_for_spell(pc, routine, array, index):
    resume = pc + 5
    return (f"r14 = B + {resume:#x}u; "
            f"CALL_WITH_OUTPUT(swd_f_{routine:08x}_body, B + {routine | 1:#x}u, "
            f"B + {resume:#x}u, &{array}[{index}]);")


SPELL_RESULTS = {
    # MONSTERROLE::SetMagicAct
    0x876a4: ("uint32_t", 16, (0x876fa,), {0x876b0: "", 0x876c2: "*output = r3;"}),
    # MONSTERROLE::Set_Special
    0x87768: ("uint32_t", 24, (0x877ba, 0x877e0), {0x87778: "", 0x877ca: "*output = r2;"}),
    # ROLE::CheckSpell
    0x95a7c: ("uint32_t", 36 + 0x14, (0x95b9a, 0x95d32), {
        **dict.fromkeys((0x95a92, 0x95d74, 0x96056, 0x961c8, 0x962a2, 0x962d0,
                         0x963e0, 0x96402, 0x9642c), ""),
        **dict.fromkeys((0x95d78, 0x961ca, 0x962a4, 0x962d4, 0x963e4, 0x9640a, 0x96434), "*output = r3;"),
        0x96058: "*output = r2;",
    }),
}


COMMAND_WRITES = {
    9: {0x5c39c: ("r0", "r12"), 0x5c47e: ("r0", "r3")},
    12: {
        0x6fb62: ("r14", "r12"), 0x6feea: ("r0", "r7"), 0x704c8: ("r0", "r2"),
        0x70694: ("r3", "r2"), 0x706fa: ("r3", "r0"), 0x7079a: ("r3", "r0"),
        0x70af4: ("r14", "r2"), 0x70d04: ("r1", "r2"), 0x710a6: ("r2", "r14"),
        0x7115a: ("r0", "r3"), 0x711a2: ("r1", "r3"), 0x71292: ("r14", "r7"),
    },
    13: {0x7218c: ("r1", "r3"), 0x728f8: ("r0", "r10"), 0x72a18: ("r3", "r2")},
    14: {0x7b360: ("r1", "r3"), 0x7c3fc: ("r1", "r3"), 0x7d12e: ("r1", "r3"), 0x7ddf2: ("r12", "r0")},
}


SPELL_AND_COMMAND_EDITS = {
    8: {
        **dict.fromkeys((0x59b3a, 0x59b96), ""),
        0x59b9a: "r14 = B + 0x59b9fu; memset(swd_monster_spell_ids, 0, sizeof(swd_monster_spell_ids));",
    },
    9: {
        **dict.fromkeys((0x5c384, 0x5c396, 0x5c39a, 0x5c474, 0x5c922, 0x5c932), ""),
        0x5c938: "r3 = swd_monster_spell_ids[r6];",
    },
    10: {
        **dict.fromkeys((0x62632, 0x62640, 0x62646, 0x633fe, 0x6340a, 0x63410,
                         0x64b60, 0x64b76, 0x64d8a, 0x64d90, 0x65052, 0x65056, 0x655d6, 0x655dc,
                         0x65982), ""),
        **{pc: f"{reg} = swd_party_commands[r5];"
           for pc, reg in ((0x64b7a, "r3"), (0x64d94, "r1"), (0x6505a, "r1"), (0x65080, "r3"), (0x655e0, "r1"))},
        0x6264a: call_for_spell(0x6264a, 0x87768, "swd_monster_spell_ids", "r3"),
        0x63414: call_for_spell(0x63414, 0x876a4, "swd_monster_spell_ids", "r10"),
        0x65986: call_for_spell(0x65986, 0x95a7c, "swd_MagicNo", "r5"),
    },
    11: {
        **dict.fromkeys((0x664e0, 0x664ea, 0x6674e, 0x66758, 0x668d6, 0x668e0, 0x66b36, 0x66b3e,
                         0x66b40, 0x66b44, 0x66c92, 0x66c9a, 0x66f6a, 0x66f7e, 0x68c06, 0x68c0a,
                         0x68c22, 0x68c26, 0x68c28), ""),
        **dict.fromkeys((0x664f2, 0x6675c, 0x668e6, 0x66b4a, 0x66ca4, 0x66f86), "r2 = swd_monster_spell_ids[r9];"),
        0x68c0c: "swd_monster_spell_ids[r11] = r0;",
        0x68c2c: call_for_spell(0x68c2c, 0x95a7c, "swd_monster_spell_ids", "r11"),
    },
    12: {
        **dict.fromkeys((0x6fb06, 0x6fb48, 0x6fb50, 0x6fb60, 0x6febe, 0x6feda, 0x6fee2, 0x6fee4,
                         0x704aa, 0x704c4, 0x70680, 0x70690, 0x706e0, 0x706f6, 0x7077a, 0x70792,
                         0x70aee, 0x70af2, 0x70cfc, 0x7108a, 0x710a0, 0x71148, 0x71198,
                         0x7126a, 0x71286, 0x71288, 0x7128e, 0x7047e, 0x7073e, 0x708ae), ""),
        # These branches use the menu flags previously spilled in the same frame words.
        0x70480: "r3 = (uint32_t)(int32_t)(int8_t)swd_ForceChAttrMenu;",
        0x70748: "swd_ForceChAttrMenu = (uint8_t)r3;",
        0x708ba: "swd_ForceObsoltMenu = (uint8_t)r3;",
    },
    13: dict.fromkeys((0x72168, 0x72186, 0x728da, 0x728f4, 0x729ec, 0x72a10), ""),
    14: {
        **dict.fromkeys((0x7b350, 0x7b35e, 0x7b4c6, 0x7b4d0, 0x7b4d6, 0x7c3ec, 0x7c3fa,
                         0x7d120, 0x7d12c, 0x7db68, 0x7db72, 0x7db78, 0x7ddb2, 0x7ddee), ""),
        0x7b4da: call_for_spell(0x7b4da, 0x87768, "swd_monster_spell_ids", "r2"),
        0x7db7c: call_for_spell(0x7db7c, 0x876a4, "swd_monster_spell_ids", "r2"),
    },
}


def port_battle_spells(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_SPELL_BINDINGS)
    for shard, edits in SPELL_AND_COMMAND_EDITS.items():
        writes = {pc: f"swd_party_commands[{index}] = {value};"
                  for pc, (index, value) in COMMAND_WRITES.get(shard, {}).items()}
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits | writes)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    port_result_routines(lifted, SPELL_RESULTS, (16, 19))
    return regions
