"""Use native linked nodes for foreground layers and battle encounter regions."""

from port_android import FUNCTION
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


MAP_LAYER_BINDINGS = {
    0xe0a0c: ("gBtlArea", "swd_map_objects.battle_areas", 0x18,
              ((0xb9424, SWD_GOT_BASE), (0xcbf40, SWD_GOT_BASE), (0xcea54, SWD_GOT_BASE))),
    0xe0a10: ("gLayer", "swd_map_objects.layers", 0x20,
              ((0xb9428, SWD_GOT_BASE), (0xbb3d4, SWD_GOT_BASE), (0xbbbc4, SWD_GOT_BASE),
               (0xc769c, 0xc750e), (0xcea6c, SWD_GOT_BASE))),
}


def layer_member(register, field):
    return f"((SwdMapLayer*)swd_game_pointer(m, {register}))->{field}"


def layer_dimensions(register):
    return (f"r1 = swd_game_offset(&{layer_member(register, 'width')});\n"
            f"r2 = swd_game_offset(&{layer_member(register, 'height')});")


def prepend_layer(register):
    return (f"SwdMapLayer* layer = (SwdMapLayer*)swd_game_pointer(m, {register});\n"
            "layer->next = swd_map_objects.layers;\n"
            "swd_map_objects.layers = layer;")


LAYER_LOADING = {
    **dict.fromkeys((0xb923e, 0xb9240, 0xb9244, 0xb9246, 0xb9248, 0xb924a, 0xb924e, 0xb9250, 0xb9252,
                     0xb9274, 0xb9276, 0xb927a, 0xb927c, 0xb927e, 0xb9280, 0xb9282, 0xb9286, 0xb9288,
                     0xb928c, 0xb928e, 0xb9290, 0xbb1b0, 0xbb1b4, 0xbb1b6, 0xbb1b8, 0xbb1a2, 0xbb1a6,
                     0xbbb3c, 0xbbb42, 0xbbb48, 0xbbb50, 0xbbb68), ""),
    0xb9242: "swd_clear_battle_areas();",
    0xb9278: "swd_clear_map_layers();",
    0xbb0f4: "{ uint32_t r_ = sizeof(SwdMapLayer); NZ(r_); r0 = r_; }",
    0xbb0fc: "{ uint32_t r_ = sizeof(SwdMapLayer); NZ(r_); r2 = r_; }",
    **{pc: f"{layer_member('r5', field)} = (uint16_t)r3;" for pc, field in {
        0xbb10a: "width", 0xbb112: "height", 0xbb11a: "left", 0xbb122: "top", 0xbb12a: "right",
        0xbb132: "bottom", 0xbb138: "draw_mode", 0xbb13e: "scroll_x", 0xbb144: "scroll_y",
    }.items()},
    0xbb168: f"{layer_member('r5', 'pixels')} = swd_game_pointer(m, r3);",
    0xbb196: f"r1 = swd_game_offset({layer_member('r5', 'pixels')});",
    0xbb1a0: f"r0 = swd_game_offset({layer_member('r5', 'pixels')});\n" + layer_dimensions("r5"),
    0xbb1ba: prepend_layer("r5"),
    0xbbad4: "{ uint32_t r_ = sizeof(SwdMapLayer); NZ(r_); r0 = r_; }",
    0xbbadc: "{ uint32_t r_ = sizeof(SwdMapLayer); NZ(r_); r2 = r_; }",
    0xbbae4: f"{layer_member('r9', 'pixels')} = swd_game_pointer(m, r5);",
    **{pc: f"{layer_member('r9', field)} = (uint16_t)r3;" for pc, field in {
        0xbbaea: "width", 0xbbaf0: "height", 0xbbaf8: "left", 0xbbb00: "top",
        0xbbb08: "right", 0xbbb10: "bottom", 0xbbb1a: "draw_mode", 0xbbb24: "scroll_x", 0xbbb2e: "scroll_y",
    }.items()},
    0xbbb54: prepend_layer("r9"),
    0xbbb64: layer_dimensions("r9"),
}

