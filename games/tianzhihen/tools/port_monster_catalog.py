"""Recover native monster data for the synthesis menu and compendium."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


MONSTER_CATALOG_BINDINGS = {
    0xe070c: ("AllMonsterRace", "race", (0xa41ac, 0xa4504, 0xa4940)),
    0xe0710: ("AllMonsterLevel", "level", (0xa41b0, 0xa4508, 0xa4944)),
    0xe0714: ("AllMonsterType", "type", (0xa41b4, 0xa450c, 0xa4948)),
    0xe0718: ("AllMonsterArea", "area", (0xa41b8, 0xa4510, 0xa494c)),
}
COMPENDIUM_RACE_SLOT = 0xe06cc
COMPENDIUM_RACE_BINDING = "swd_compendium_race_ids"
RACE_NAMES_SLOT = 0xdf4e8
RACE_NAMES_BINDING = "swd_race_names"


def port_race_names(lifted, module, got):
    record = got[RACE_NAMES_SLOT]
    aliases = {offset for offset in module.initial
               if record.target <= read_word(module.initial, offset, 4) - module.base < record.target + record.size}
    if (record.symbol != "RaceName" or record.size != 32 * 4 or aliases != {RACE_NAMES_SLOT}
            or read_word(module.initial, record.target, record.size)):
        raise ValueError("Unexpected race name storage")
    regions = {(record.offset, 4), (record.target, record.size)}
    pools = {0x30e0c: record.offset - 0x30cd0}
    pools.update(dict.fromkeys((0xa3414, 0xa524c, 0xa6738), (record.offset - SWD_GOT_BASE) & 0xffffffff))
    for offset, value in pools.items():
        if read_word(module.initial, offset, 4) != value:
            raise ValueError(f"Unexpected race name displacement at {offset:#x}")
        regions.add((offset, 4))

    # The kernel loads string IDs 0x4e7 through 0x506 in order. Keep the
    # localized strings as native pointers between initialization and lookup.
    init = lifted / "swd_funcs_001.c"
    source = init.read_text(encoding="utf-8")
    edits = dict.fromkeys((0x30cca, 0x30ccc, 0x30cce), "")
    for index in range(32):
        pc = 0x30cd0 + 10 * index
        if f"  /*{pc:x}*/ ST32((r4 + {4 * index:#x}u), r0);\n" not in source:
            raise ValueError(f"Changed race name initialization at {pc:#x}")
        edits[pc] = f"swd_race_names[{index}] = (const char*)swd_game_pointer(m, r0);"
    write_changed(init, replace_instructions(source, edits).encode("utf-8"))

    menu = lifted / "swd_funcs_022.c"
    edits = dict.fromkeys((0xa31a0, 0xa31aa, 0xa4fda, 0xa4fec, 0xa62ce, 0xa62da), "")
    for pc, dest, index in ((0xa31be, "r2", "r2"), (0xa4ff6, "r0", "r12"), (0xa62e2, "r2", "r14")):
        edits[pc] = (f"{dest} = {index} < SWD_RACE_NAME_COUNT "
                     f"? swd_game_offset(swd_race_names[{index}]) : 0u;")
    write_changed(menu, replace_instructions(menu.read_text(encoding="utf-8"), edits).encode("utf-8"))
    return regions


def retire_slots(module, got, bindings):
    regions = set()
    for slot, (symbol, pools) in bindings.items():
        record = got[slot]
        if record.symbol != symbol or record.size != 4 or read_word(module.initial, record.target, 4):
            raise ValueError(f"Unexpected monster catalog storage for {symbol}")
        regions.update(((slot, 4), (record.target, 4)))
        for pool in pools:
            if read_word(module.initial, pool, 4) != ((slot - SWD_GOT_BASE) & 0xffffffff):
                raise ValueError(f"Unexpected {symbol} displacement at {pool:#x}")
            regions.add((pool, 4))
    return regions


def port_monster_catalog(lifted, module, got):
    regions = retire_slots(module, got, {slot: (symbol, pools)
                                        for slot, (symbol, _, pools) in MONSTER_CATALOG_BINDINGS.items()})
    edits = {
        # Free the four original parallel arrays at the same menu exit.
        **dict.fromkeys((0xa4104, 0xa4106, 0xa4108, 0xa410a, 0xa410e, 0xa4110,
                         0xa4112, 0xa4114, 0xa4118, 0xa411a, 0xa411c, 0xa411e,
                         0xa4122, 0xa4124, 0xa4126), ""),
        0xa4128: "r14 = B + 0xa412du; swd_release_monster_catalog(); r0 = 0;",
        # Both synthesis branches already keep the monster ID in r3.
        **dict.fromkeys((0xa4342, 0xa4344, 0xa4348, 0xa4350, 0xa4364, 0xa436a,
                         0xa4376, 0xa437a, 0xa4392, 0xa4394, 0xa4396, 0xa4398,
                         0xa43bc, 0xa43c0, 0xa43c4, 0xa43c8,
                         0xa445e, 0xa4462, 0xa4466, 0xa446a), ""),
        0xa43b0: "r7 = SWD_MONSTER_CATALOG_SIZE;",
        0xa43da: "r6 = swd_monster_catalog[r3].race;",
        0xa43e2: "r12 = swd_monster_catalog[r3].level;",
        0xa43fe: "r6 = swd_monster_catalog[r3].area;",
        0xa443a: "r6 = swd_monster_catalog[r3].type;",
        0xa4454: "r7 = SWD_MONSTER_CATALOG_SIZE;",
        0xa447c: "r6 = swd_monster_catalog[r3].race;",
        0xa4484: "r6 = swd_monster_catalog[r3].level;",
        0xa44aa: "r6 = swd_monster_catalog[r3].area;",
        0xa44c0: "r6 = swd_monster_catalog[r3].type;",
        # The stock reader fills entries by item ID. A failed read leaves the
        # entry at the same all-ones default used by the four original arrays.
        **dict.fromkeys((0xa4668, 0xa468a, 0xa468c, 0xa4690, 0xa4694, 0xa4698,
                         0xa469c, 0xa469e, 0xa46a2, 0xa46a6, 0xa46aa, 0xa46ae,
                         0xa46b0, 0xa46b2, 0xa46b4, 0xa46b6, 0xa46ba, 0xa46be,
                         0xa46c0, 0xa46c2, 0xa46c6, 0xa46c8, 0xa46ca, 0xa46ce,
                         0xa46d2, 0xa46d4, 0xa46d8, 0xa46dc, 0xa46e0, 0xa46e2,
                         0xa46e4, 0xa46e8, 0xa46ea, 0xa46ee, 0xa46f0, 0xa46f4,
                         0xa46f6, 0xa473a, 0xa4742, 0xa474c, 0xa475a, 0xa4766), ""),
        0xa4680: "r11 = SWD_MONSTER_CATALOG_SIZE - 1u;",
        0xa4686: "r14 = B + 0xa46fbu; swd_create_monster_catalog();",
        0xa4744: "swd_monster_catalog[r2].race = r1;",
        0xa4754: "swd_monster_catalog[r2].level = r1;",
        0xa4760: "swd_monster_catalog[r2].type = r1;",
        0xa476e: "swd_monster_catalog[r2].area = r1;",
    }
    path = lifted / "swd_funcs_022.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    include = '#include "swd_game_objects.h"\n'
    if include not in source:
        source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
    write_changed(path, source.encode("utf-8"))
    return regions


def port_compendium_race_ids(lifted, module, got):
    regions = retire_slots(module, got, {
        COMPENDIUM_RACE_SLOT: ("cpRaceIdfi", (0xa2820, 0xa2cac, 0xa2ddc, 0xa3408, 0xa373c)),
    })
    edits = {
        **dict.fromkeys((0xa27b4, 0xa27b6, 0xa27b8, 0xa2b3c, 0xa2b3e, 0xa2b40,
                         0xa2b44, 0xa2b4a, 0xa2b4e, 0xa2ba2, 0xa2bd8, 0xa2bdc,
                         0xa2c1a, 0xa2d66, 0xa2d70, 0xa2d74, 0xa318c, 0xa318e, 0xa3192,
                         0xa3618, 0xa361c, 0xa3620, 0xa3622, 0xa3624, 0xa3628, 0xa362a), ""),
        0xa27ba: "r14 = B + 0xa27bfu; memset(swd_compendium_race_ids, 0, sizeof(swd_compendium_race_ids)); r0 = 0;",
        0xa2b52: "r14 = B + 0xa2b57u; memset(swd_compendium_race_ids, 0, sizeof(swd_compendium_race_ids));",
        0xa2ba6: "if (r2 < sizeof(swd_compendium_race_ids)) swd_compendium_race_ids[r2] = (uint8_t)r12;",
        0xa2c24: "if (r9 < sizeof(swd_compendium_race_ids)) swd_compendium_race_ids[r9] = (uint8_t)r1;",
        0xa2d76: "r2 = r8 < sizeof(swd_compendium_race_ids) "
                 "? (uint32_t)(int32_t)(int8_t)swd_compendium_race_ids[r8] : 0u;",
        0xa3194: "r5 = r7 < sizeof(swd_compendium_race_ids) "
                 "? (uint32_t)(int32_t)(int8_t)swd_compendium_race_ids[r7] : 0u;",
        0xa362c: "r14 = B + 0xa3631u; memset(swd_compendium_race_ids, 0, sizeof(swd_compendium_race_ids));",
    }
    path = lifted / "swd_funcs_022.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    marker = "/* _Z14MenuDispatcherv */\n"
    if marker not in source:
        raise ValueError("Missing menu dispatcher in compendium source")
    source = source.replace(marker, f"static uint8_t {COMPENDIUM_RACE_BINDING}[64];\n\n" + marker, 1)
    write_changed(path, source.encode("utf-8"))
    return regions
