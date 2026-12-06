"""Restore native storage for the store and equipment menus."""

import re

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


MENU_ARRAY_BINDINGS = {
    0xe0758: ("MaxValue", "swd_equipment_maximum_bonus", 8,
              ((0xa5258, SWD_GOT_BASE), (0xa58ac, 0xa5822))),
    0xe09f4: ("RPos", "swd_store_icon_y_offsets", 8,
              ((0xb6d34, SWD_GOT_BASE), (0xb906c, SWD_GOT_BASE))),
}

TITLE_IMAGES_BINDINGS = {
    0xe0a4c: ("panelImagesID", "swd_display_targets()->title_images", 24, ((0xb9e18, SWD_GOT_BASE),)),
}

MENU_COMMON_IMAGES_BINDINGS = {
    0xe0430: ("menuCommImages", "swd_menu_common_images", 24,
              ((0x9f338, 0x9f2c2), (0x9f378, 0x9f35e),
               *((pool, SWD_GOT_BASE) for pool in (0xa16a8, 0xa1e1c, 0xa7280, 0xa7b0c,
                                                   0xad0ec, 0xafeb4, 0xb90a0)))),
}

STORE_DIFFERENCE_BINDINGS = {
    0xe09fc: ("difDataStore", "swd_store_property_differences", 0x40,
              ((0xb74ac, SWD_GOT_BASE), (0xb7b60, 0xb7abc))),
}

MENU_ATTRIBUTE_BINDINGS = {
    0xe06a0: ("Attv5_calc_dim", "swd_menu_attribute_values", 20,
              ((0xa1e18, SWD_GOT_BASE), (0xa8148, 0xa8064))),
}

EQUIPMENT_SLIDE_BINDINGS = {
    0xe079c: ("dyna", "swd_equipment_menu_slide_x", 4,
              ((0xa6ecc, SWD_GOT_BASE), (0xa7abc, SWD_GOT_BASE), (0xa8378, SWD_GOT_BASE))),
}

MENU_ARRAY_RETIREMENTS = {
    0xe0948: "write-only spread menu state",
    0xe0960: "name confirmation writes directly to the chosen character names",
    0xe0970: "write-only menu title cache",
    0xe08d0: "write-only record menu text cache",
    0xe0828: "write-only magic menu text cache",
    0xe0914: "write-only menu color state",
    0xe0a54: "menu sound playback uses the native audio manager",
}

EQUIPMENT_BONUSES = {
    **dict.fromkeys((0xa505c, 0xa5066, 0xa5108, 0xa5152, 0xa5186,
                     0xa5818, 0xa581e, 0xa5820, 0xa5826), ""),
    0xa507a: "r1 = (uint32_t)(int32_t)swd_equipment_maximum_bonus[r1];",
    0xa507e: "r2 = (uint32_t)(int32_t)swd_equipment_maximum_bonus[r2];",
    0xa5158: "r2 = (uint32_t)(int32_t)swd_equipment_maximum_bonus[r3];",
    0xa518c: "r2 = (uint32_t)(int32_t)swd_equipment_maximum_bonus[r3];",
    0xa5824: "memset(swd_equipment_maximum_bonus, 0, sizeof(swd_equipment_maximum_bonus));",
    **{pc: "swd_equipment_maximum_bonus[0] = (int16_t)r1;"
       for pc in (0xa5836, 0xa584a, 0xa585e, 0xa5870, 0xa5880)},
    **{pc: "swd_equipment_maximum_bonus[1] = (int16_t)r1;" for pc in (0xa5892, 0xa58a4)},
}

