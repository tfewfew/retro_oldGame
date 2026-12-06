"""Use named cloud and bird state in weather updates and map initialization."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


WEATHER_PATH_BINDINGS = {
    0xe0bb4: ("CloudPath", "swd_map_objects.cloud_paths", (0xc7dfc, 0xccfac, 0xcea10)),
    0xe0bb8: ("CloudPath2", "swd_map_objects.cloud_animations", (0xc7e00, 0xcea94)),
    0xe0bbc: ("CloudPath3", "swd_map_objects.cloud_opacities", (0xc7e04, 0xcea98)),
    0xe0bd8: ("Bird", "swd_map_objects.birds", (0xc899c, 0xcea18)),
}

FOG_STRIP_BINDINGS = {
    0xe0be4: ("fln", "swd_fog_strips[].width_bytes", 0x80,
              ((0xc8ba8, SWD_GOT_BASE), (0xcf1a8, SWD_GOT_BASE))),
    0xe0be8: ("fsp", "swd_fog_strips[].screen_position", 0x100,
              ((0xc8bac, SWD_GOT_BASE), (0xcf1a4, SWD_GOT_BASE))),
    0xe0bec: ("fhg", "swd_fog_strips[].height", 0x80,
              ((0xc8bb0, SWD_GOT_BASE), (0xcf1ac, SWD_GOT_BASE))),
}

CLOUD = "swd_map_objects.cloud_paths[r5]"
ANIMATION = "swd_map_objects.cloud_animations[r5]"
OPACITY = "swd_map_objects.cloud_opacities[r5]"
BIRD = "swd_map_objects.birds[r6]"
DRAWN_BIRD = "swd_map_objects.birds[r6 - 1u]"

CLOUD_UPDATE = {
    **dict.fromkeys((0xc7ade, 0xc7ae4, 0xc7aea, 0xc7afe, 0xc7b00, 0xc7b0c, 0xc7b14, 0xc7b16,
                     0xc7b1a, 0xc7b20, 0xc7bd2, 0xc7bd8, 0xc7bdc, 0xc7be0, 0xc7be4), ""),
    0xc7af0: "r5 = 0;",
    0xc7b38: f"r3 = {CLOUD}.x;",
    0xc7b74: f"{ANIMATION}.target_delay = r0;",
    0xc7b7e: f"{OPACITY}.target_alpha = r0;",
    0xc7b98: f"{ANIMATION}.image_id = r2;",
    0xc7bbe: f"{CLOUD}.x = r0; {CLOUD}.y = r3;",
    0xc7bc8: f"{CLOUD}.step_x = r0;",
    0xc7bd0: f"{CLOUD}.step_y = r0;",
    0xc7bd6: "r5 += 1u;",
    0xc7bde: "(void)ADDS(r5, ~(uint32_t)SWD_ACTIVE_CLOUD_COUNT, 1);",
    0xc7bf0: f"r0 = {CLOUD}.y;",
    0xc7c06: f"r2 = {ANIMATION}.elapsed;",
    0xc7c0c: f"{ANIMATION}.elapsed = r2;",
    0xc7c10: f"r12 = {ANIMATION}.delay;",
    0xc7c1e: f"{ANIMATION}.elapsed = r14;",
    0xc7c3e: f"r1 = {CLOUD}.step_x;",
    0xc7c48: f"{CLOUD}.x = r2;",
    0xc7c4c: f"r3 = {CLOUD}.step_y;",
    0xc7c5c: f"{CLOUD}.y = r0;",
    0xc7c64: f"r2 = {ANIMATION}.target_delay;",
    0xc7c78: f"{ANIMATION}.delay = r3;",
    0xc7c84: f"r2 = {OPACITY}.target_alpha;",
    0xc7c88: f"r3 = {OPACITY}.alpha;",
    0xc7c9a: f"{OPACITY}.alpha = r3;",
    0xc7ca4: f"r3 = {ANIMATION}.image_id;",
    0xc7ce2: f"r2 = {OPACITY}.alpha;",
    0xc7cf2: f"r1 = {OPACITY}.alpha;",
    0xc7d08: f"r1 = {OPACITY}.alpha;",
    0xc7d24: f"r14 = {CLOUD}.y;",
    0xc7d2c: f"r1 = {CLOUD}.x;",
    0xc7d76: f"{CLOUD}.x = r0; {CLOUD}.y = r3;",
    0xc7d84: f"{CLOUD}.step_x = r3;",
    0xc7d8c: f"{CLOUD}.step_y = r0;",
    0xc7d9e: f"{CLOUD}.x = r0; {CLOUD}.y = r2;",
    0xc7daa: f"{CLOUD}.step_x = r0;",
    0xc7db4: f"{CLOUD}.step_y = r0;",
    0xc7dd8: f"r3 = {ANIMATION}.delay;",
    0xc7dde: f"{ANIMATION}.target_delay = r0;",
    0xc7dee: f"{OPACITY}.target_alpha = r0;",
}

BIRD_UPDATE = {
    **dict.fromkeys((0xc87c0, 0xc87dc, 0xc87e4, 0xc885c), ""),
    0xc87ce: "r6 = 0;",
    0xc87f6: f"r3 = {BIRD}.x;",
    0xc8804: f"{BIRD}.x = r0;",
    0xc880e: f"{BIRD}.y = r0;",
    0xc881a: f"{BIRD}.step_y = r0;",
    0xc8824: f"{BIRD}.step_x = r0;",
    0xc882c: f"if (fz) {{ {BIRD}.step_x = r1; }}",
    0xc8830: f"r3 = {BIRD}.step_y;",
    0xc884c: "r6 = ADDS(r6, 1u, 0);",
    0xc8868: f"r0 = {DRAWN_BIRD}.x;",
    0xc8874: f"r1 = {DRAWN_BIRD}.y;",
    0xc889c: f"r2 = {DRAWN_BIRD}.step_x;",
    0xc88a0: f"r1 = {DRAWN_BIRD}.x;",
    0xc88a4: f"r3 = {DRAWN_BIRD}.y;",
    0xc88aa: f"{DRAWN_BIRD}.x = r2;",
    0xc88ae: f"r2 = {DRAWN_BIRD}.step_y;",
    0xc88b2: "(void)ADDS(r6, ~(uint32_t)SWD_BIRD_COUNT, 1);",
    0xc88b6: f"{DRAWN_BIRD}.y = r3;",
    0xc88d4: f"r2 = {BIRD}.y;",
    0xc88fe: f"r2 = {BIRD}.step_x;",
    0xc8906: f"{BIRD}.x = r2;",
    0xc890a: f"r2 = {BIRD}.step_x;",
    0xc890c: f"r3 = {BIRD}.step_y;",
    0xc892e: f"r3 = {BIRD}.step_y;",
    0xc893a: f"if ((!fz && fn == fv)) {{ {BIRD}.step_y = r3; }}",
    0xc8942: f"if (fn == fv) {{ {BIRD}.step_y = r0; }}",
    0xc8948: f"if (fn != fv) {{ {BIRD}.step_y = r3; }}",
    0xc894a: f"r3 = {BIRD}.step_x;",
    0xc8952: f"r3 = {BIRD}.step_y;",
    0xc8958: f"{BIRD}.step_x = r0;",
    0xc8966: f"r3 = {BIRD}.step_y;",
    0xc896c: f"{BIRD}.step_x = r2;",
    0xc897c: f"{BIRD}.step_x = r3;",
    0xc8984: f"{BIRD}.step_x = r2;",
}

CLOUD_FILL = "memset(swd_map_objects.cloud_paths, 0x0f, sizeof(swd_map_objects.cloud_paths));"

WEATHER_INIT = {
    **dict.fromkeys((0xcd82c, 0xcd82e, 0xcd832, 0xcd834, 0xcd838, 0xcd83a, 0xcd83c,
                     0xce00e, 0xce012, 0xce014, 0xce016, 0xce018, 0xce01a,
                     0xce02a, 0xce02e, 0xce034, 0xce038, 0xce03a, 0xce03c,
                     0xce356, 0xce35e, 0xce362, 0xce36c, 0xce36e, 0xce370, 0xce374,
                     0xce376, 0xce378, 0xce37a, 0xce37c, 0xce37e, 0xce382,
                     0xce38e, 0xce392, 0xce3a8, 0xce3f4, 0xce3f8, 0xce3fa, 0xce3fc), ""),
    0xcd836: "swd_reset_bird_flights();",
    0xce01c: f"r14 = B + 0xce021u; {CLOUD_FILL}",
    0xce036: "swd_reset_bird_flights();",
    0xce39a: "swd_map_objects.cloud_animations[r7].target_delay = r2;",
    0xce3b2: "swd_map_objects.cloud_opacities[r7].target_alpha = r3;",
    0xce3bc: "swd_map_objects.cloud_animations[r7].image_id = r3;",
    0xce3c8: "swd_map_objects.cloud_paths[r7].x = r0;",
    0xce3d2: "r7 += 1u;",
    0xce3d4: "swd_map_objects.cloud_paths[r7 - 1u].y = r0;",
    0xce3e0: "swd_map_objects.cloud_paths[r7 - 1u].step_x = r2;",
    0xce3e8: "(void)ADDS(r7, ~(uint32_t)SWD_CLOUD_PATH_COUNT, 1);",
    0xce3ee: "swd_map_objects.cloud_paths[r7 - 1u].step_y = r0;",
}


def port_weather_paths(lifted, module, got):
    regions = set()
    for slot, (name, _, pools) in WEATHER_PATH_BINDINGS.items():
        record = got[slot]
        if (record.symbol, record.size, read_word(module.initial, record.target, record.size)) != (name, 0x40, 0):
            raise ValueError(f"Unexpected weather path storage for {name}")
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Unexpected weather path displacement at {pool:#x}")
        regions.update(((slot, 4), (record.target, record.size), *((pool, 4) for pool in pools)))

    if read_word(module.initial, 0xcd840, 4) != 0xe0bd8 - 0xcd836:
        raise ValueError("Unexpected bird reset address literal")
    regions.add((0xcd840, 4))

    # The title renderer uses the same number as a PC-relative displacement.
    # Its surface slot is at 0xa63fc + 0xecd0c + 8.
    if read_word(module.initial, 0xa674c, 4) != 0xecd0c:
        raise ValueError("Unexpected title renderer surface displacement")
    regions.add((0xa674c, 4))

    for shard, edits in {
        22: {0xa63ee: "", 0xa63f8: "", 0xa63fa: "r3 = LD32(B + 0x193110u);"},
        29: {**CLOUD_UPDATE, **BIRD_UPDATE, **dict.fromkeys((0xcca5a, 0xcca5e, 0xcca66, 0xcca68), ""),
             0xcca6c: f"r14 = B + 0xcca71u; {CLOUD_FILL}"},
        30: WEATHER_INIT,
    }.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_map_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions


FOG_UPDATE = {
    **dict.fromkeys((
        0xc89b2, 0xc89b6, 0xc89b8, 0xc89c6, 0xc89d4, 0xc89d6, 0xc89da, 0xc89dc, 0xc89de, 0xc89e2,
        0xc89e8, 0xc89ea, 0xc89ee, 0xc89f0, 0xc89f4, 0xc89f8, 0xc89fe, 0xc8a4e, 0xc8a56,
        0xc8a6e, 0xc8a70, 0xc8a72, 0xc8a74, 0xc8a7a, 0xc8ae2, 0xc8ae4, 0xc8ae6, 0xc8aea,
        0xc8aee, 0xc8b04, 0xc8b06, 0xc8b0a, 0xc8b0c, 0xc8b0e, 0xc8b14, 0xc8b18, 0xc8b1a,
        0xc8b1c, 0xc8b1e, 0xc8b20, 0xc8b24, 0xc8b26, 0xc8b28, 0xc8b2c, 0xc8b30, 0xc8b32,
        0xc8b34, 0xc8b38, 0xc8b3c, 0xc8b50, 0xc8b52, 0xc8b56, 0xc8b58, 0xc8b5a, 0xc8b60,
        0xc8b64, 0xc8b66, 0xc8b68, 0xc8b96, 0xc8b98, 0xc8b9c, 0xc8b9e,
    ), ""),
    0xc89e4: "r10 = 0;",
    0xc8a0e: "swd_fog_strips[(r8 + r11) >> 1].width_bytes = (uint16_t)r3;",
    0xc8a1e: "swd_fog_strips[r5 >> 2].screen_position = r3; r5 += 4u;",
    0xc8a2c: "swd_fog_strips[(r8 + r11) >> 1].height = (int16_t)r0;",
    0xc8a5e: "ST32(sp + 0xcu, 0u);",
    0xc8a64: "r10 = r3;",
    0xc8a76: "r5 = (uint32_t)(int32_t)swd_fog_strips[(r10 + r7) >> 1].height;",
    0xc8a7e: "r0 = swd_fog_strips[r8 >> 2].screen_position; r8 += 4u;",
    0xc8a82: "r6 = swd_fog_strips[(r10 + r7) >> 1].width_bytes;",
    0xc8ae8: "r4 = 0;",
    0xc8afa: "swd_fog_strips[r4++].width_bytes = (uint16_t)r3;",
    0xc8afe: "(void)ADDS(r4, ~(uint32_t)SWD_FOG_STRIP_COUNT, 1);",
    0xc8b36: "r4 = 0;",
    0xc8b46: "swd_fog_strips[r4++].height = (int16_t)r0;",
    0xc8b4a: "(void)ADDS(r4, ~(uint32_t)SWD_FOG_STRIP_COUNT, 1);",
    0xc8b6c: "r6 = 0;",
    0xc8b7e: "swd_fog_strips[(r6 + r4) >> 2].screen_position = r3;",
    0xc8b9a: "r3 = swd_gFogCount;\n{ RC_TICK(); goto L_c8a54; }",
}

FOG_RESET = {
    **dict.fromkeys((0xcf13a, 0xcf13c, 0xcf140, 0xcf146, 0xcf14e, 0xcf150, 0xcf152, 0xcf154, 0xcf158,
                     0xcf15a, 0xcf15c, 0xcf160, 0xcf162, 0xcf166, 0xcf16a, 0xcf16e, 0xcf172, 0xcf174,
                     0xcf178, 0xcf17a, 0xcf17c, 0xcf17e, 0xcf180, 0xcf182, 0xcf184, 0xcf186, 0xcf188), ""),
    0xcf148: "r14 = B + 0xcf14du;",
    0xcf14c: "for (uint32_t i = 0; i < SWD_FOG_STRIP_COUNT; ++i) {\n"
             "  swd_fog_strips[i] = (SwdFogStrip){0, 4, 1};\n"
             "}",
}


def port_fog_strips(lifted, module, got):
    regions = menu_array_regions(module, got, FOG_STRIP_BINDINGS)
    for shard, edits in ((29, FOG_UPDATE), (30, FOG_RESET)):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_display.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_display.h"\n', 1)
        if shard == 29:
            source = source.replace("/* _Z9FogScreenv */",
                                    "SwdFogStrip swd_fog_strips[SWD_FOG_STRIP_COUNT];\n\n/* _Z9FogScreenv */", 1)
        write_changed(path, source.encode("utf-8"))
    return regions
