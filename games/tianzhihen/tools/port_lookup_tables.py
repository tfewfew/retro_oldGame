"""Give recovered numeric tables native storage and update their consumers."""
import struct

from port_events import replace_instructions
from source_inputs import write_changed


# Symbol, image offset, GOT slot, native name, C type and array format.
TABLES = (
    ("FSinTab", 0xe422c, 0xdf810, "water_sine", "int32_t", "2048i"),
    ("FCosTab", 0xe222c, 0xdf814, "water_cosine", "int32_t", "2048i"),
    ("FSin360", 0xe1534, 0xe0c4c, "angle_sine", "int16_t", "360h"),
    ("g_cost_table", 0xe6230, 0xdf8c0, "path_cost", "double", "9d"),
    ("identitymtx", 0xe1108, 0xdf4a0, "identity_matrix", "float", "16f"),
    ("bsplinebais", 0xe1048, 0xdf4a4, "spline_basis", "float", "16f"),
    ("bsplinedrvt", 0xe1008, 0xdf4a8, "spline_derivative", "float", "16f"),
    ("benzierbais", 0xe10c8, 0xdf4ac, "bezier_basis", "float", "16f"),
    ("benzierdrvt", 0xe1088, 0xdf4b0, "bezier_derivative", "float", "16f"),
    ("equipType", 0xe1804, 0xe0778, "equipment_types", "uint32_t", "11I"),
    ("GlassColor", 0xe63ec, 0xe0204, "glass_colors", "uint32_t", "18I"),
    ("FlyPosY1", 0xe6448, 0xe02f0, "flight_y_offsets", "int16_t", "8h"),
    ("FlyPosX1", 0xe6458, 0xe02f4, "flight_x_offsets", "int16_t", "8h"),
    ("rBlendRes", 0x109654, 0xdf56c, "blend_red", "uint32_t", "64I"),
    ("gBlendRes", 0x109554, 0xdf568, "blend_green", "uint32_t", "64I"),
    ("bBlendRes", 0x109454, 0xdf570, "blend_blue", "uint32_t", "64I"),
    ("Table_Red", 0x109c10, 0xdf5e8, "pixel_red", "uint32_t", "128I"),
    ("Table_Green", 0x109a10, 0xdf5ec, "pixel_green", "uint32_t", "128I"),
    ("Table_Blue", 0x109810, 0xdf5f0, "pixel_blue", "uint32_t", "128I"),
    ("Screen_Shack_Y", 0xe62e8, 0xe00d0, "screen_shake_y", "int8_t", "15b"),
    ("ManListPos", 0xe63cc, 0xe01c8, "party_positions", "uint32_t", "4I"),
    ("FightListRange", 0xe63dc, 0xe01fc, "battle_list_bounds", "uint32_t", "4I"),
    # ShowHitBar draws a fourth mark using the halfword following HitPos.
    ("HitPos", 0xe628c, 0xdfa94, "hit_bar_positions", "uint16_t", "4H"),
    ("hity", 0xe6574, 0xe030c, "hit_text_y_offsets", "int32_t", "10i"),
    ("QuackUp", 0xe64b0, 0xe0310, "quack_up_offsets", "int16_t", "24h"),
    ("ManQuack1", 0xe64e0, 0xe0314, "man_quack_wide_offsets", "uint16_t", "12H"),
    ("ManQuack", 0xe64f8, 0xe0318, "man_quack_offsets", "int8_t", "16b"),
    ("quackxy", 0xe6508, 0xe031c, "quack_xy_offsets", "int32_t", "12i"),
    ("hinv", 0xe6538, 0xe0324, "hinv", "int32_t", "15i"),
    ("ManAct", 0xe62fc, 0xdffcc, "party_initial_actions", "uint32_t", "4I"),
    ("PTYPEnew", 0xe1830, 0xe090c, "spread_item_types", "uint32_t", "7I"),
    ("_lzo_crc32_table", 0xdc114, 0xdf490, None, None, "256I"),
)
MUTABLE_TABLES = frozenset(("pixel_red", "pixel_green", "pixel_blue"))
LOOKUP_RETIRED_POOLS = {
    0x31c68: 0xffffe890, 0x31c6c: 0xffffe894, 0x31c70: 0xffffe898,
    0x3294c: 0xffffe910, 0x32950: 0xffffe914, 0x32954: 0xffffe918,
    0x36204: 0xffffe914, 0x36208: 0xffffe910, 0x36210: 0xffffe918,
    0x602d0: 0xfffff3f8, 0x6e9e0: 0x71838, 0x6eaa8: 0x71774,
    0x737c4: 0xfffff524, 0x738f4: 0xfffff524, 0x740fc: 0xfffff524, 0x7447c: 0xfffff524,
    0x74830: 0xfffff524, 0x74ba4: 0xfffff524, 0x78f68: 0xfffff524, 0x7936c: 0xfffff524,
    0x83a50: 0x5c944, 0x83a54: 0x5c93e,
    0x564e0: 0xffffedbc,
    0x8a118: 0xfffff634, 0x8ac74: 0xfffff634,
    0x8d344: 0xfffff638, 0x8d348: 0xfffff63c, 0x8d364: 0xfffff640, 0x8d368: 0xfffff644,
    0x927ec: 0xfffff64c,
    0x5bd38: 0xfffff2f4, 0xb03fc: 0xfffffc34,
}


