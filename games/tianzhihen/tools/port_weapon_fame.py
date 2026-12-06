"""Move weapon proficiency and its saved counts to the native fame list."""

import re

from port_android import FUNCTION
from port_encounter_counts import replace_blocks
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


WEAPON_FAME_BINDINGS = {
    0xdfb34: ("sFame", "swd_weapon_fame", 0x14,
              ((0x57764, SWD_GOT_BASE), (0x83c7c, SWD_GOT_BASE), (0xa7eec, 0xa7e86),
               (0x891e8, 0x88f8e), (0x893c4, 0x89280), (0x89484, 0x893d8))),
}
OLD_ADD_WEAPON = range(0x88d0c, 0x88dd8)

WEAPON_EDITS = {
    8: {0x57706: "", 0x57708: "", 0x5770a: "swd_clear_fame_list(&swd_weapon_fame);"},
    16: {
        0x83c1e: "",
        0x83c2a: "",
        0x83c30: "r0 = (uint32_t)(int32_t)swd_record_weapon_use((uint16_t)r1, (uint16_t)r2, (uint16_t)r3);",
    },
    17: {
        **dict.fromkeys((0x88f7a, 0x88f8a, 0x88f8c, 0x89270), ""),
        0x88f9c: "r2 = swd_weapon_fame.sentinel.id;",
    },
    23: {0xa7e78: "", 0xa7e82: "", 0xa7e84: ""},
}


def port_keeper_lookup(source):
    entry = "  if (rc_entry_offset(s, B) != 0x894a8u) switch (rc_entry_offset(s, B)) {"
    source = source.replace(entry, """  struct { const SwdFameEntry* next; uint16_t percentage; } cursor = {0};
  if (rc_entry_offset(s, B) != 0x894a8u)
    memcpy(&cursor, sp, sizeof(cursor));
""" + entry, 1)
    source = replace_instructions(source, {
        0x894ac: "sp -= sizeof(cursor); r7 = 0x851fu;",
        0x894b0: "cursor.next = swd_weapon_fame.sentinel.next;",
        0x894bc: "if (r5 == swd_weapon_fame.sentinel.id) {\n"
                 "  cursor.percentage = swd_weapon_fame.sentinel.value.percentage;\n"
                 "  goto L_894ca;\n"
                 "}",
        0x894e2: "r3 = cursor.percentage;",
        0x894f8: "",
        0x894fa: "",
        0x894fc: "if (cursor.next) { RC_TICK(); goto L_894be; }",
    })
    source = source.replace("  /*894fe*/ { uint8_t *a_ = sp;",
                            "  /*894fe*/ sp += sizeof(cursor);\n  { uint8_t *a_ = sp;", 1)
    return replace_blocks(source, "894be", "894dc", """  /*894be*/ while (cursor.next && cursor.next->id != r5) {
    RC_TICK();
    cursor.next = cursor.next->next;
  }
  if (!cursor.next) goto L_894fe;
  cursor.percentage = cursor.next->value.percentage;
  cursor.next = cursor.next->next;
L_894ca: RC_BLOCK(0x894cau);
  /*894ca*/ r1 = r5;
  /*894d2*/ ST16(r9, cursor.percentage);
  /*894d6*/ r0 = swd_game_offset(swd_keeper_item_data);
  memcpy(sp, &cursor, sizeof(cursor));
  /*894d8*/ r14 = B + 0x894ddu; CALL(swd_read_battle_item_data, B + 0x883c9u, B + 0x894ddu);
""")


def port_weapon_save_state(source):
    source = replace_blocks(source, "88fd6", "89030", """  /*88fd6*/ r2 = r7 + (uint32_t)swd_write_fame_section(swd_game_pointer(m, r7), &swd_weapon_fame);
""")
    source = replace_blocks(source, "89276", "892dc", """  /*89276*/ {
    const size_t used = swd_read_fame_section(swd_game_pointer(m, r7), LD32(sp + 0x20u), &swd_weapon_fame);
    if (used == 0) {
      swd_heap_release(swd_game_pointer(m, r7));
      r4 = 0;
      goto L_89266;
    }
    r4 = r7 + (uint32_t)used;
  }
""")
    source = source.replace("    case 0x892b8u: goto L_892b8;\n", "", 1)
    source = re.sub(r"^L_893b2: RC_BLOCK\(0x893b2u\);\n.*?(?=^L_exit:)", "", source, flags=re.M | re.S)
    return re.sub(r"^  /\*893d2\*/ .*?(?=^  /\*89408\*/)",
                  "  /*893d2*/ swd_clear_fame_list(&swd_weapon_fame);\n", source, count=1, flags=re.M | re.S)


def port_weapon_fame(lifted, module, got):
    regions = menu_array_regions(module, got, WEAPON_FAME_BINDINGS)
    if any(((read_word(module.initial, address, 4) - module.base) & ~1) in OLD_ADD_WEAPON
           for address in module.initial):
        raise ValueError("Static reference to the old weapon proficiency writer")
    regions.add((OLD_ADD_WEAPON.start, len(OLD_ADD_WEAPON)))

    for shard, edits in WEAPON_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if shard == 17:
            source = port_weapon_save_state(source)
            source = port_keeper_lookup(source)
            source = FUNCTION.sub(lambda function: "" if int(function[2], 16) == OLD_ADD_WEAPON.start else function[0], source)
        if '#include "swd_fame.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_fame.h"\n', 1)
        write_changed(path, source.encode("utf-8"))

    for filename, pattern in (
        ("swd_decls.h", r"^void swd_f_00088d0c\(rc_state \*s\);\n"),
        ("swd_table.c", r"^  \{(?:0x[0-9a-f]+u, swd_f_00088d0c,|0x000892b9u,)[^\n]*\n"),
        ("swd_static_symbols.txt", r'^    \{"_Z14AddWeaponCountP8_TAG_FAMttt", [^\n]+\n'),
    ):
        path = lifted / filename
        if path.exists():
            source = path.read_text(encoding="utf-8")
            write_changed(path, re.sub(pattern, "", source, flags=re.M).encode("utf-8"))
    return regions
