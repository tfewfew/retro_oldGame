"""Store encounter counts in a native list while retaining the save encoding."""

import re

from port_android import FUNCTION
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


ENCOUNTER_COUNT_BINDINGS = {
    0xdfb30: ("hSee", "swd_encounter_counts", 0x14,
              (*((pool, SWD_GOT_BASE) for pool in (0x57760, 0x63504, 0x64684, 0x75080, 0x789cc, 0xa3738, 0xa5be4)),
               (0x891e4, 0x88f8a), (0x893c8, 0x892ea), (0x89488, 0x89404),
               (0x997c0, 0x9972e), (0x99884, 0x99854), (0xa7ef0, 0xa7eac))),
}

ENCOUNTER_ROUTINES = {0x88c48, 0x88c98, 0x88cf8}
ENCOUNTER_ROUTINE_REGION = range(0x88c48, 0x88d0c)
ENCOUNTER_EXPORTS = r"_Z(?:11AddSeeCountP8_TAG_FAMtt|11SetSeeCountP8_TAG_FAMtt|12FindSeeCountP8_TAG_FAMt)"

ENCOUNTER_EDITS = {
    8: {0x576fc: "", 0x57700: "", 0x57702: "swd_clear_fame_list(&swd_encounter_counts);"},
    10: {
        **dict.fromkeys((0x6329a, 0x6329e, 0x64132, 0x6413a), ""),
        0x632a0: "r0 = swd_encounter_count((uint16_t)r1);",
        0x6413c: "swd_add_encounter_count((uint16_t)r1, (uint16_t)r2);",
    },
    13: {0x74eb2: "", 0x74eba: "", 0x74ebc: "r0 = swd_encounter_count((uint16_t)r1);"},
    14: {0x787aa: "", 0x787ae: "", 0x787b0: "r0 = swd_encounter_count((uint16_t)r1);"},
    17: {
        **dict.fromkeys((0x88f76, 0x88f86, 0x88f88), ""),
        0x88f98: "r11 = swd_encounter_counts.sentinel.id;",
    },
    20: {
        **dict.fromkeys((0x99700, 0x9972a, 0x9972c, 0x99734, 0x99844, 0x99850, 0x99852, 0x9985e), ""),
        0x99738: "r0 = swd_encounter_count((uint16_t)r1);",
        0x99860: "swd_set_encounter_count((uint16_t)r1, (uint16_t)r2);",
    },
    22: {
        **dict.fromkeys((0xa35f4, 0xa35f8, 0xa35fe, 0xa5a0c, 0xa5a10), ""),
        0xa3604: "r0 = swd_encounter_count((uint16_t)r1);",
        0xa5a16: "swd_add_encounter_count((uint16_t)r1, (uint16_t)r2);",
    },
    23: {0xa7ea6: "", 0xa7ea8: "", 0xa7eaa: "", 0xa7eac: "r0 = swd_encounter_count((uint16_t)r1);"},
}


def replace_blocks(source, start, end, statements):
    first = source.index(f"L_{start}: RC_BLOCK(0x{start}u);\n")
    stop = source.index(f"L_{end}:", first)
    return source[:first] + f"L_{start}: RC_BLOCK(0x{start}u);\n" + statements + source[stop:]


def port_encounter_save_state(source):
    source = replace_blocks(source, "89030", "8908c", """  /*89030*/ r3 = r2 + (uint32_t)swd_write_fame_section(swd_game_pointer(m, r2), &swd_encounter_counts);
""")
    source = replace_blocks(source, "892dc", "89340", """  /*892dc*/ {
    const uint32_t raw_size = LD32(sp + 0x20u);
    const uint32_t start = r4 - r7;
    const size_t used = start <= raw_size
        ? swd_read_fame_section(swd_game_pointer(m, r4), raw_size - start, &swd_encounter_counts)
        : 0;
    if (used == 0) {
      swd_heap_release(swd_game_pointer(m, r7));
      r4 = 0;
      goto L_89266;
    }
    r6 = r4 + (uint32_t)used;
  }
""")
    source = source.replace("    case 0x8931cu: goto L_8931c;\n", "", 1)
    source = re.sub(r"^L_893b6: RC_BLOCK\(0x893b6u\);\n.*?(?=^L_exit:)", "", source, flags=re.M | re.S)
    return replace_blocks(source, "893f6", "89450", """  /*893f6*/ memset(swd_game_pointer(m, r6), 0, 0x14u);
  /*89408*/ swd_clear_fame_list(&swd_encounter_counts);
  /*89430*/ /* =8948c */ r6 = 0x566fau;
  /*8943a*/ r6 = r6 + (B + 0x8943eu);
  /*8943c*/ r6 = (B + 0x12b10cu) /* mFame */;
  /*89442*/ r0 = LD32((r6 + 0x0u));
  /*8944e*/ if (r0 == 0) goto L_8946a;
""")


def port_encounter_counts(lifted, module, got):
    regions = menu_array_regions(module, got, ENCOUNTER_COUNT_BINDINGS)
    if any(((read_word(module.initial, address, 4) - module.base) & ~1) in ENCOUNTER_ROUTINE_REGION
           for address in module.initial):
        raise ValueError("Static reference to an old encounter-count function")
    regions.add((ENCOUNTER_ROUTINE_REGION.start, len(ENCOUNTER_ROUTINE_REGION)))

    for shard, edits in ENCOUNTER_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if shard == 17:
            source = port_encounter_save_state(source)
            source = FUNCTION.sub(lambda function: "" if int(function[2], 16) in ENCOUNTER_ROUTINES else function[0], source)
        source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_fame.h"\n', 1)
        write_changed(path, source.encode("utf-8"))

    retired_functions = "|".join(f"swd_f_{entry:08x}" for entry in sorted(ENCOUNTER_ROUTINES))
    for filename, pattern in (
        ("swd_decls.h", rf"^void (?:{retired_functions})\(rc_state \*s\);\n"),
        ("swd_table.c", rf"^  \{{(?:0x[0-9a-f]+u, (?:{retired_functions}),|0x0008931du,)[^\n]*\n"),
        ("swd_static_symbols.txt", rf'^    \{{"{ENCOUNTER_EXPORTS}", [^\n]+\n'),
    ):
        path = lifted / filename
        if path.exists():
            source = path.read_text(encoding="utf-8")
            write_changed(path, re.sub(pattern, "", source, flags=re.M).encode("utf-8"))
    return regions
