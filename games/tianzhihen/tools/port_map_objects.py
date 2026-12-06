"""Replace map-object address tables with native map directory fields."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


MAP_OBJECT_BINDINGS = {
    0xdf514: ("regObjPhyEnt", "swd_map_objects.object_count", 4,
              (0x30ef4, 0xbb3a4)),
    0xdf518: ("regObjPlnTbl", "swd_map_objects.object_sizes", 0xc00,
              (0x30ef8, 0xbb3a0)),
    0xdf51c: ("regObjPhyTbl", "swd_map_objects.object_offsets", 0xc00,
              (0x30efc, 0xbb398)),
    0xdf520: ("baseOffset", "swd_map_objects.layer_base_offset", 4,
              (0x30f00, 0x31014, 0xbb3bc, 0xbbb98)),
    0xdf524: ("regPhy_UnlzoSz", "swd_map_objects.physics[].unpacked_size", 0xc00,
              (0x3100c, 0xbbbb0)),
    0xdf528: ("regPhy_LzoSz", "swd_map_objects.physics[].compressed_size", 0xc00,
              (0x31010, 0xbbbac)),
    0xdf52c: ("regPhy_Offset", "swd_map_objects.physics[].file_offset", 0xc00,
              (0x31018, 0xbbba8)),
    0xe0a68: ("regPhy_Misc", "swd_map_objects.physics[].flags", 0xc00,
              (0xbbbb4,)),
}

MAP_PROPERTY_BINDINGS = {
    0xe0a60: ("regObjInstEnt", "swd_map_objects.instance_count", 4, (0xbb3c8,)),
    0xe0a64: ("gShadowCode", "swd_map_objects.shadow_code", 4,
              (0xbbba0, 0xc6a24, 0xc7e10, 0xc8694, 0xcead0)),
}

MAP_TRIGGER_BINDINGS = {
    0xe0a28: ("gTriggerHead", "swd_map_objects.triggers", 0x34, (0xb946c, 0xbb394, 0xbbb80)),
}

MAP_PALETTE_BINDINGS = {
    0xe0a1c: ("MapPalette", "swd_map_objects.palette", 4, (0xb945c, 0xc98f4, 0xcea74)),
}

MAP_PATH_BINDINGS = {
    0xe032c: ("gPathOrg", "swd_map_objects.path_data", 4, (0x97eec, 0xb944c, 0xcbd6c, 0xcd494)),
}

MAP_VIEW_BINDINGS = {
    0xe0c40: ("gPView", "swd_map_objects.view_bounds", 16, (0xcea9c,)),
}

TRANSFER_LOCATION_BINDINGS = {
    0xe0660: ("TransferLocTable", "swd_map_objects.transfer_locations", 4,
              (0xad154, 0xadce4, 0xaddec, 0xaff18, 0xb088c, 0xb1528)),
}

COMPANY_BINDINGS = {
    0xe033c: ("TotalCompany", "swd_map_objects.company_count", 4,
              (0x98bd4, 0xc2e2c, 0xca0c8, 0xcdf84, 0xcea64, 0xcee6c)),
    0xe0340: ("CompanyIDBuffer", "swd_map_objects.company_ids", 0x20,
              (0x98bd8, 0xcdf88, 0xcea60, 0xcee54)),
}

ACTOR_HISTORY_BINDINGS = {
    0xe0348: ("mActorLastY", "swd_map_objects.actor_history[].y", 0x80,
              (0x98be4, 0xbe1e4, 0xc2e24, 0xca118, 0xca2f4, 0xceaac)),
    0xe034c: ("mActorLastX", "swd_map_objects.actor_history[].x", 0x80,
              (0x98be8, 0xbe1e0, 0xc2e20, 0xca114, 0xceab0)),
}

OBJECT_READS = {
    **dict.fromkeys((0x30e16, 0x30e1a, 0x30e22, 0x30e32, 0x30e44, 0x30e4a,
                     0x30e5a, 0x30e5c, 0x30e60, 0x30e62,
                     0x30f0e, 0x30f12, 0x30f16, 0x30f18, 0x30f1e, 0x30f2c,
                     0x30f5a, 0x30f5c, 0x30f64, 0x30f66,
                     0x30f6c, 0x30f78, 0x30f8a, 0x30f8e, 0x30f90), ""),
    0x30e34: "r3 = swd_map_objects.object_count;\n"
             "if (r8 >= SWD_MAP_OBJECT_CAPACITY) { r0 = 0; goto L_30e3e; }",
    0x30e4c: "r0 = swd_map_objects.object_sizes[r8];",
    0x30e66: "r1 = swd_map_objects.object_offsets[r8];",
    0x30e6a: "r3 = swd_map_objects.layer_base_offset;",
    0x30f22: "if (r5 >= SWD_MAP_OBJECT_CAPACITY) {\n"
             "  r0 = 0;\n"
             "  goto map_object3_return;\n"
             "}\n"
             "r3 = swd_map_objects.physics[r5].unpacked_size;",
    0x30f2e: "r2 = swd_map_objects.physics[r5].compressed_size;",
    0x30f4e: "r2 = swd_map_objects.physics[r5].unpacked_size;",
    0x30f68: "r2 = swd_map_objects.physics[r5].compressed_size;",
    0x30f7a: "r1 = swd_map_objects.physics[r5].file_offset;",
    0x30f82: "r3 = swd_map_objects.layer_base_offset;",
    0x30f92: "{\n"
             "  uint32_t* size = &swd_map_objects.physics[r5].compressed_size;\n"
             "  SDL_RWops* stream = swd_load_stream(swd_lmf_file->stream);\n"
             "  uint8_t* destination = swd_game_pointer(m, r6);\n"
             "  r14 = B + 0x30f97u;\n"
             "  if (stream && destination && *size) {\n"
             "    SwdFileTransfer transfer = swd_read_file(stream, destination, *size);\n"
             "    *size = transfer.succeeded ? (uint32_t)transfer.count : 0;\n"
             "  }\n"
             "}",
    0x30f96: "r1 = swd_map_objects.physics[r5].compressed_size;",
    0x30fea: "map_object3_return: sp = sp + 0x18u;",
}

MAP_LOADS = {
    **dict.fromkeys((0xbaa9a, 0xbaaa8, 0xbaaaa, 0xbaad8, 0xbaade, 0xbaae0,
                     0xbaae6, 0xbaaea, 0xbaaee, 0xbaaf2, 0xbaaf4, 0xbaaf6,
                     0xbaafc, 0xbab04, 0xbab06, 0xbac0c, 0xbac14, 0xbac8a, 0xbac8e,
                     0xbaf0e, 0xbaf10, 0xbaf22, 0xbaf24, 0xbaf40, 0xbafb8, 0xbb06a,
                     0xbb552, 0xbb55c, 0xbb55e, 0xbb572, 0xbb614, 0xbb63e, 0xbb694,
                     0xbb6d0, 0xbb76a, 0xbb79c, 0xbb7a4, 0xbb7aa, 0xbb7ae,
                     0xbb7b2, 0xbb7b6, 0xbb7ba, 0xbb7bc, 0xbb7c4, 0xbb7c8,
                     0xbb7cc, 0xbb7d0, 0xbb7d4, 0xbb7d8, 0xbb7dc, 0xbb7e0,
                     0xbb7e4, 0xbb7e8, 0xbb7f2, 0xbb7fe, 0xbb8ca, 0xbb8d4, 0xbb8d6,
                     0xbb958, 0xbb95a, 0xbb964, 0xbb966, 0xbb9a6, 0xbb9f6, 0xbba4c, 0xbba84), ""),
    0xbaae2: "memset(swd_map_objects.object_offsets, 0, sizeof(swd_map_objects.object_offsets));",
    0xbaaf8: "memset(swd_map_objects.object_sizes, 0, sizeof(swd_map_objects.object_sizes));",
    0xbab08: "swd_map_objects.object_count = 0;",
    0xbac18: "swd_map_objects.layer_base_offset = r3;",
    0xbaf14: "if (r4 > SWD_MAP_OBJECT_CAPACITY) goto L_bab54;\n"
             "swd_map_objects.object_count = r4;",
    0xbaf16: "swd_memory_move(swd_map_objects.object_offsets, swd_game_pointer(m, r1), r2);",
    0xbaf26: "r4 = LD32((sp + 0x8u));",
    0xbaf2a: "r2 = swd_map_objects.object_offsets[r3];",
    0xbaf44: "r14 = B + 0xbaf49u;\n"
             "r0 = (uint32_t)swd_read_file(swd_load_stream(swd_lmf_file->stream),\n"
             "                            &swd_map_objects.object_sizes[r1], sizeof(uint32_t)).succeeded;",
    0xbaf4a: "r2 = swd_map_objects.object_count;",
    0xbb560: "swd_map_objects.layer_base_offset = r2;",
    0xbb7c0: "{\n"
             "  uint32_t index = LD16((r3 + 0xcu));\n"
             "  if (index < SWD_MAP_OBJECT_CAPACITY) {\n"
             "    swd_map_objects.physics[index] = (SwdMapPhysicsEntry){\n"
             "      LD32((r3 + 0x0u)), LD32((r3 + 0x4u)), LD32((r3 + 0x8u)), LD16((r3 + 0xeu))\n"
             "    };\n"
             "  }\n"
             "}",
    0xbb8dc: "if (r0 >= SWD_MAP_OBJECT_CAPACITY) goto L_bb912;\n"
             "r2 = swd_map_objects.physics[r0].flags;",
    0xbb968: "r1 = swd_map_objects.physics[r14].file_offset;",
    **{pc: "r1 = swd_map_objects.layer_base_offset;" for pc in
       (0xbac26, 0xbaccc, 0xbad7a, 0xbaf5c, 0xbb074, 0xbb29a, 0xbb574, 0xbb61a, 0xbb640, 0xbb9a8)},
    **{pc: "r3 = swd_map_objects.layer_base_offset;" for pc in
       (0xbad94, 0xbaf30, 0xbb174, 0xbb1d4, 0xbb698, 0xbb6d6, 0xbb770, 0xbb804, 0xbb9fa, 0xbba50, 0xbbaaa)},
    0xbb96c: "r2 = swd_map_objects.layer_base_offset;",
}


def port_map_objects(lifted, module, got):
    return port_map_fields(
        lifted, module, got, MAP_OBJECT_BINDINGS,
        {"swd_funcs_001.c": OBJECT_READS, "swd_funcs_026.c": MAP_LOADS},
        define=True,
    ) | {(0x30ef0, 4), (0x31008, 4)}


MAP_PROPERTIES = {
    "swd_funcs_026.c": {
        **dict.fromkeys((0xbaf80, 0xbaf8a, 0xbafbc, 0xbb5c2, 0xbb5e4), ""),
        0xbaf9a: "swd_map_objects.instance_count = r3;",
        0xbb056: "r1 = swd_map_objects.instance_count;",
        0xbb5ea: "swd_map_objects.shadow_code = r2;",
    },
    "swd_funcs_028.c": {
        **dict.fromkeys((0xc694e, 0xc696a, 0xc6974, 0xc6978, 0xc69c0), ""),
        0xc6982: "r7 = swd_map_objects.shadow_code;",
        0xc69ce: "r2 = swd_map_objects.shadow_code;",
    },
    "swd_funcs_029.c": {
        **dict.fromkeys((0xc7b62, 0xc7b9c, 0xc81a6, 0xc81aa), ""),
        0xc7b9e: "r3 = swd_map_objects.shadow_code;",
        0xc81ac: "r0 = swd_map_objects.shadow_code;",
    },
    "swd_funcs_030.c": {
        **dict.fromkeys((0xce6bc, 0xce6c8), ""),
        0xce6da: "swd_map_objects.shadow_code = r2;",
    },
}


def port_map_properties(lifted, module, got):
    return port_map_fields(lifted, module, got, MAP_PROPERTY_BINDINGS, MAP_PROPERTIES)


MAP_TRIGGERS = {
    "swd_funcs_007.c": {
        0x54824: "r0 = r6 ? ((SwdMapTrigger*)(m + r6))->blocking_flag : 0u;",
        0x549ae: "if (fz) { r3 = r6 ? (uint16_t)((SwdMapTrigger*)(m + r6))->action : 0u; }",
    },
    "swd_funcs_026.c": {
        # Both map formats build the same linked list. Only their disk records differ.
        **dict.fromkeys((0xb9396, 0xb939a, 0xb939c, 0xb939e, 0xb93a0, 0xb93a2, 0xb93a6, 0xb93a8, 0xb93aa,
                         0xbaa74, 0xbaa86, 0xbaa88, 0xbaa8a, 0xbaa8c, 0xbaa8e, 0xbaa92, 0xbaa94, 0xbaa96,
                         0xbaa98, 0xbaaa0, 0xbaaa4, 0xbaaa6, 0xbaaae, 0xbaab2, 0xbaab6, 0xbaaba,
                         0xbaabe, 0xbaac2, 0xbaac6, 0xbaaca, 0xbaace, 0xbaad2, 0xbaad6,
                         0xbaea0, 0xbaea2, 0xbaea6, 0xbaeae, 0xbaed6, 0xbaed8,
                         0xbb42a, 0xbb430, 0xbb432, 0xbb434, 0xbb436, 0xbb438, 0xbb43c, 0xbb43e, 0xbb440,
                         0xbb442, 0xbb44a, 0xbb44e, 0xbb454, 0xbb456, 0xbb45c, 0xbb460, 0xbb466, 0xbb46a,
                         0xbb46e, 0xbb472, 0xbb476, 0xbb47a, 0xbb47e, 0xbb482, 0xbb6d4, 0xbb720, 0xbb726), ""),
        0xb9398: "swd_clear_map_triggers();",
        0xbaa84: "swd_clear_map_triggers();",
        0xbae8c: "r0 = sizeof(SwdMapTrigger); NZ(r0);",
        0xbae98: "r2 = sizeof(SwdMapTrigger); NZ(r2);",
        0xbaeaa: "r3 = UINT32_MAX;",
        0xbaeb0: "((SwdMapTrigger*)(m + r11))->next = swd_map_objects.triggers;",
        0xbaeb4: "swd_map_objects.triggers = (SwdMapTrigger*)(m + r11);",
        0xbaeba: "((SwdMapTrigger*)(m + r11))->id = r2;",
        0xbaec2: "((SwdMapTrigger*)(m + r11))->action = r2;",
        0xbaeca: "((SwdMapTrigger*)(m + r11))->activation_flag = r2;",
        0xbaed2: "((SwdMapTrigger*)(m + r11))->blocking_flag = r2;",
        0xbaede: "++r3;\n"
                 "SwdMapTrigger* trigger = (SwdMapTrigger*)(m + r11);\n"
                 "if (r3 < sizeof(trigger->name) - 1u) trigger->name[r3] = (char)r2;",
        0xbb42e: "swd_clear_map_triggers();",
        0xbb70c: "r0 = sizeof(SwdMapTrigger); NZ(r0);",
        0xbb716: "r2 = sizeof(SwdMapTrigger); NZ(r2);",
        0xbb72e: "((SwdMapTrigger*)(m + r4))->next = swd_map_objects.triggers;",
        0xbb730: "swd_map_objects.triggers = (SwdMapTrigger*)(m + r4);",
        0xbb738: "((SwdMapTrigger*)(m + r4))->id = r3;",
        0xbb73e: "((SwdMapTrigger*)(m + r4))->action = r3;",
        0xbb744: "((SwdMapTrigger*)(m + r4))->activation_flag = r3;",
        0xbb74a: "((SwdMapTrigger*)(m + r4))->blocking_flag = r3;",
        0xbb74c: "r14 = B + 0xbb751u;\n"
                 "SwdMapTrigger* trigger = (SwdMapTrigger*)(m + r4);\n"
                 "swd_memory_move(trigger->name, swd_game_pointer(m, r1), sizeof(trigger->name) - 1u);",
    },
    "swd_funcs_027.c": {
        0xbc098: "r0 = r0 ? (uint16_t)((SwdMapTrigger*)(m + r0))->activation_flag : 0u;",
        0xbc0e8: "r14 = r3 ? ((SwdMapTrigger*)(m + r3))->action : 0u;",
    },
    "swd_funcs_028.c": {
        0xc67d6: "r12 = swd_game_offset(((SwdMapTrigger*)(m + r7))->name);",
        0xc6802: "r8 = (uint16_t)((SwdMapTrigger*)(m + r7))->activation_flag;",
        0xc6806: "r3 = ((SwdMapTrigger*)(m + r7))->action;",
        0xc6822: "r7 = ((SwdMapTrigger*)(m + r7))->blocking_flag;",
    },
}


def port_map_triggers(lifted, module, got):
    regions = port_map_fields(lifted, module, got, MAP_TRIGGER_BINDINGS, MAP_TRIGGERS)
    path = lifted / "swd_funcs_026.c"
    source = path.read_text(encoding="utf-8").replace("SwdMapObjects swd_map_objects;\n", """\