def crc_table_word(value):
    for _ in range(8):
        value = (value >> 1) ^ (0xedb88320 if value & 1 else 0)
    return value


def lookup_definition(name, c_type, values):
    storage = "" if name in MUTABLE_TABLES else "const "
    declaration = f"{storage}{c_type} swd_lookup_{name}[{len(values)}]"
    if not any(values) and c_type == "uint32_t":
        return declaration, declaration + " = {0};"
    suffix = "f" if c_type == "float" else ""
    literals = [value.hex() + suffix if isinstance(value, float) else str(value)
                for value in values]
    rows = ["    " + ", ".join(literals[i:i + 12]) + "," for i in range(0, len(literals), 12)]
    return declaration, declaration + " = {\n" + "\n".join(rows) + "\n};"


def extract_lookup_tables(image, exports, relocations, base, output):
    declarations = []
    definitions = []
    bytes_removed = 0
    for symbol, offset, slot, name, c_type, shape in TABLES:
        fmt = "<" + shape
        size = struct.calcsize(fmt)
        if exports.get(symbol) != (base + offset, False):
            raise ValueError(f"Unexpected address of {symbol}")
        aliases = {address for address, target in relocations.items()
                   if base + offset <= target < base + offset + size}
        if aliases != {slot} or struct.unpack_from("<I", image, slot)[0] != base + offset:
            raise ValueError(f"Unexpected relocation to {symbol}: {sorted(map(hex, aliases))}")

        values = struct.unpack_from(fmt, image, offset)
        if name is None:
            if values != tuple(map(crc_table_word, range(256))):
                raise ValueError("The original LZO checksum table differs from zlib CRC-32")
        else:
            declaration, definition = lookup_definition(name, c_type, values)
            declarations.append(f"extern {declaration};")
            definitions.append(definition)
        del exports[symbol]
        image[offset:offset + size] = bytes(size)
        image[slot:slot + 4] = bytes(4)
        bytes_removed += size

    banner = "// Generated by port_lookup_tables.py from the pinned release.\n"
    header = banner + "#pragma once\n\n#include <stdint.h>\n\n" + "\n".join(declarations) + "\n"
    source = banner + '#include "swd_lookup_tables.h"\n\n' + "\n\n".join(definitions) + "\n"
    write_changed(output / "swd_lookup_tables.h", header.encode("utf-8"))
    write_changed(output / "swd_lookup_tables.c", source.encode("utf-8"))
    print(f"{len(TABLES)} lookup tables removed from the game image ({bytes_removed:,} bytes of table data)")


LOOKUP_RESUMES = {
    0x2dd80: (0x2dd93,),
    0x2dda4: (0x2ddbf,),
    0x2dee4: (0x2df1d,),
    0x2df3c: (0x2df75,),
    0x2e1d8: (0x2e22d, 0x2e235, 0x2e241),
    0x2e34c: (0x2e3b3, 0x2e3c1, 0x2e3f5, 0x2e3fd),
    0x32054: (0x3248d, 0x3249d, 0x324ad),
    0x7a358: (0x7a41d,),
}

