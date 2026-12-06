"""Move the ghost menu's spell rows to native fields and text pointers."""

import re

from port_battle_toggle_buttons import remove_resume_entries
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


GHOST_MAGIC_BINDINGS = {
    0xe0804: ("ghMagic", "swd_ghost_magic", 4,
              ((0xaa344, 0xaa2d0), (0xaa394, 0xaa378), (0xaa5b4, 0xaa43e),
               *((pc, SWD_GOT_BASE) for pc in (0xa98cc, 0xaa134, 0xaa248, 0xab228)))),
}

GHOST_MAGIC_ROWS = """enum { SWD_GHOST_MAGIC_COUNT = 5 };

typedef struct {
  uint32_t id;
  uint32_t icon;
  char* label;
  char* description;
  char* detailed_description;
} SwdGhostMagicEntry;

static SwdGhostMagicEntry swd_ghost_magic[SWD_GHOST_MAGIC_COUNT];
static int swd_ghost_magic_open;

static void swd_clear_ghost_magic(void) {
  for (size_t index = 0; index < SWD_GHOST_MAGIC_COUNT; ++index) {
    SwdGhostMagicEntry* entry = &swd_ghost_magic[index];
    swd_heap_release(entry->label);
    swd_heap_release(entry->description);
    swd_heap_release(entry->detailed_description);
    memset(entry, 0, sizeof(*entry));
  }
  swd_pHelp = NULL;
  swd_pHelpComplex = NULL;
}

"""


def write_text(target, resume, source):
    return (f"r14 = B + {resume | 1:#x}u; "
            f"r0 = swd_game_offset(swd_text_copy(swd_ghost_magic[r11].{target}, {source}));")


