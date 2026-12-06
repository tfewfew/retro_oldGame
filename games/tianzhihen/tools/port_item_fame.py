"""Port item proficiency, level progression and save data to native entries."""

import re

from port_android import FUNCTION
from port_encounter_counts import replace_blocks
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


ITEM_FAME_BINDINGS = {
    0xdfb38: ("mFame", "swd_item_fame", 0x14,
              (*((pool, SWD_GOT_BASE) for pool in (0x57768, 0x63fdc, 0x66e44, 0x677f0, 0x75c40,
                                                  0x76328, 0x7f6a8, 0x97514, 0xb3708)),
               (0x7f0b0, 0x7ef8e), (0x7f0b4, 0x7f002), (0x82780, 0x82752),
               (0x891ec, 0x88f96), (0x893cc, 0x89350), (0x8948c, 0x8943e),
               (0x8e0b0, 0x8e09a), (0xa7ef4, 0xa7eca), (0xa8154, 0xa80c8))),
}

OBSOLETE_FAME_ROUTINES = {
    0x88c40: (0x88c48, "_Z8Init_SeeP8_TAG_FAM"),
    0x88dd8: (0x88e88, "_Z14SetWeaponCountP8_TAG_FAMttt"),
    0x88e9c: (0x88eb0, "_Z12GetLaBarFameP8_TAG_FAMt"),
    0x89508: (0x895fc, "_Z11SetMitemExpP8_TAG_FAMtt"),
}

ITEM_EDITS = {
    8: {0x5770e: "", 0x57710: "", 0x57712: "swd_clear_fame_list(&swd_item_fame);"},
    10: dict.fromkeys((0x6379e, 0x637a4, 0x637e0, 0x637e6, 0x63d78, 0x63d90, 0x63e10, 0x63e18), ""),
    11: dict.fromkeys((0x66502, 0x66512, 0x66b62, 0x66b68, 0x66cb6, 0x66cc8, 0x66ff2, 0x66ffa), ""),
    13: dict.fromkeys((0x75b56, 0x75b5a, 0x76218, 0x7621c), ""),
    15: dict.fromkeys((0x7ef84, 0x7ef8a, 0x7ef8c, 0x7eff8, 0x7effe, 0x7f000,
                       0x7f32a, 0x7f336, 0x7f344, 0x7f34c, 0x7f37a, 0x7f386, 0x7f394, 0x7f3d4,
                       0x7f412, 0x7f44a, 0x7f480, 0x7f4b6, 0x7f4f4, 0x7f50a, 0x7f54e, 0x7f56a,
                       0x7f572, 0x7f58e, 0x7f596, 0x7f5b2, 0x7f5da, 0x7f5e6, 0x7f602, 0x7f60a,
                       0x7f636, 0x7f654, 0x7f670, 0x7f680), ""),
    16: dict.fromkeys((0x82748, 0x8274e, 0x82750), ""),
    17: {
        **dict.fromkeys((0x88f82, 0x88f92, 0x88f94), ""),
        0x88fa0: "r3 = swd_item_fame.sentinel.id;",
    },
    18: dict.fromkeys((0x8e090, 0x8e096, 0x8e098), ""),
    19: dict.fromkeys((0x9734a, 0x97352), ""),
    23: dict.fromkeys((0xa7ec0, 0xa7ec6, 0xa7ec8, 0xa80b8, 0xa80c4, 0xa80c6), ""),
    25: dict.fromkeys((0xb3576, 0xb357e), ""),
}


def cut(source, start, end):
    first = source.index(start)
    return source[:first] + source[source.index(end, first):]


def remove_resume(source, pc):
    source = source.replace(f"    case 0x{pc:x}u: goto L_{pc:x};\n", "", 1)
    first = source.index("  if (rc_entry_offset")
    end = source.index("  }\n", first) + len("  }\n")
    if "    case " not in source[first:end]:
        source = source[:first] + source[end:]
    return source


def add_equipped_spell_experience(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0x7f6c4, 0x7f6c8, 0x7f6cc, 0x7f6d2, 0x7f6d8, 0x7f6e2, 0x7f6fc, 0x7f6fe), ""),
        0x7f71e: "swd_add_item_experience(&swd_item_fame.sentinel, (uint16_t)r3, LD16(r5 + 0x1a8u), 12u);",
    })
    source = cut(source, "  /*7f720*/", "L_7f76e:")
    return remove_resume(cut(source, "L_7f772:", "L_exit:"), 0x7f784)