# The menu bounds immediately follow the four party positions in the original
# image. The left/right selectors also read the first bounds value as a fallback.
BATTLE_LIST_BOUNDS = {
    0x737ec: (0x7387c, 0x7388c, {
        0x73892: ("r2", 2), 0x73894: ("r3", 3), 0x738aa: ("r3", 2), 0x738b0: ("r4", 3),
    }),
    0x73db4: (0x73e3a, 0x73e48, {
        0x73e50: ("r2", 2), 0x73e54: ("r3", 3), 0x73e6a: ("r3", 2), 0x73e98: ("r14", 3), 0x73ea0: ("r3", 2),
    }),
    0x7412c: (0x741a8, 0x741b6, {
        0x741be: ("r2", 2), 0x741c2: ("r3", 3), 0x741d8: ("r3", 2), 0x74218: ("r3", 2), 0x7421c: ("r7", 3),
    }),
    0x744ac: (0x74530, 0x7453a, {
        0x74544: ("r3", 3), 0x74548: ("r2", 2), 0x7455c: ("r3", 2), 0x74588: ("r14", 3), 0x7458c: ("r3", 2),
    }),
    0x74858: (0x748b2, 0x748bc, {
        0x748c2: ("r2", 2), 0x748c4: ("r3", 3), 0x748d8: ("r3", 2), 0x74906: ("r3", 2), 0x74908: ("r6", 3),
    }),
    0x789e4: (0x78ad2, 0x78ae2, {
        0x78aea: ("r2", 2), 0x78aee: ("r3", 3), 0x78b0e: ("r1", 3), 0x78b16: ("r3", 2),
    }),
    0x78fb4: (0x79040, 0x7904c, {
        0x79056: ("r2", 2), 0x79058: ("r3", 3), 0x7906c: ("r3", 2), 0x790a4: ("r3", 2), 0x790a6: ("r6", 3),
    }),
}
LOOKUP_CHANGES = {
    0x5af68: {
        0x5b786: "",
        0x5b792: "",
        0x5b7a4: "r1 = r1 < 4u ? swd_lookup_party_initial_actions[r1] : 0;",
    },
    0xb0274: {
        **dict.fromkeys((0xb0392, 0xb0398, 0xb03bc, 0xb03c2, 0xb03d6, 0xb03dc), ""),
        0xb039c: "r1 = r6 < 7u ? swd_lookup_spread_item_types[r6] : 0;",
        0xb03a4: "r1 = swd_lookup_spread_item_types[6];",
        0xb03a6: "r3 = swd_lookup_spread_item_types[3];",
        0xb03c6: "r2 = swd_lookup_spread_item_types[3];",
        0xb03e0: "r2 = swd_lookup_spread_item_types[6];",
    },
    0x56360: {
        0x563be: "",
        0x563d0: "",
        0x563d8: "",
        0x563e4: "r0 = swd_lookup_hit_bar_positions[r5 - 1u];",
        0x5642c: "r3 = swd_lookup_hit_bar_positions[r5 - 1u];",
    },
    0x2dd80: {
        **dict.fromkeys((0x2dd84, 0x2dd88, 0x2dd8a, 0x2dd8c), ""),
        0x2dd8e: "memcpy(m + r4, swd_lookup_identity_matrix, sizeof(swd_lookup_identity_matrix));",
    },
    0x2dda4: {
        **dict.fromkeys((0x2ddae, 0x2ddb4, 0x2ddb6, 0x2ddb8), ""),
        0x2ddba: "memcpy(m + r5, swd_lookup_identity_matrix, sizeof(swd_lookup_identity_matrix));",
    },
    0x2dee4: {
        **dict.fromkeys((0x2df00, 0x2df06, 0x2df0c, 0x2df0e, 0x2df14), ""),
        0x2df18: "swd_curve_weights(sp, swd_lookup_spline_basis, FS(15));",
    },
    0x2df3c: {
        **dict.fromkeys((0x2df58, 0x2df5e, 0x2df64, 0x2df66, 0x2df6c), ""),
        0x2df70: "swd_curve_weights(sp, swd_lookup_spline_derivative, FS(15));",
    },
    0x2e1d8: {
        **dict.fromkeys((0x2e1f2, 0x2e1f8, 0x2e1fa, 0x2e202, 0x2e22c, 0x2e22e,
                         0x2e230, 0x2e234), ""),
        0x2e228: "swd_curve_multiply_row(m + r0, m + r1, swd_lookup_bezier_basis);",
        0x2e23c: "swd_curve_multiply_column(m + r0, swd_lookup_bezier_basis, m + r2);",
    },
    0x2e34c: {
        **dict.fromkeys((0x2e366, 0x2e370, 0x2e372, 0x2e376, 0x2e37e, 0x2e3b2, 0x2e3b4,
                         0x2e3ba, 0x2e3ea, 0x2e3f6), ""),
        0x2e3ae: "swd_curve_multiply_row(m + r0, m + r1, swd_lookup_bezier_derivative);",
        0x2e3bc: "swd_curve_transpose(m + r0, swd_lookup_bezier_basis);",
        0x2e3f0: "swd_curve_multiply_row(m + r0, m + r1, swd_lookup_bezier_basis);",
        0x2e3f8: "swd_curve_transpose(m + r0, swd_lookup_bezier_derivative);",
    },
    0x31ba8: {
        **dict.fromkeys((0x31bfa, 0x31c00, 0x31c0e, 0x31c14, 0x31c1a, 0x31c24), ""),
        0x31c26: "r4 = r4 < 64u ? swd_lookup_blend_red[r4] : 0u;",
        0x31c2a: "r2 = r12 < 64u ? swd_lookup_blend_green[r12] : 0u;",
        0x31c30: "r1 = r1 < 64u ? swd_lookup_blend_blue[r1] : 0u;",
    },
    0x32054: {
        **dict.fromkeys((0x3246e, 0x32484, 0x32486, 0x3248c, 0x32494, 0x32496, 0x3249c, 0x324a4, 0x324a6,
                         0x324ca, 0x324ce, 0x324d2, 0x324ee, 0x324f2, 0x32502, 0x32506, 0x32508, 0x3250c,
                         0x3250e), ""),
        0x32488: "memset(swd_lookup_pixel_red, (int)r1, r2);",
        0x32498: "memset(swd_lookup_pixel_green, (int)r1, r2);",
        0x324a8: "memset(swd_lookup_pixel_blue, (int)r1, r2);",
        0x324d8: "swd_lookup_pixel_red[(r3 >> 2) + 31u] = r2;",
        0x324dc: "swd_lookup_pixel_green[(r3 >> 2) + 31u] = r1;",
        0x324e2: "swd_lookup_pixel_blue[(r3 >> 2) + 31u] = r6;",
        0x32516: "swd_lookup_pixel_red[(r3 >> 2) + 63u] = r4;",
        0x3251a: "swd_lookup_pixel_green[(r3 >> 2) + 63u] = r5;",
        0x3251e: "swd_lookup_pixel_blue[(r3 >> 2) + 63u] = r6;",
    },
    0x36118: {
        **dict.fromkeys((0x36146, 0x3614a, 0x3614c, 0x3614e, 0x36154, 0x36158, 0x3615a, 0x36164, 0x36166,
                         0x3616e, 0x36170, 0x361b8, 0x361d6, 0x361d8), ""),
        0x361ce: "r3 = swd_lookup_pixel_green[r5];",
        0x361da: "r4 = swd_lookup_pixel_red[r4];",
        0x361de: "r0 = swd_lookup_pixel_blue[r0];",
    },
    0x46444: {
        **dict.fromkeys((0x46444, 0x4644a, 0x4644c), ""),
        0x4644e: "r0 = (uint32_t)swd_lookup_water_sine[r1];",
    },
    0x46458: {
        **dict.fromkeys((0x46458, 0x4645e, 0x46460), ""),
        0x46462: "r0 = (uint32_t)swd_lookup_water_cosine[r1];",
    },
    0x4eef4: {
        **dict.fromkeys((0x4ef02, 0x4ef0e, 0x4ef10), ""),
        0x4ef14: "r5 = 0;",
        0x4ef22: "SFD(7, swd_lookup_path_cost[r5++]);",
        0x4ef60: "r5 = 0;",
        0x4ef7c: "SFD(6, swd_lookup_path_cost[r5++]);",
    },
    0x6018c: {
        **dict.fromkeys((0x601ba, 0x601bc, 0x602aa, 0x602ac), ""),
        0x601c0: "r3 = (uint32_t)(int32_t)swd_lookup_screen_shake_y[r3];",
        0x60206: "r2 = (uint32_t)(int32_t)swd_lookup_screen_shake_y[r3];",
        0x6022e: "r3 = (uint32_t)(int32_t)swd_lookup_screen_shake_y[r3];",
        0x602b2: "r3 = (uint32_t)(int32_t)swd_lookup_screen_shake_y[r3];",
    },
    0x6e988: {
        **dict.fromkeys((0x6e98a, 0x6e98c, 0x6e98e), ""),
        **{pc: f"r3 = swd_lookup_party_positions[{index}];"
           for index, pc in enumerate((0x6e990, 0x6e996, 0x6e99c, 0x6e9a2))},
        0x6e9ac: "r3 = swd_lookup_battle_list_bounds[0];",
        0x6e9c8: "r7 = r4 == 4u ? swd_lookup_battle_list_bounds[0] : swd_lookup_party_positions[r4];",
    },
    0x6ea4c: {
        **dict.fromkeys((0x6ea4e, 0x6ea50, 0x6ea52), ""),
        **{pc: f"r3 = swd_lookup_party_positions[{index}];"
           for index, pc in enumerate((0x6ea54, 0x6ea5a, 0x6ea60, 0x6ea66))},
        0x6ea70: "r3 = swd_lookup_battle_list_bounds[0];",
        0x6ea8e: "r7 = swd_lookup_party_positions[r4];",
    },
    **{function: {pool_load: "", address_load: "",
                  **{pc: f"{register} = swd_lookup_battle_list_bounds[{index}];"
                     for pc, (register, index) in accesses.items()}}
       for function, (pool_load, address_load, accesses) in BATTLE_LIST_BOUNDS.items()},
    0x7354c: {
        0x736b6: "",
        0x736c2: "",
        0x736cc: "r7 = swd_lookup_battle_list_bounds[3];",
        0x736d0: "r1 = swd_lookup_battle_list_bounds[0]; r2 = swd_lookup_battle_list_bounds[1]; "
                 "r3 = swd_lookup_battle_list_bounds[2];",
    },
    0x74e18: {
        0x75024: "",
        0x75034: "const uint32_t* glass_colors = swd_lookup_glass_colors + (r5 >> 2);",
        0x7503a: "r3 = glass_colors[0];",
        0x7503e: "",
        0x75044: "r5 = glass_colors[1];",
        0x7504a: "r5 = glass_colors[2];",
    },
    0x78708: {
        0x787d4: "",
        0x787e6: "const uint32_t* glass_colors = swd_lookup_glass_colors + (r10 >> 2);",
        0x787ee: "r4 = glass_colors[0];",
        0x787f2: "",
        0x787f6: "r4 = glass_colors[1];",
        0x787fc: "r4 = glass_colors[2];",
    },
    0x7a358: {
        **dict.fromkeys((0x7a402, 0x7a410, 0x7a412, 0x7a414), ""),
        0x7a418: "swd_curve_weights(m + r2, swd_lookup_spline_basis, FS(15));",
    },
    0x837e4: {
        **dict.fromkeys((0x8399e, 0x839a6, 0x839a8, 0x839aa, 0x839b2, 0x839b4), ""),
        0x839ba: "r10 = (uint32_t)(int32_t)swd_lookup_flight_y_offsets[r14];",
        0x839be: "r3 = (uint32_t)(int32_t)swd_lookup_flight_x_offsets[r14];",
    },
    0x89cbc: {
        **dict.fromkeys((0x89d9c, 0x89da6, 0x89dda, 0x89ddc, 0x89eba, 0x89ec4, 0x89eda, 0x89ee6), ""),
        **{pc: f"r3 = {index} < 10u ? (uint32_t)swd_lookup_hit_text_y_offsets[{index}] : 0u;"
           for pc, index in ((0x89dae, "r14"), (0x89dea, "r3"), (0x89ecc, "r14"), (0x89eea, "r3"))},
    },
    0x8a9ec: {
        0x8aa1e: "", 0x8aa32: "",
        **{pc: f"r3 = {index} < 10u ? (uint32_t)swd_lookup_hit_text_y_offsets[{index}] : 0u;"
           for pc, index in ((0x8aa36, "r14"), (0x8aa58, "r3"), (0x8aa92, "r3"), (0x8aacc, "r3"))},
    },
    0x8cbe4: {
        **dict.fromkeys((0x8ccd8, 0x8cce8, 0x8ccf2, 0x8ccf8, 0x8cd28, 0x8cd34, 0x8cf12, 0x8cf22,
                         0x8d0d0, 0x8d0e0, 0x8d0ea, 0x8d0ec, 0x8d11e, 0x8d14c, 0x8d156,
                         0x8d2bc, 0x8d2c8, 0x8d2d0, 0x8d2d2, 0x8d306), ""),
        0x8cd00: "r14 = r14 < 24u ? (uint32_t)(int32_t)swd_lookup_quack_up_offsets[r14] : 0u;",
        0x8cd42: "r2 = r14 < 12u ? swd_lookup_man_quack_wide_offsets[r14] : 0u;",
        0x8cf30: "r9 = r12 < 16u ? (uint32_t)(int32_t)swd_lookup_man_quack_offsets[r12] : 0u;",
        0x8d164: "r2 = r14 < 16u ? (uint32_t)(int32_t)swd_lookup_man_quack_offsets[r14] : 0u;",
        **{pc: f"{dest} = {index} < 12u ? (uint32_t)swd_lookup_quack_xy_offsets[{index}] : 0u;"
           for pc, dest, index in ((0x8d0f8, "r0", "r2"), (0x8d134, "r2", "r2"),
                                   (0x8d2dc, "r9", "r14"), (0x8d316, "r0", "r1"))},
    },
    0x91b98: {
        0x921f4: "",
        0x92222: "",
        0x9222a: "r6 = r0 < 15u ? (uint32_t)swd_lookup_hinv[r0] : 0u;",
    },
    0xa67c0: {
        **dict.fromkeys((0xa67d6, 0xa67dc, 0xa67de), ""),
        0xa67e8: "r3 = swd_lookup_equipment_types[r8];",
    },
    0xa8870: {
        **dict.fromkeys((0xa89b0, 0xa89b8), ""),
        0xa89ba: "r3 = swd_lookup_equipment_types[r1];",
    },
    0xb7258: {
        **dict.fromkeys((0xb7334, 0xb733a), ""),
        0xb7342: "r3 = swd_lookup_equipment_types[r5 >> 2];",
    },
    0xb7c60: {
        **dict.fromkeys((0xb7e18, 0xb7e1e), ""),
        **{pc: f"r0 = swd_lookup_equipment_types[{index}];" for index, pc in enumerate(
            (0xb7e20, 0xb7e32, 0xb7e44, 0xb7e56, 0xb7e68, 0xb7e7a, 0xb7e8c, 0xb7e9e, 0xb7eb0, 0xb7ec2))},
        0xb7ec4: "r1 = swd_lookup_equipment_types[10];",
    },
    0xcf1bc: {
        0xcf226: "const int16_t* sine = swd_lookup_angle_sine + r5;",
        **dict.fromkeys((0xcf22a, 0xcf22e, 0xcf230, 0xcf236), ""),
        0xcf23a: "r5 = (uint32_t)(int32_t)sine[(int32_t)r2];",
    },
}


def port_lookup_tables(source, address, resumes):
    if address == 0x2c568:
        return source[:source.index("{\n") + 2] + """\
  s->r[0] = (uint32_t)crc32((uLong)s->r[0], swd_game_pointer(s->memory, s->r[1]), s->r[2]);
  rc_return(s);
}

"""
    resumes.update(LOOKUP_RESUMES.get(address, ()))
    if changes := LOOKUP_CHANGES.get(address):
        return replace_instructions(source, changes)
    return source