SwdMapObjects swd_map_objects;

static void swd_clear_map_triggers(void) {
  while (swd_map_objects.triggers) {
    SwdMapTrigger* trigger = swd_map_objects.triggers;
    swd_map_objects.triggers = trigger->next;
    swd_heap_release(trigger);
  }
}
""", 1)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("void swd_f_000cc028(rc_state *s) {")
    end = source.index("\n}\n", start) + len("\n}\n")
    source = source[:start] + """\
void swd_f_000cc028(rc_state *s) {
  RC_TICK();
  const SwdMapTrigger* trigger = swd_map_objects.triggers;
  while (trigger && trigger->id != s->r[0]) {
    trigger = trigger->next;
    RC_TICK();
  }
  s->r[0] = swd_game_offset(trigger);
  rc_return(s);
}
""" + source[end:]
    if '#include "swd_map_objects.h"' not in source:
        source = source.replace('#include "swd_decls.h"\n',
                                '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
    write_changed(path, source.encode("utf-8"))
    return regions | {(0xcc040, 4)}


def port_map_palette(lifted, module, got):
    edits = {
        "swd_funcs_026.c": {
            **dict.fromkeys((0xb9362, 0xb9364, 0xb9366), ""),
            0xb9368: "r14 = B + 0xb936du;\n"
                     "swd_heap_release(swd_map_objects.palette);\n"
                     "swd_map_objects.palette = NULL;\n"
                     "r0 = 0;",
        },
        "swd_funcs_029.c": {
            **dict.fromkeys((0xc9740, 0xc9746), ""),
            0xc974a: "r3 = swd_game_offset(swd_map_objects.palette);",
        },
        "swd_funcs_030.c": {
            **dict.fromkeys((0xce268, 0xce272, 0xce276, 0xce9c8), ""),
            0xce27a: "r14 = B + 0xce27fu; swd_heap_release(swd_map_objects.palette); r0 = 0;",
            0xce284: "swd_map_objects.palette = NULL;",
            0xce9c0: "swd_map_objects.palette = (uint16_t*)swd_game_pointer(m, r0);",
            0xce9c4: "r14 = B + 0xce9c9u;\n"
                     "swd_memory_move(swd_map_objects.palette, swd_game_pointer(m, r1), r2);",
            0xce9d0: "r14 = B + 0xce9d5u; swd_convert_pixels(swd_map_objects.palette, r1);",
        },
    }
    return port_map_fields(lifted, module, got, MAP_PALETTE_BINDINGS, edits)


def port_map_path(lifted, module, got):
    edits = {
        "swd_funcs_019.c": {
            **dict.fromkeys((0x97b1a, 0x97b20, 0x97b22, 0x97cac, 0x97cb6, 0x97cbe, 0x980e2), ""),
            0x97b28: "r5 = swd_game_offset(swd_map_objects.path_data);",
            0x97b30: "r3 = r5;",
            0x97b36: "r2 = rc_ld32(swd_map_objects.path_data + (size_t)r2 * sizeof(uint32_t));",
            0x97cc2: "r3 = swd_game_offset(swd_map_objects.path_data);",
            0x97cca: "r1 = rc_ld32(swd_map_objects.path_data + (size_t)r1 * sizeof(uint32_t));",
            0x980e8: "r2 = swd_game_offset(swd_map_objects.path_data);",
            0x980ec: "r1 = rc_ld32(swd_map_objects.path_data + (size_t)r3 * sizeof(uint32_t));",
        },
        "swd_funcs_026.c": {
            **dict.fromkeys((0xb9308, 0xb930c), ""),
            0xb9310: "r1 = swd_game_offset(swd_map_objects.path_data);",
        },
        "swd_funcs_029.c": {
            **dict.fromkeys((0xcbc90, 0xcbc96), ""),
            0xcbc9c: "r1 = swd_game_offset(swd_map_objects.path_data);",
            0xcbca2: "r3 = rc_ld32(swd_map_objects.path_data + (size_t)r3 * sizeof(uint32_t));",
        },
        "swd_funcs_030.c": {
            **dict.fromkeys((0xcd426, 0xcd42a), ""),
            0xcd42e: "swd_map_objects.path_data = swd_game_pointer(m, r0);",
        },
    }
    return port_map_fields(lifted, module, got, MAP_PATH_BINDINGS, edits) | {(0x97b50, 4)}


def port_map_view_bounds(lifted, module, got):
    edits = {
        "swd_funcs_030.c": {
            **dict.fromkeys((0xce3fe, 0xce40e, 0xce416, 0xce418, 0xce41a), ""),
            0xce414: "swd_map_objects.view_bounds = (SwdViewportBounds){r5, r5, r1, r2};",
        },
    }
    return port_map_fields(lifted, module, got, MAP_VIEW_BINDINGS, edits)


def port_transfer_locations(lifted, module, got):
    producer = {
        **dict.fromkeys((0xa0a9c, 0xa0aa2, 0xa0aa4, 0xa0aa8, 0xa0aaa, 0xa0ab0, 0xa0ab6,
                        0xa0aba, 0xa0ac0, 0xa0aca, 0xa0ad8, 0xa0b5a, 0xa0b5e, 0xa0b68,
                        0xa0b6c, 0xa0b6e, 0xa0b72, 0xa0b74, 0xa0b78, 0xa0b7a, 0xa0b7e,
                        0xa0b80, 0xa0b88, 0xa0b8c, 0xa0b90, 0xa0b92, 0xa0b96, 0xa0b9a,
                        0xa0b9e, 0xa0ba2, 0xa0ba4), ""),
        0xa0ab2: "r14 = B + 0xa0ab7u;\n"
                 "for (uint32_t index = 0; index < swd_TotalVisited; ++index) {\n"
                 "  swd_heap_release(swd_map_objects.transfer_locations[index]);\n"
                 "  swd_map_objects.transfer_locations[index] = NULL;\n"
                 "}",
        0xa0b64: "if (swd_TotalVisited == SWD_TRANSFER_LOCATION_CAPACITY) goto L_a0b54;",
        0xa0b84: "{\n"
                 "  const uint8_t* record = swd_game_pointer(m, r9 + 2u);\n"
                 "  const char* name = (const char*)swd_game_pointer(m, r6);\n"
                 "  SwdTransferLocation* location = swd_allocate_or_throw(sizeof(*location) + (size_t)r0 + 1);\n"
                 "  location->map_id = rc_ld16(record);\n"
                 "  location->x = rc_ld16(record + 2);\n"
                 "  location->y = rc_ld16(record + 4);\n"
                 "  memcpy(location->name, name, (size_t)r0 + 1);\n"
                 "  swd_map_objects.transfer_locations[swd_TotalVisited] = location;\n"
                 "  r9 += 2u;\n"
                 "  r14 = B + 0xa0ba9u;\n"
                 "}",
    }
    menus = dict.fromkeys((0xacea4, 0xaceb2, 0xacee4, 0xacefc, 0xada1e, 0xada32, 0xada38,
                          0xada40, 0xada42, 0xada44, 0xada58, 0xada5a, 0xada6e, 0xada72,
                          0xada76, 0xadd8e, 0xadd90, 0xadd92, 0xadd94, 0xadda8, 0xaddaa,
                          0xaddb2, 0xaddc6, 0xaddc8, 0xafbcc, 0xafbd8, 0xafbe6, 0xafbf4,
                          0xb081c, 0xb0820, 0xb0822, 0xb0824, 0xb083c, 0xb083e, 0xb0846,
                          0xb0862, 0xb0864, 0xb1128, 0xb112c, 0xb112e, 0xb1134, 0xb1136,
                          0xb1138, 0xb114a, 0xb114c, 0xb1164, 0xb1168, 0xb116c), "")
    for pc, register, resume in ((0xacef2, "r14", "acf0a"), (0xafbec, "r3", "afc04")):
        menus[pc] = (
            "if (r12 >= swd_TotalVisited) goto L_" + resume + ";\n"
            f"{register} = swd_game_offset(swd_map_objects.transfer_locations[r12]->name);"
        )
    for pc, index, resume in ((0xada3c, "r1", "ada4a"), (0xb1130, "r8", "b113e")):
        menus[pc] = (
            "{\n"
            f"  if ({index} >= swd_TotalVisited) goto L_{resume};\n"
            f"  const SwdTransferLocation* location = swd_map_objects.transfer_locations[{index}];\n"
            "  r0 = location->map_id;\n"
            "  r1 = location->x;\n"
            "  r2 = location->y;\n"
            "}"
        )
    for pc, offset in ((0xada5e, 0xada63), (0xadd98, 0xadd9d), (0xb0828, 0xb082d), (0xb1150, 0xb1155)):
        menus[pc] = (f"r14 = B + {offset:#x}u;\n"
                     "swd_heap_release(swd_map_objects.transfer_locations[r3]);\n"
                     "swd_map_objects.transfer_locations[r3] = NULL;\n"
                     "r0 = 0;")
    return port_map_fields(
        lifted, module, got, TRANSFER_LOCATION_BINDINGS,
        {"swd_funcs_021.c": producer, "swd_funcs_024.c": menus},
    ) | {(0xa0bb0, 4), (0xa0bb4, 4)}


def port_company_members(lifted, module, got):
    regions = port_map_fields(lifted, module, got, COMPANY_BINDINGS, {
        "swd_funcs_020.c": {},
        "swd_funcs_027.c": {
            0xc2512: "",
            0xc2518: "",
            0xc251c: "r3 = swd_map_objects.company_count;",
        },
        "swd_funcs_029.c": {
            0xc9b78: "",
            0xc9b7c: "",
            0xc9b80: "r2 = swd_map_objects.company_count;",
            0xc9bae: "",
            0xc9c00: "r2 = swd_map_objects.company_count;",
            0xc9d92: "r2 = swd_map_objects.company_count;",
        },
        "swd_funcs_030.c": {
            **dict.fromkeys((0xcdf34, 0xcdf3a, 0xcdf3e, 0xcdf40, 0xce1fe, 0xce206, 0xce208,
                             0xce20a, 0xce210, 0xce21a, 0xce21c, 0xce430, 0xce506, 0xcec14,
                             0xcec18, 0xcedec, 0xcedf2, 0xcee0e, 0xcee10), ""),
            0xcde50: "if (swd_map_objects.company_count >= SWD_COMPANY_CAPACITY) goto L_cdf68;\nr4 = r0;",
            0xcdf42: "r3 = swd_map_objects.company_count;",
            0xcdf44: "swd_map_objects.company_ids[r3] = r4;",
            0xcdf54: "r3 = swd_map_objects.company_count;",
            0xcdf64: "swd_map_objects.company_count = r3;",
            0xcdf68: "L_cdf68: sp = sp + 0x20u;",
            0xce20c: "r14 = B + 0xce211u;\n"
                     "memset(swd_map_objects.company_ids, 0xff, sizeof(swd_map_objects.company_ids));",
            0xce21e: "swd_map_objects.company_count = r2;",
            0xce436: "swd_map_objects.company_count = r3;",
            0xce508: "swd_map_objects.company_ids[0] = r0;",
            **{pc: f"r2 = swd_map_objects.company_ids[{index}];" for index, pc in enumerate(
                (0xcec1a, 0xcec22, 0xcec2a, 0xcec32, 0xcec3a, 0xcec42, 0xcec4a, 0xcec50))},
            0xcedf6: "r14 = B + 0xcedfbu;\n"
                     "memmove(swd_map_objects.company_ids + r9, swd_map_objects.company_ids + r10, r2);\n"
                     "swd_map_objects.company_ids[SWD_COMPANY_CAPACITY - 1] = UINT32_MAX;",
            0xcee12: "r2 = swd_map_objects.company_count;",
            0xcee16: "swd_map_objects.company_count = r2;",
        },
    })
    path = lifted / "swd_funcs_020.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("  /*98858*/ ")
    end = source.index("L_9893a: RC_BLOCK(", start)
    source = source[:start] + """\
  /*98858*/ for (r8 = 1; r8 < swd_map_objects.company_count; ++r8) {
    if (swd_map_objects.company_ids[r8] == r0) break;
    RC_TICK();
  }
  if (r8 >= SWD_COMPANY_CAPACITY) goto L_989dc;