def add_special_item_experience(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0x7f7da, 0x7f7e0, 0x7f7e2, 0x7f81c, 0x7f81e, 0x7f820,
                         0x7f8aa, 0x7f8b2, 0x7f8b6, 0x7f8bc, 0x7f8f8, 0x7f8fc, 0x7f8fe), ""),
        0x7f7d8: "SwdFameEntry* entry = &swd_item_fame.sentinel;",
        0x7f7e4: "if (entry->next) entry = entry->next;",
        0x7f81a: "if (!entry->next) goto L_7f88c;\nentry = entry->next;",
        0x7f822: "r1 = entry->id;",
        0x7f828: "r2 = (uint32_t)(int32_t)(int16_t)entry->value.mastered;",
        0x7f830: "r2 = entry->value.amount;",
        0x7f836: "entry->value.amount = (uint16_t)r2;",
        0x7f83e: "r2 = entry->value.experience_to_next_level;",
        0x7f842: "if (fc) { entry->value.amount = (uint16_t)r1; }",
        0x7f84e: "entry->value.experience_to_next_level = (uint16_t)r3;",
        0x7f85e: "r2 = entry->value.amount;",
        0x7f884: "entry->value.percentage = (uint16_t)r2;",
        0x7f88c: "r0 = 0;",
        0x7f894: "entry = swd_append_item_fame(entry, LD16(r7 + 0x1b8u));",
        0x7f8b4: "entry->value.amount = (uint16_t)r3;",
        0x7f8c4: "if ((!fc || fz)) { entry->value.amount = (uint16_t)r2; }",
        0x7f8ce: "entry->value.experience_to_next_level = (uint16_t)r2;",
        0x7f8f6: "entry->value.percentage = (uint16_t)r2;",
        0x7f904: "r2 = entry->value.level;",
        0x7f906: "entry->value.experience_to_next_level = (uint16_t)r11;",
        0x7f90e: "entry->value.level = (uint16_t)r1;",
        0x7f918: "if ((fz || fn != fv)) { entry->value.experience_to_next_level = (uint16_t)r0; }",
        0x7f924: "if ((!fc || fz)) { entry->value.experience_to_next_level = (uint16_t)r0; }",
        0x7f92a: "if ((!fc || fz)) { entry->value.experience_to_next_level = (uint16_t)r12; }",
        0x7f936: "if ((fz || fn != fv)) { r2 = entry->value.experience_to_next_level; }",
        0x7f93e: "entry->value.experience_to_next_level = (uint16_t)r2;",
    })
    return remove_resume(cut(source, "  /*7f896*/", "  /*7f8b0*/"), 0x7f8aa)


def add_general_item_experience(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0x7f94c, 0x7f954, 0x7f964, 0x7f96c, 0x7f970, 0x7f9e0, 0x7fa54, 0x7fa58,
                         0x7fa60, 0x7fa82), ""),
        0x7f982: "if (fz) goto L_7fa52;",
        0x7f984: "swd_add_item_experience(&swd_item_fame.sentinel, (uint16_t)r0, LD16(r5 + 0x1a8u), (uint16_t)r9);",
    })
    source = cut(source, "  /*7f986*/", "L_7f9d4:")
    return remove_resume(cut(source, "L_7f9e8:", "L_7fa52:"), 0x7f9fe)


def add_typed_item_experience(source):
    source = replace_instructions(source, {
        **dict.fromkeys((0x8e188, 0x8e18e, 0x8e190, 0x8e194, 0x8e196, 0x8e198, 0x8e1a4, 0x8e1a8,
                         0x8e1ac, 0x8e1c8, 0x8e1ca), ""),
        0x8e18c: "SwdFameEntry* entry = &swd_item_fame.sentinel;\nif (entry->next) entry = entry->next;",
    })
    source = replace_blocks(source, "8e1d2", "8e21e", """  /*8e1d8*/ entry = swd_add_item_experience(entry, (uint16_t)r7, LD16(r6 + 0x1a8u), (uint16_t)r3);
""")
    source = source.replace("goto L_8e1d8;", "goto L_8e1d2;", 1)
    return remove_resume(cut(source, "L_8e222:", "L_exit:"), 0x8e238)


def read_special_item_level(source):
    source = replace_instructions(source, {
        0x7faaa: "const SwdFameEntry* entry = swd_find_item_fame((uint16_t)r2);\n"
                 "r0 = entry ? (uint32_t)(int32_t)(int16_t)entry->value.level : 0;\nEXIT(r14);",
    })
    return cut(source, "L_7faac:", "L_7fac2:")


def check_item_mastery(source):
    return replace_instructions(source, {
        0x7face: "SwdFameEntry* entry; r12 = r7;",
        0x7fade: "entry = &swd_item_fame.sentinel;",
        0x7fae2: "entry = entry->next;",
        0x7fae4: "if (!entry) goto L_7fb0a;",
        0x7fae6: "r2 = entry->id;",
        0x7faec: "r2 = (uint32_t)(int32_t)(int16_t)entry->value.mastered;",
        0x7faf8: "r6 = entry->value.amount;",
        0x7fafe: "entry->value.amount = (uint16_t)r2;",
        0x7fb02: "entry->value.mastered = (uint16_t)r8;",
    })