LAYER_DRAW = {
    **dict.fromkeys((0xc7504, 0xc750a, 0xc750c, 0xc7512, 0xc7534, 0xc763c, 0xc7666), ""),
    0xc750e: "sp -= 0x54u + sizeof(layer);",
    0xc7510: "layer = swd_map_objects.layers;\nmemcpy(sp + 0x54u, &layer, sizeof(layer));",
    0xc7514: "if (!layer) goto L_c766c;",
    0xc7532: "layer = layer->next;\nmemcpy(sp + 0x54u, &layer, sizeof(layer));",
    0xc7536: "if (!layer) goto L_c766c;",
    0xc7552: "r11 = layer->right;",
    0xc755c: "r6 = layer->left;",
    0xc7562: "r3 = layer->top;",
    0xc756c: "r11 = layer->bottom;",
    0xc75da: "r2 = layer->scroll_x;",
    0xc7604: "r12 = layer->scroll_y;",
    0xc7636: "r14 = layer->height;",
    0xc7642: "r2 = layer->width;",
    0xc7644: "swd_PicBuffer16 = layer->pixels;",
    0xc7664: "layer = layer->next;\nmemcpy(sp + 0x54u, &layer, sizeof(layer));",
    0xc7668: "if (layer) { RC_TICK(); goto L_c753a; }",
    0xc766c: "sp += 0x54u + sizeof(layer);",
}

BATTLE_AREA = {
    **dict.fromkeys((0xcbde4, 0xcbe0c, 0xcbe14, 0xcbe16, 0xcbe18, 0xcbe1a, 0xcbe1c, 0xcbe1e,
                     0xcbe20, 0xcbe22, 0xcbe26, 0xcbe28, 0xcbe2a, 0xcbe2c, 0xcbec0, 0xcbec4, 0xcbede), ""),
    0xcbe0e: "r14 = B + 0xcbe13u;",
    0xcbe12: "{\n"
             "  SwdBattleArea* new_area = swd_allocate_or_throw(sizeof(*new_area));\n"
             "  *new_area = (SwdBattleArea){\n"
             "    .left = LD16(r4 + 2u), .top = LD16(r4 + 4u),\n"
             "    .right = LD16(r4 + 6u), .bottom = LD16(r4 + 8u),\n"
             "    .encounter_table_offset = LD32(r4 + 10u), .next = swd_map_objects.battle_areas,\n"
             "  };\n"
             "  swd_map_objects.battle_areas = new_area;\n"
             "}",
    0xcbeca: "area = swd_map_objects.battle_areas;",
    0xcbed8: "if (area) goto L_cbee2;",
    0xcbedc: "area = area->next;",
    0xcbee0: "if (!area) { RC_TICK(); goto L_cbe54; }",
    0xcbee2: "r2 = area->left;",
    0xcbee8: "r2 = area->right;",
    0xcbeee: "r2 = area->top;",
    0xcbef4: "r2 = area->bottom;",
    0xcbefc: "r3 = area->encounter_table_offset;",
}

MAP_RELOAD = {
    **dict.fromkeys((0xce18c, 0xce196, 0xce19a, 0xce19c, 0xce19e, 0xce1a0, 0xce1a4, 0xce1a6, 0xce1a8,
                     0xce236, 0xce23a, 0xce242, 0xce244, 0xce246, 0xce24a, 0xce24c, 0xce250, 0xce252,
                     0xce256, 0xce25a, 0xce25c, 0xce402), ""),
    0xce198: "swd_clear_battle_areas();",
    0xce23e: "swd_clear_map_layers();",
}

CLEAR_MAP_REGIONS = """void swd_clear_map_layers(void) {
  while (swd_map_objects.layers) {
    SwdMapLayer* layer = swd_map_objects.layers;
    swd_map_objects.layers = layer->next;
    swd_heap_release(layer->pixels);
    swd_heap_release(layer);
  }
}

void swd_clear_battle_areas(void) {
  while (swd_map_objects.battle_areas) {
    SwdBattleArea* area = swd_map_objects.battle_areas;
    swd_map_objects.battle_areas = area->next;
    swd_heap_release(area);
  }
}

"""


def port_map_layers(lifted, module, got):
    regions = menu_array_regions(module, got, MAP_LAYER_BINDINGS)
    for shard, edits in ((26, LAYER_LOADING), (29, LAYER_DRAW | BATTLE_AREA), (30, MAP_RELOAD)):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_map_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
        if shard == 29:
            def add_native_cursors(match):
                if match[2] == "000c7504":
                    declaration = ("  SwdMapLayer* layer = NULL;\n"
                                   "  if (rc_entry_offset(s, B) != 0xc7504u) {\n"
                                   "    memcpy(&layer, sp + 0x54u, sizeof(layer));\n"
                                   "  }\n")
                    return CLEAR_MAP_REGIONS + match[0].replace("  RC_SYNC_IN();\n", "  RC_SYNC_IN();\n" + declaration, 1)
                if match[2] == "000cbe40":
                    return match[0].replace("  RC_SYNC_IN();\n", "  RC_SYNC_IN();\n  SwdBattleArea* area = NULL;\n", 1)
                return match[0]

            source = FUNCTION.sub(add_native_cursors, source)
        write_changed(path, source.encode("utf-8"))
    return regions