""" + source[end:]
    write_changed(path, source.encode("utf-8"))
    return regions


def port_actor_history(lifted, module, got):
    return port_map_fields(lifted, module, got, ACTOR_HISTORY_BINDINGS, {
        "swd_funcs_020.c": {
            **dict.fromkeys((0x989f2, 0x989f4, 0x989fc, 0x989fe), ""),
            0x98a00: "r2 = swd_map_objects.actor_history[r3].y;",
            0x98a04: "r9 = swd_map_objects.actor_history[r3].x;",
        },
        "swd_funcs_027.c": {
            **dict.fromkeys((0xbd710, 0xbd718, 0xbd724, 0xbd728, 0xbd730,
                             0xc248c, 0xc2490, 0xc2494, 0xc2498, 0xc249e), ""),
            **{pc: "swd_map_objects.actor_history[r1 >> 2] = (SwdActorPosition){r0, r4};"
               for pc in (0xbd72e, 0xc249c)},
        },
        "swd_funcs_029.c": {
            **dict.fromkeys((0xc9ffc, 0xca00e, 0xca01e, 0xca022, 0xca026, 0xca028, 0xca02a,
                             0xca030, 0xca032, 0xca034, 0xca036, 0xca04a, 0xca296, 0xca29a), ""),
            0xca016: "r3 = swd_map_objects.actor_history[0].x;",
            0xca02c: "r14 = B + 0xca031u;\n"
                     "memmove(swd_map_objects.actor_history + 1, swd_map_objects.actor_history,\n"
                     "        (SWD_ACTOR_HISTORY_CAPACITY - 1) * sizeof(SwdActorPosition));",
            0xca04e: "swd_map_objects.actor_history[0] = (SwdActorPosition){r8, r7};",
            0xca29e: "r3 = swd_map_objects.actor_history[0].y;",
        },
        "swd_funcs_030.c": {
            **dict.fromkeys((0xce4e4, 0xce4f8, 0xce50a, 0xce50e, 0xce514), ""),
            0xce512: "swd_map_objects.actor_history[r3 >> 2] = (SwdActorPosition){r7, r5};",
        },
    })


def port_map_fields(lifted, module, got, bindings, edits_by_file, define=False):
    regions = set()
    for slot, (symbol, _, size, pools) in bindings.items():
        record = got[slot]
        if (record.symbol != symbol or record.size != size
                or read_word(module.initial, record.target, size)):
            raise ValueError(f"Unexpected map object storage for {symbol}")
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Unexpected map object displacement for {symbol} at {pool:#x}")
        regions.update(((slot, 4), (record.target, size), *((pool, 4) for pool in pools)))

    for name, edits in edits_by_file.items():
        path = lifted / name
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_map_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n',
                                    '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
        if define and name == "swd_funcs_026.c":
            source = source.replace("/* _Z13StoreDestructv */",
                                    "SwdMapObjects swd_map_objects;\n\n/* _Z13StoreDestructv */", 1)
        write_changed(path, source.encode("utf-8"))
    return regions