def find_item_percentage(source):
    return cut(source, "  /*88e88*/", "L_exit:").replace(
        "L_88e88: RC_BLOCK(0x88e88u);\n", """L_88e88: RC_BLOCK(0x88e88u);
  /*88e88*/ const SwdFameEntry* entry = swd_find_item_fame((uint16_t)r1);
  r0 = entry ? entry->value.percentage : 0;
  (void)ADDS(0u, UINT32_MAX, 1);
  EXIT(r14);
""", 1)


def read_item_experience(source):
    source = replace_instructions(source, {
        0x895fe: "",
        0x89604: "const SwdFameEntry* entry = swd_find_item_fame((uint16_t)r1);\n"
                 "if (!entry) { r4 = 0; goto L_89630; }\n"
                 "r4 = entry->value.amount;",
        0x8962a: "r3 = r4;",
    })
    return cut(source, "L_89606:", "  /*89616*/")


def port_item_save_state(source):
    source = replace_blocks(source, "8908c", "890f0", """  /*8908c*/ swd_write_fame_section(swd_game_pointer(m, r3), &swd_item_fame);
""")
    source = replace_blocks(source, "89340", "893a4", """  /*89340*/ {
    const uint32_t raw_size = LD32(sp + 0x20u);
    const uint32_t start = r6 - r7;
    const size_t used = start <= raw_size
        ? swd_read_fame_section(swd_game_pointer(m, r6), raw_size - start, &swd_item_fame)
        : 0;
    if (used == 0) {
      swd_heap_release(swd_game_pointer(m, r7));
      r4 = 0;
      goto L_89266;
    }
  }
""")
    source = source.replace("    case 0x89380u: goto L_89380;\n", "", 1)
    first = source.index("  /*89430*/ /* =8948c */")
    last = source.index("  /*89480*/", first)
    return source[:first] + "  /*89430*/ swd_clear_fame_list(&swd_item_fame); r0 = 0;\n" + source[last:]


PORT_ROUTINE = {
    0x7f6c0: add_equipped_spell_experience,
    0x7f7d0: add_special_item_experience,
    0x7f948: add_general_item_experience,
    0x7fa8c: read_special_item_level,
    0x7fac8: check_item_mastery,
    0x88e88: find_item_percentage,
    0x895fc: read_item_experience,
    0x8e184: add_typed_item_experience,
}


def port_item_fame(lifted, module, got):
    regions = menu_array_regions(module, got, ITEM_FAME_BINDINGS)
    retired_code = {pc for start, (end, _) in OBSOLETE_FAME_ROUTINES.items() for pc in range(start, end)}
    if any(((read_word(module.initial, address, 4) - module.base) & ~1) in retired_code for address in module.initial):
        raise ValueError("Static reference to an obsolete item fame routine")
    regions.update((start, end - start) for start, (end, _) in OBSOLETE_FAME_ROUTINES.items())

    def update_routine(function):
        entry = int(function[2], 16)
        if entry in OBSOLETE_FAME_ROUTINES:
            return ""
        port = PORT_ROUTINE.get(entry)
        return port(function[0]) if port else function[0]

    for shard, edits in ITEM_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if shard in (15, 17, 18):
            source = FUNCTION.sub(update_routine, source)
        if shard == 17:
            source = port_item_save_state(source)
        if shard in (8, 15, 17, 18) and '#include "swd_fame.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_fame.h"\n', 1)
        write_changed(path, source.encode("utf-8"))

    retired_names = "|".join(f"swd_f_{pc:08x}" for pc in OBSOLETE_FAME_ROUTINES)
    removed_resumes = "|".join(f"{pc:08x}" for pc in (0x7f785, 0x7f8ab, 0x7f9ff, 0x89381, 0x8e239))
    exports = "|".join(name for _, name in OBSOLETE_FAME_ROUTINES.values())
    for filename, pattern in (
        ("swd_decls.h", rf"^void (?:{retired_names})\(rc_state \*s\);\n"),
        ("swd_table.c", rf"^  \{{(?:0x[0-9a-f]+u, (?:{retired_names}),|0x(?:{removed_resumes})u,)[^\n]*\n"),
        ("swd_static_symbols.txt", rf'^    \{{"(?:{exports})", [^\n]+\n'),
    ):
        path = lifted / filename
        if path.exists():
            source = path.read_text(encoding="utf-8")
            write_changed(path, re.sub(pattern, "", source, flags=re.M).encode("utf-8"))

    for path in lifted.glob("swd_funcs_*.c"):
        source = path.read_text(encoding="utf-8")
        if re.search(rf"\b(?:0x12b10cu|0xffffee60u|{retired_names})\b", source):
            raise ValueError(f"Old item fame reference in {path.name}")
    return regions