STORE_ICON_OFFSETS = {
    **dict.fromkeys((0xb6cd0, 0xb6cd6, 0xb6cda, 0xb6cdc, 0xb6cde,
                     0xb8620, 0xb862a, 0xb862e, 0xb8a66, 0xb8a7a, 0xb8acc), ""),
    0xb6cd8: "memset(swd_store_icon_y_offsets, 0, sizeof(swd_store_icon_y_offsets));",
    0xb8648: "r1 = (uint32_t)(int32_t)swd_store_icon_y_offsets[r7 - 1u];",
    **{pc: f"r3 = (uint16_t)swd_store_icon_y_offsets[{index}];"
       for index, pc in enumerate((0xb8a7c, 0xb8a8c, 0xb8a9c, 0xb8aac))},
    **{pc: f"swd_store_icon_y_offsets[{index}] = (int16_t)r3;"
       for index, pc in enumerate((0xb8a8a, 0xb8a9a, 0xb8aaa, 0xb8aba))},
    0xb8aec: "r2 = (uint16_t)swd_store_icon_y_offsets[r5 >> 1];",
    0xb8b00: "if (!fz && fn == fv) { swd_store_icon_y_offsets[r5 >> 1] = (int16_t)r2; }",
    0xb8b04: "if (fz || fn != fv) { swd_store_icon_y_offsets[r5 >> 1] = (int16_t)r0; }",
}

STORE_DIFFERENCES = {
    **dict.fromkeys((0xb7294, 0xb729e, 0xb72a2, 0xb72c2, 0xb742a, 0xb7436, 0xb7446, 0xb7472,
                     0xb7478, 0xb747a, 0xb79a2, 0xb7a2e, 0xb7aae, 0xb7ab8, 0xb7aba), ""),
    0xb72ca: "swd_store_property_differences[LD32(sp) - 30u].can_equip = r1;",
    0xb72d4: "if (fz) swd_store_property_differences[LD32(sp) - 30u].can_equip = r3;",
    0xb743a: "swd_store_property_differences[LD32(sp) - 30u].bonus[2] = (int32_t)r5;",
    0xb7440: "swd_store_property_differences[LD32(sp) - 30u].bonus[0] = (int32_t)r1;",
    0xb7458: "swd_store_property_differences[LD32(sp) - 30u].bonus[1] = (int32_t)r2;",
    0xb799a: "r9 = (uint32_t)swd_store_property_differences[r0].bonus[1];",
    0xb79d2: "",
    0xb79d6: "r3 = swd_store_property_differences[r0].can_equip;",
    0xb7a26: "r8 = (uint32_t)swd_store_property_differences[r0].bonus[2];",
    0xb7a5c: "",
    0xb7a60: "r3 = swd_store_property_differences[r0].can_equip;",
    0xb7ae0: "r9 = (uint32_t)swd_store_property_differences[r3 >> 4].bonus[0];",
    0xb7b16: "",
    0xb7b1a: "r3 = swd_store_property_differences[r0].can_equip;",
}


def menu_array_regions(module, got, bindings, *, initialized=False):
    regions = set()
    for slot, (symbol, _, size, pools) in bindings.items():
        record = got[slot]
        if ((record.symbol, record.size) != (symbol, size)
                or (not initialized and read_word(module.initial, record.target, size))):
            raise ValueError(f"Unexpected menu array storage for {symbol}")
        aliases = {offset for offset in module.initial if offset % 4 == 0
                   and record.target <= read_word(module.initial, offset, 4) - module.base < record.target + size}
        if aliases != {slot}:
            raise ValueError(f"Unexpected static references to {symbol}")
        for pool, base in pools:
            if read_word(module.initial, pool, 4) != (slot - base) & 0xffffffff:
                raise ValueError(f"Unexpected menu array displacement at {pool:#x}")
        regions.update(((slot, 4), (record.target, size), *((pool, 4) for pool, _ in pools)))
    return regions