def port_ghost_magic(lifted, module, got):
    regions = menu_array_regions(module, got, GHOST_MAGIC_BINDINGS)
    if any(read_word(module.initial, offset, 4) - module.base in (0xaa330, 0xaa331)
           for offset in module.initial):
        raise ValueError("Unexpected stored ghost magic release continuation")

    path = lifted / "swd_funcs_023.c"
    source = path.read_text(encoding="utf-8")
    first_function = source.index("/* _Z9euqUpdate")
    source = source[:first_function] + GHOST_MAGIC_ROWS + source[first_function:]
    start = source.index("void swd_f_000aa2c8(rc_state *s) {")
    stop = source.index("\n}\n", start) + len("\n}")
    source = source[:start] + (
        "void swd_f_000aa2c8(rc_state *s) {\n"
        "  RC_LOCALS(swd_base);\n"
        "  RC_SYNC_IN();\n"
        "  RC_TICK();\n"
        "  if (swd_ghost_magic_open) { swd_clear_ghost_magic(); r0 = 0; }\n"
        "  EXIT(r14);\n"
        "L_exit:\n"
        "  RC_SYNC_OUT();\n"
        "  rc_set_pc(s, npc);\n"
        "}"
    ) + source[stop:]
    original_text = "(const char*)swd_game_pointer(m, r0)"
    source = replace_instructions(source, {
        **dict.fromkeys((0xa97ac, 0xa97ae, 0xa97b2, 0xa97b6, 0xa97ea, 0xa9804,
                         0xaa00c, 0xaa00e, 0xaa1f8, 0xaa1fc, 0xaa200, 0xaa202,
                         0xaa206, 0xaa208, 0xaa20c, 0xaa366, 0xaa374, 0xaa376, 0xaa37a,
                         0xaa41a, 0xaa428, 0xaa43a, 0xaa43c, 0xaa44e, 0xaa454, 0xaa458,
                         0xaa45a, 0xaa45e, 0xaa462, 0xaa466, 0xaa468, 0xaa46e, 0xaa470,
                         0xaa476, 0xaa478, 0xaa47a, 0xaa47c, 0xaa47e, 0xaa486, 0xaa488,
                         0xaa48c, 0xaa490, 0xaa496, 0xaa49a, 0xaa49c, 0xaa49e, 0xaa4a2,
                         0xaa4a4, 0xaa4a6, 0xaa4a8, 0xaa4aa, 0xaa4ae, 0xaa4b0, 0xaa4b4,
                         0xaa4b6, 0xaa4ba, 0xaa4be, 0xaa4c0, 0xaa4c2, 0xaa4c4, 0xaa4c8,
                         0xaa4ca, 0xaa4ce, 0xaa4d0, 0xaa4d2, 0xaa4d8, 0xaa4da, 0xaa4dc,
                         0xaa4e2, 0xaa4e8, 0xaa4ec, 0xaa4f2, 0xaa4f4, 0xaa4f6,
                         0xaa4fc, 0xaa502, 0xaa504, 0xaa506, 0xaa50c, 0xaa50e, 0xaa510,
                         0xaa52a, 0xaa52e, 0xaa556, 0xaa55a, 0xaa55c, 0xaa56e, 0xaa570,
                         0xaa588, 0xaa58a, 0xaa58c, 0xaa590, 0xaa592,
                         0xaa598, 0xaa59e, 0xaa5a0, 0xab1b0, 0xab1b2, 0xab1b6,
                         0xab1b8, 0xab1ba, 0xab1bc, 0xab1be), ""),
        0xa97ba: "r3 = swd_game_offset(swd_ghost_magic[r4].label);",
        0xa97c0: "r2 = swd_ghost_magic[r4].id;",
        0xa97ee: "r7 = r4;",
        0xa97f2: "r1 = swd_ghost_magic[r7].icon;",
        0xa9810: "r7 = swd_ghost_magic[r7].icon;",
        0xaa010: "r3 = swd_ghost_magic_open;",
        0xaa20a: "if (r0 < SWD_GHOST_MAGIC_COUNT) {\n"
                 "  swd_pHelp = (uint8_t*)swd_ghost_magic[r0].description;\n"
                 "  swd_pHelpComplex = (uint8_t*)swd_ghost_magic[r0].detailed_description;\n"
                 "}",
        0xaa37c: "r14 = B + 0xaa381u; r0 = 0;",
        0xaa380: "swd_ghost_magic_open = 0;",
        0xaa46c: "swd_ghost_magic[r11].id = r0;",
        0xaa472: "r14 = B + 0xaa477u; swd_ghost_magic[r11].label = swd_allocate_zeroed_buffer(0x40);",
        0xaa482: "r14 = B + 0xaa487u; swd_ghost_magic[r11].description = swd_allocate_zeroed_buffer(0x200);",
        0xaa492: "r14 = B + 0xaa497u; swd_ghost_magic[r11].detailed_description = swd_allocate_zeroed_buffer(0x200);",
        0xaa4d4: "swd_ghost_magic[r11].icon = UINT32_MAX;\n"
                 "r0 = 0x446u; r14 = B + 0xaa4d9u; CALL(swd_f_00030488, B + 0x30489u, B + 0xaa4d9u);",
        0xaa4de: write_text("label", 0xaa4e2, original_text),
        0xaa4f8: write_text("description", 0xaa4fc, original_text),
        0xaa512: write_text("detailed_description", 0xaa516, original_text),
        0xaa530: "r1 = (uint16_t)swd_ghost_magic[r11].id;",
        0xaa55e: write_text("label", 0xaa562, "(const char*)swd_game_pointer(m, r1)"),
        0xaa580: "swd_ghost_magic[r11].icon = r1;",
        0xaa594: write_text("description", 0xaa598, "swd_text_buffers->menu_help"),
        0xaa5a2: write_text("detailed_description", 0xaa5a6, "(const char*)swd_game_pointer(m, r1)"),
        0xab1c0: "r14 = B + 0xab1c5u; swd_clear_ghost_magic(); swd_ghost_magic_open = 1; r0 = 0;",
    })
    stale = re.compile(r"\b(?:0x19377cu|0xfffffb2cu)\b")
    for shard in lifted.glob("swd_funcs_*.c"):
        if stale.search(source if shard == path else shard.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy ghost magic storage in {shard.name}")
    write_changed(path, source.encode("utf-8"))

    table = lifted / "swd_table.c"
    source = remove_resume_entries(table.read_text(encoding="utf-8"), 0xaa2c8, (0xaa330,))
    write_changed(table, source.encode("utf-8"))
    return regions