def port_menu_common_images(lifted, module, got):
    regions = menu_array_regions(module, got, MENU_COMMON_IMAGES_BINDINGS)
    edits = {
        21: {
            **dict.fromkeys((0x9f278, 0x9f2be, 0x9f2c0, 0x9f2c6, 0x9f2da, 0x9f2ee, 0x9f302,
                             0x9f316, 0x9f326, 0x9f356, 0x9f358, 0x9f35a, 0x9f35e, 0x9f360,
                             0x9f362, 0x9f364, 0x9f366, 0x9f36a, 0x9f36c, 0x9f372), ""),
            0x9f35c: "swd_clear_menu_common_images();",
            0x9f370: "r0 = 0;",
            **{pc: f"r14 = B + {pc + 5:#x}u; swd_load_menu_common_image({index}, "
                   "(const char*)swd_game_pointer(m, r1));"
               for index, pc in enumerate((0x9f2ba, 0x9f2d2, 0x9f2e6, 0x9f2fa, 0x9f30e, 0x9f322))},
            **dict.fromkeys((0xa15e2, 0xa15ea, 0xa15ee, 0xa1618, 0xa1620, 0xa1624,
                             0xa1c04, 0xa1c0c, 0xa1c10, 0xa1c3e, 0xa1c46, 0xa1c4a,
                             0xa1c5c, 0xa1c64, 0xa1c68, 0xa1c70, 0xa1c78, 0xa1c7c,
                             0xa1ce2, 0xa1cea, 0xa1cee, 0xa1cf6, 0xa1cfe, 0xa1d02), ""),
        },
        22: dict.fromkeys((0xa7214, 0xa722a, 0xa7234, 0xa764a, 0xa7660, 0xa766a), ""),
        24: dict.fromkeys((0xac71e, 0xac736, 0xac740, 0xaf604, 0xaf610, 0xaf616), ""),
        26: dict.fromkeys((0xb8868, 0xb8874, 0xb8876), ""),
    }
    draws = {
        21: {0xa15f0: 1, 0xa1626: 2, 0xa1c12: 2, 0xa1c4c: 1, 0xa1c6a: 3, 0xa1c7e: 4, 0xa1cf0: 3, 0xa1d04: 4},
        22: {0xa723e: 0, 0xa7674: 0},
        24: {0xac74a: 0, 0xaf620: 0},
        26: {0xb8878: 5},
    }
    for shard, changes in edits.items():
        changes.update({pc: f"r14 = B + {pc + 5:#x}u;\n"
                            f"if (swd_menu_common_images[{index}]) "
                            f"r0 = (uint32_t)swd_surface_draw_at(swd_menu_common_images[{index}], "
                            "(int32_t)r1, (int32_t)r2);"
                        for pc, index in draws[shard].items()})
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        for header in ("swd_display.h", "swd_surface.h"):
            include = f'#include "{header}"\n'
            if include not in source:
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_store_differences(lifted, module, got):
    regions = menu_array_regions(module, got, STORE_DIFFERENCE_BINDINGS)
    path = lifted / "swd_funcs_026.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), STORE_DIFFERENCES)
    start = source.index("\n", source.rindex("#include ")) + 1
    declarations = """
typedef struct {
  int32_t bonus[3];
  uint32_t can_equip;
} SwdStorePropertyDifference;

static SwdStorePropertyDifference swd_store_property_differences[4];
"""
    write_changed(path, (source[:start] + declarations + source[start:]).encode("utf-8"))
    return regions


def retire_unused_menu_arrays(lifted, module, got):
    regions = menu_array_regions(module, got, {
        0xe0828: ("bdn", None, 20, ((0xac070, 0xac044),)),
        0xe08d0: ("DBStr", None, 12, ((0xaeb50, 0xae9b8),)),
        0xe0914: ("ColorSet", None, 128, ((0xb0680, SWD_GOT_BASE),)),
        0xe0948: ("TSpread", None, 16, ((0xb2294, SWD_GOT_BASE), (0xb3100, SWD_GOT_BASE))),
        0xe0a54: ("wav", None, 8, ((0xba15c, SWD_GOT_BASE),)),
    })
    retirements = {
        23: (0xac03e, 0xac040, 0xac042, 0xac044, 0xac04e, 0xac058, 0xac062, 0xac06c),
        24: (0xae9ac, 0xae9b4, 0xae9b6, 0xae9c0, 0xae9cc, 0xae9e0,
             0xb05c8, 0xb05d2, 0xb05d4, 0xb05d6, 0xb05d8),
        25: (0xb21c4, 0xb21d8, 0xb21de, 0xb21e0, 0xb21e2, 0xb21e4,
             0xb2716, 0xb272a, 0xb272e, 0xb2736),
        26: (0xba0dc, 0xba104),
    }
    for shard, pcs in retirements.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), dict.fromkeys(pcs, ""))
        write_changed(path, source.encode("utf-8"))
    return regions


def retire_unused_name_and_title_storage(lifted, module, got):
    regions = menu_array_regions(module, got, {
        0xe0960: ("TempName", None, 4, ((0xb3190, SWD_GOT_BASE),)),
        0xe0970: ("title", None, 20, ((0xb42a4, 0xb4270),)),
    })
    path = lifted / "swd_funcs_025.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((
            0xb2eba, 0xb2ebc, 0xb2ebe, 0xb2ec0, 0xb2f5a, 0xb2f6c, 0xb2fca, 0xb2fcc,
            0xb2fd0, 0xb2fd2, 0xb2fd4, 0xb2fd6, 0xb2fd8, 0xb2fda, 0xb2fde, 0xb2fe2,
            0xb2fe6, 0xb2fea, 0xb2fec, 0xb2fee, 0xb2ff0, 0xb2ff2, 0xb2ff6, 0xb2ffa, 0xb2ffe, 0xb3002,
            0xb41c0, 0xb426c, 0xb426e, 0xb4270, 0xb427a, 0xb4284, 0xb428e, 0xb4298,
        ), ""),
        # The default name record is already at r10. Use the same field
        # destinations as the map's name dialog and keep its text extraction.
        0xb2f6e: "r1 = r10;",
        0xb2f74: "r1 = r10;",
        0xb2f82: "r1 = r10;",
    })
    write_changed(path, source.encode("utf-8"))
    return regions


def port_menu_attribute_values(lifted, module, got):
    regions = menu_array_regions(module, got, MENU_ATTRIBUTE_BINDINGS)
    for shard, edits in ((21, {
            **dict.fromkeys((0xa1ad4, 0xa1ad8, 0xa1b12, 0xa1b46, 0xa1b7a, 0xa1bae), ""),
            **{pc: f"r2 = r3 + {attribute}u < SWD_MENU_ATTRIBUTE_COUNT ? "
                   f"(uint32_t)(int32_t)swd_menu_attribute_values[r3 + {attribute}u] : 0;"
               for attribute, pc in enumerate((0xa1ae0, 0xa1b14, 0xa1b48, 0xa1b7c, 0xa1bb0))},
        }), (23, {
            **dict.fromkeys((0xa8054, 0xa8060, 0xa8062, 0xa8070, 0xa8078, 0xa8094, 0xa8098,
                             0xa80a2, 0xa80a4, 0xa80a8, 0xa80ac, 0xa810a, 0xa810e), ""),
            0xa80b0: "for (uint32_t attribute = 0; attribute < 4; ++attribute) {\n"
                     "  swd_menu_attribute_values[r8 * 5u + attribute] = (int8_t)(r1 >> (attribute * 8u));\n"
                     "}\n"
                     "swd_menu_attribute_values[r8 * 5u + 4u] = (int8_t)r0;",
            0xa80e4: "r3 = r6 < SWD_MENU_ATTRIBUTE_COUNT ? (uint8_t)swd_menu_attribute_values[r6] : 0;",
            0xa80f4: "if ((fz || fn != fv) && r6 < SWD_MENU_ATTRIBUTE_COUNT) swd_menu_attribute_values[r6] = (int8_t)r0;",
            0xa80f8: "if ((!fz && fn == fv) && r6 < SWD_MENU_ATTRIBUTE_COUNT) swd_menu_attribute_values[r6] = (int8_t)r2;",
            0xa811c: "r3 = r5 < SWD_MENU_ATTRIBUTE_COUNT ? (uint32_t)(int32_t)swd_menu_attribute_values[r5] : 0;",
            0xa8124: "if (fn != fv && r5 < SWD_MENU_ATTRIBUTE_COUNT) swd_menu_attribute_values[r5] = (int8_t)r3;",
            0xa813c: "r2 = r6 < SWD_MENU_ATTRIBUTE_COUNT ? (uint8_t)swd_menu_attribute_values[r6] : 0;",
            0xa8144: "if (r6 < SWD_MENU_ATTRIBUTE_COUNT) swd_menu_attribute_values[r6] = (int8_t)r3;",
        })):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        start = source.index("\n", source.rindex("#include ")) + 1
        additions = '#include "swd_menu_state.h"\n'
        if shard == 23:
            additions += "\nint8_t swd_menu_attribute_values[SWD_MENU_ATTRIBUTE_COUNT];\n"
        write_changed(path, (source[:start] + additions + source[start:]).encode("utf-8"))
    return regions


def port_menu_arrays(lifted, module, got):
    regions = menu_array_regions(module, got, MENU_ARRAY_BINDINGS)

    for shard, name, edits in ((22, "swd_equipment_maximum_bonus", EQUIPMENT_BONUSES),
                               (26, "swd_store_icon_y_offsets", STORE_ICON_OFFSETS)):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        include = source.rindex("#include ")
        start = source.index("\n", include) + 1
        source = source[:start] + f"\nstatic int16_t {name}[4];\n" + source[start:]
        write_changed(path, source.encode("utf-8"))
    return regions


def port_equipment_menu_slide(lifted, module, got):
    regions = menu_array_regions(module, got, EQUIPMENT_SLIDE_BINDINGS)
    zeroed = (0xa6a36, 0xa6a44, 0xa6a4c, 0xa6a54, 0xa6b18, 0xa6bd2, 0xa6c40, 0xa6cf0,
              0xa6d62, 0xa6dfa, 0xa7308, 0xa7314, 0xa7316, 0xa7318, 0xa7348, 0xa736e,
              0xa7386, 0xa73da, 0xa73fa, 0xa741e, 0xa7438, 0xa7476, 0xa7736, 0xa786a,
              0xa78f4, 0xa78fc, 0xa78fe, 0xa7a04)
    reads = {
        "r0": (0xa73e0, 0xa7402, 0xa747a),
        "r2": (0xa6dfc, 0xa7352, 0xa7378, 0xa738a, 0xa7440, 0xa74aa, 0xa7a0a),
        "r3": (0xa6a58, 0xa6b28, 0xa6c48, 0xa6cfc, 0xa6d6a, 0xa7322, 0xa7420),
        "r7": (0xa6be0, 0xa773c, 0xa7880),
    }
    edits = {
        22: {
            **dict.fromkeys(zeroed, ""),
            **{pc: f"{register} = swd_equipment_menu_slide_x;"
               for register, sites in reads.items() for pc in sites},
            0xa732c: "swd_equipment_menu_slide_x = r3;",
        },
        23: {
            0xa8278: "",
            0xa827e: "",
            0xa8280: "swd_equipment_menu_slide_x = r5;",
        },
    }
    for shard, replacements in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), replacements)
        if shard == 22:
            start = source.index("\n", source.rindex("#include ")) + 1
            source = source[:start] + '#include "swd_menu_state.h"\n\nuint32_t swd_equipment_menu_slide_x;\n' + source[start:]
        write_changed(path, source.encode("utf-8"))

    for path in lifted.glob("swd_funcs_*.c"):
        if re.search(r"\b(?:0x1934c0u|0xfffffac4u|dyna)\b", path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy equipment slide access in {path.name}")
    return regions


def port_title_image_storage(_lifted, module, got):
    return menu_array_regions(module, got, TITLE_IMAGES_BINDINGS)
