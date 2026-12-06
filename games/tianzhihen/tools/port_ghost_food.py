"""Restore native ghost food records and their menu selection."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


GHOST_FOOD_BINDINGS = {
    0xe07f4: ("LiveList", "swd_ghost_food_list", 4,
              ((0xaa390, 0xaa366), (0xaa400, 0xaa3b6), (0xab288, 0xab252),
               *((pc, SWD_GOT_BASE) for pc in (0xa9544, 0xaa138, 0xaa2c0, 0xab22c, 0xab364, 0xab404,
                                               0xab4c8, 0xab55c, 0xab640, 0xab72c, 0xabcc4, 0xac020)))),
}

FOOD_SELECTION_SLOT = 0xe07f8

BUILDER_RESUMES = {0xaa8ea, 0xaacb6, 0xaad16, 0xaad38}
FEEDING_RESUMES = {0xaba30, 0xaba4c, 0xaba5e}


def replace_routine(source, entry, body):
    signature = f"void swd_f_{entry:08x}(rc_state *s) {{"
    start = source.index(signature)
    stop = source.index("\n}\n", start) + len("\n}")
    return source[:start] + signature + "\n" + body + "}" + source[stop:]


def port_food_builder(source):
    return replace_routine(source, 0xaa8bc, """  static const uint8_t spell_fields[] = {0x78, 0x7c, 0x80, 0x8c, 0x90};
  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  RC_TICK();
  if (rc_entry_offset(s, B) != 0xaa8bcu) switch (rc_entry_offset(s, B)) {
    case 0xaa8eau: goto L_aa8ea;
    case 0xaacb6u: goto L_aacb6;
    case 0xaad16u: goto L_aad16;
    case 0xaad38u: goto L_aad38;
    default: rc_bad_entry(s); return;
  }
L_aa8bc: RC_BLOCK(0xaa8bcu);
  /*aa8bc*/ { uint8_t *a_ = sp - 36u; ST32(a_, r4); ST32(a_ + 4u, r5); ST32(a_ + 8u, r6); ST32(a_ + 12u, r7); ST32(a_ + 16u, r8); ST32(a_ + 20u, r9); ST32(a_ + 24u, r10); ST32(a_ + 28u, r11); ST32(a_ + 32u, r14); sp = a_; }
  /*aa8c8*/ swd_clear_ghost_food_list();
  /*aa8e6*/ r14 = B + 0xaa8ebu; CALL(swd_f_000aa7a4, B + 0xaa7a5u, B + 0xaa8ebu);
L_aa8ea: RC_BLOCK(0xaa8eau);
  /*aa8f4*/ swd_begin_ghost_food_list();
  /*aa90c*/ r3 = (B + 0x129cc4u) /* PropHead */;
  /*aa90e*/ r5 = LD32((r3 + 0x0u));
  /*aa910*/ r8 = swd_game_offset(swd_allocate_zeroed_buffer(0xb4));
  /*aa918*/ r6 = swd_game_offset(swd_allocate_zeroed_buffer(0x2c));
L_aa950: RC_BLOCK(0xaa950u);
  /*aa950*/ if (!r5 || swd_ghTotal >= SWD_GHOST_FOOD_CAPACITY) goto L_aa966;
  /*aa954*/ r3 = LD16(r5 + 0x62u);
  /*aa956*/ if (r3 > 8u && r3 != 10u && r3 != 18u) goto L_aa960;
  /*aaa24*/ {
    SwdGhostFood* food = &swd_ghost_food_list[swd_ghTotal];
    food->item_id = LD16(r5 + 4u);
    food->race = r3;
    food->subtype = LD16(r5 + 0x64u);
    food->quantity = (int32_t)LDS16(r5 + 8u) + (int32_t)LDS16(r5 + 0xau);
    food->label = swd_copy_ghost_food_text((const char*)swd_game_pointer(m, r5 + 0xcu));
    food->description = swd_copy_ghost_food_text(swd_text_buffers->menu_help);
    food->detailed_description = swd_copy_ghost_food_text((const char*)swd_game_pointer(m, LD32(r5 + 0xb0u)));
    for (size_t index = 0; index < SWD_GHOST_FOOD_SPELL_COUNT; ++index) food->spells[index].icon = UINT32_MAX;
  }
  /*aaaec*/ r7 = 0; r10 = 0;
L_aab1e: RC_BLOCK(0xaab1eu);
  /*aab1e*/ if (r7 == SWD_GHOST_FOOD_SPELL_COUNT) goto L_aac2e;
  /*aab24*/ r11 = LD16(r5 + spell_fields[r7]);
  /*aab2a*/ if (!r11 || (r7 <= 2u && r7 != 0 && r11 == LD16(r5 + 0x78u)) ||
      (r7 == 2u && r11 == LD16(r5 + 0x7cu)) || (r7 == 4u && r11 == LD16(r5 + 0x8cu))) goto L_aac28;
  /*aab36*/ memset(swd_game_pointer(m, r8), 0, 0xb4);
  /*aab40*/ memset(swd_game_pointer(m, r6), 0, 0x2c);
  /*aab4c*/ ST16(r8 + 4u, r11);
  /*aaca8*/ r0 = r8 + 0xcu; r1 = r11;
  /*aacb2*/ r14 = B + 0xaacb7u; CALL(swd_f_000883c8, B + 0x883c9u, B + 0xaacb7u);
L_aacb6: RC_BLOCK(0xaacb6u);
  /*aacb6*/ swd_ghost_food_list[swd_ghTotal].spells[r10].id = r11;
  /*aacb8*/ if (!r0) goto L_aac24;
  /*aad08*/ swd_ghost_food_list[swd_ghTotal].spells[r10].label = swd_copy_ghost_food_text((const char*)swd_game_pointer(m, r8 + 0xcu));
  /*aad10*/ r0 = r6; r1 = LD16(r8 + 0x4au);
  /*aad12*/ r14 = B + 0xaad17u; CALL(swd_f_000880f4, B + 0x880f5u, B + 0xaad17u);
L_aad16: RC_BLOCK(0xaad16u);
  /*aad32*/ swd_ghost_food_list[swd_ghTotal].spells[r10].icon = LD32(B + 0xdcc6cu + (LD16(r6 + 0x10u) << 2));
  /*aad34*/ r0 = r8; r14 = B + 0xaad39u; CALL(swd_f_000a0410, B + 0xa0411u, B + 0xaad39u);
L_aad38: RC_BLOCK(0xaad38u);
  /*aad50*/ swd_ghost_food_list[swd_ghTotal].spells[r10].description = swd_copy_ghost_food_text(swd_text_buffers->menu_help);
  /*aad78*/ { char* detail = (char*)swd_game_pointer(m, LD32(r8 + 0xb0u));
    swd_ghost_food_list[swd_ghTotal].spells[r10].detailed_description = swd_copy_ghost_food_text(detail);
    swd_heap_release(detail); }
L_aac24: RC_BLOCK(0xaac24u);
  /*aac24*/ ++r10;
L_aac28: RC_BLOCK(0xaac28u);
  /*aac28*/ ++r7;
  /*aac2a*/ { RC_TICK(); goto L_aab1e; }
L_aac2e: RC_BLOCK(0xaac2eu);
  /*aac3e*/ if (r10 < SWD_GHOST_FOOD_SPELL_COUNT) swd_ghost_food_list[swd_ghTotal].spells[r10].id = UINT32_MAX;
  /*aac36*/ ++swd_ghTotal;
L_aa960: RC_BLOCK(0xaa960u);
  /*aa960*/ r5 = LD32(r5);
  /*aa964*/ { RC_TICK(); goto L_aa950; }
L_aa966: RC_BLOCK(0xaa966u);
  /*aa968*/ swd_heap_release(swd_game_pointer(m, r6));
  /*aa96e*/ swd_heap_release(swd_game_pointer(m, r8));
  /*aa972*/ swd_sort_ghost_food_list();
  /*aacd6*/ ST32(B + 0x193734u, swd_ghTotal > 8u ? 7u : swd_ghTotal - 1u);
  /*aacdc*/ { uint8_t *a_ = sp; uint32_t v4_ = LD32(a_); uint32_t v5_ = LD32(a_ + 4u); uint32_t v6_ = LD32(a_ + 8u); uint32_t v7_ = LD32(a_ + 12u); uint32_t v8_ = LD32(a_ + 16u); uint32_t v9_ = LD32(a_ + 20u); uint32_t v10_ = LD32(a_ + 24u); uint32_t v11_ = LD32(a_ + 28u); uint32_t v14_ = LD32(a_ + 32u); sp += 36u; r4 = v4_; r5 = v5_; r6 = v6_; r7 = v7_; r8 = v8_; r9 = v9_; r10 = v10_; r11 = v11_; r14 = v14_; }
  /*aace0*/ EXIT((B + 0xaa1b5u));
L_exit:
  RC_SYNC_OUT();
  rc_set_pc(s, npc);
""")


def port_food_feeding(source):
    return replace_routine(source, 0xaba08, """  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  RC_TICK();
  if (rc_entry_offset(s, B) != 0xaba08u) switch (rc_entry_offset(s, B)) {
    case 0xaba30u: goto L_aba30;
    case 0xaba4cu: goto L_aba4c;
    case 0xaba5eu: goto L_aba5e;
    default: rc_bad_entry(s); return;
  }
L_aba08: RC_BLOCK(0xaba08u);
  /*aba08*/ { uint8_t *a_ = sp - 32u; ST32(a_, r4); ST32(a_ + 4u, r5); ST32(a_ + 8u, r6); ST32(a_ + 12u, r7); ST32(a_ + 16u, r8); ST32(a_ + 20u, r9); ST32(a_ + 24u, r10); ST32(a_ + 28u, r14); sp = a_; }
  /*aba0c*/ r5 = r1;
  /*aba0e*/ r6 = r2;
  /*aba10*/ {
    const SwdGhostFood* food = swd_find_ghost_food(r5);
    if (!food) { r0 = 0; goto L_aba66; }
    r0 = food->subtype;
    r1 = food->race;
  }
  /*aba2c*/ r14 = B + 0xaba31u; CALL(swd_f_000ab7a8, B + 0xab7a9u, B + 0xaba31u);
L_aba30: RC_BLOCK(0xaba30u);
  /*aba32*/ if (!r0) { r0 = UINT32_MAX; goto L_aba66; }
  /*aba36*/ if ((int32_t)r6 <= 0) goto L_aba4c;
  /*aba44*/ r0 = swd_game_offset(swd_current_ghost);
  /*aba46*/ r1 = swd_ghlv3_Sel; r2 = r6;
  /*aba48*/ r14 = B + 0xaba4du; CALL(swd_f_0009df48, B + 0x9df49u, B + 0xaba4du);
L_aba4c: RC_BLOCK(0xaba4cu);
  /*aba4e*/ r1 = (uint16_t)r5; r2 = UINT32_MAX; r3 = 0;
  /*aba58*/ r0 = (B + 0x129cc4u) /* PropHead */;
  /*aba5a*/ r14 = B + 0xaba5fu; CALL(swd_f_000b6470, B + 0xb6471u, B + 0xaba5fu);
L_aba5e: RC_BLOCK(0xaba5eu);
  /*aba5e*/ if (!r0) swd_remove_ghost_food(r5);
  /*aba60*/ r0 = 1;
L_aba66: RC_BLOCK(0xaba66u);
  /*aba68*/ { uint8_t *a_ = sp; uint32_t v4_ = LD32(a_); uint32_t v5_ = LD32(a_ + 4u); uint32_t v6_ = LD32(a_ + 8u); uint32_t v7_ = LD32(a_ + 12u); uint32_t v8_ = LD32(a_ + 16u); uint32_t v9_ = LD32(a_ + 20u); uint32_t v10_ = LD32(a_ + 24u); uint32_t v15_ = LD32(a_ + 28u); sp += 32u; r4 = v4_; r5 = v5_; r6 = v6_; r7 = v7_; r8 = v8_; r9 = v9_; r10 = v10_; EXIT(v15_); }
L_exit:
  RC_SYNC_OUT();
  rc_set_pc(s, npc);
""")


def port_food_menu(source):
    source = replace_routine(source, 0xaa1b4, """  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  RC_TICK();
  /*aa1b4*/ r0 = UINT32_MAX;
  /*aa1c8*/ if (swd_ghost_food_list) {
    swd_ghlv2_Sel = UINT32_MAX;
    r0 = LD32(B + 0x193730u);
  }
  EXIT(r14);
L_exit:
  RC_SYNC_OUT();
  rc_set_pc(s, npc);
""")

    # These addresses are the fully resolved uses of the candidate array and
    # the selected row. Remove the folded GOT loads and their register spills.
    edits = {
        **dict.fromkeys((0xa9396, 0xa9398, 0xa939c, 0xa93b2, 0xa93c0, 0xa93c8, 0xa93ca,
                         0xa941c, 0xa9426, 0xa945a, 0xa95e6, 0xa95ee, 0xa9602, 0xa9624, 0xa963a, 0xa967c, 0xa9680,
                         0xaa014, 0xaa016, 0xaa21e, 0xaa222, 0xaa228, 0xaa22a, 0xaa22c,
                         0xaa270, 0xaa276, 0xaa278, 0xaa290, 0xaa2a8, 0xaa2aa,
                         0xaa358, 0xaa362, 0xaa364, 0xaa368, 0xaa36e, 0xaa370, 0xaa378,
                         0xaa3ac, 0xaa3b2, 0xaa3b4, 0xaa3ba, 0xaa714, 0xaa7b8,
                         0xab1c4, 0xab1c8, 0xab1ca, 0xab1d0, 0xab1e4,
                         0xab24a, 0xab24e, 0xab250, 0xab252, 0xab264, 0xab276,
                         0xab2b8, 0xab2ba, 0xab2c0, 0xab2d6, 0xab2ee, 0xab31a, 0xab31c,
                         0xab39a, 0xab39c, 0xab3a2, 0xab3c0, 0xab3d6,
                         0xab43a, 0xab43c, 0xab442, 0xab44e, 0xab486,
                         0xab500, 0xab502, 0xab508, 0xab51c, 0xab530,
                         0xab58a, 0xab58c, 0xab58e, 0xab5a8, 0xab5c6, 0xab5c8, 0xab5ca, 0xab5d0,
                         0xab5e2, 0xab5f2, 0xab606, 0xab616, 0xab61c, 0xab61e, 0xab62a, 0xab630,
                         0xab672, 0xab674, 0xab676, 0xab690, 0xab6b0, 0xab6b2, 0xab6b4, 0xab6ba,
                         0xab6cc, 0xab6dc, 0xab6f0, 0xab700, 0xab706, 0xab708, 0xab714, 0xab71a,
                         0xabb62, 0xabb64, 0xabb66, 0xabb7e, 0xabb84, 0xabb86, 0xabb8a, 0xabb90,
                         0xabba0, 0xabbb4, 0xabbde, 0xabbf0, 0xabbfc,
                         0xabc20, 0xabc22, 0xabc24, 0xabc2e, 0xabc46, 0xabc48, 0xabc6c,
                         0xabc72, 0xabc74, 0xabc82, 0xabc92, 0xabc9e, 0xabd58,
                         0xabe2c, 0xabe36, 0xabe38, 0xabe3a, 0xabef2, 0xabf44, 0xabf48, 0xabf4a,
                         0xabf70, 0xabf72, 0xabf74), ""),
        0xa93a0: "r4 = swd_ghost_food_list ? swd_ghost_food_list[0].item_id : 0;",
        0xa93cc: "r3 = r4 < SWD_GHOST_FOOD_CAPACITY ? swd_ghost_food_list[r4].item_id : 0;",
        0xa93f2: "r1 = swd_game_offset(swd_ghost_food_list[r4].label);",
        0xa942c: "r2 = (uint32_t)swd_ghost_food_list[r4].quantity;",
        0xa957c: "r3 = swd_ghost_food_selection != NULL;",
        0xa95fc: "r7 = swd_selected_ghost_food_spell_id(r4);",
        0xa960a: "r1 = swd_ghost_food_selection ? swd_game_offset(swd_ghost_food_selection->spells[r4].label) : 0;",
        0xa962c: "r1 = swd_selected_ghost_food_spell_icon(r4);",
        0xa9644: "r10 = swd_selected_ghost_food_spell_icon(r4);",
        0xa9684: "r7 = swd_selected_ghost_food_spell_id(r4);",
        0xaa018: "r3 = swd_ghost_food_list != NULL;",
        0xaa226: "if (swd_ghost_food_list && r2 < SWD_GHOST_FOOD_CAPACITY && r3 < SWD_GHOST_FOOD_SPELL_COUNT) {\n"
                 "  const SwdGhostFoodSpell* spell = &swd_ghost_food_list[r2].spells[r3];\n"
                 "  swd_pHelp = (uint8_t*)spell->description;\n"
                 "  swd_pHelpComplex = (uint8_t*)spell->detailed_description;\n"
                 "}",
        0xaa36a: "r14 = B + 0xaa36fu; swd_clear_ghost_food_list(); r0 = 0;",
        0xaa70e: "r2 = swd_ghost_food_selection != NULL;",
        0xaa718: "r0 = swd_selected_ghost_food_spell_id(r1);",
        0xaa720: "r2 = swd_selected_ghost_food_spell_icon(r1 - 12u);",
        0xaa7ba: "if (!swd_ghost_food_selection) goto L_aa804;",
        0xaa7bc: "r0 = swd_ghost_food_selection->item_id;",
        0xaa7c2: "r2 = swd_ghost_food_selection->race;",
        0xab320: "r6 = r5 < SWD_GHOST_FOOD_SPELL_COUNT ? swd_selected_ghost_food_spell_id(r5) : 0;",
        0xabb68: "r3 = swd_ghost_food_list ? swd_ghost_food_list[0].item_id : 0;",
        0xabb8e: "r1 = swd_ghost_food_selection ? swd_ghost_food_selection->item_id : 0;",
        0xabbfa: "if (!swd_ghost_food_selection) goto L_abc0a;",
        0xabc70: "r1 = swd_ghost_food_selection ? swd_ghost_food_selection->item_id : 0;",
        0xabe3c: "r2 = swd_ghost_food_list ? swd_ghost_food_list[0].item_id : 0;",
        0xabf7a: "r3 = r0 < SWD_GHOST_FOOD_CAPACITY ? swd_ghost_food_list[r0].item_id : 0;",
        **{pc: "swd_select_ghost_food(r0);" for pc in (0xab1da, 0xab25c, 0xab5da, 0xab6c4, 0xabbba, 0xabc98)},
        **{pc: f"{reg} = swd_selected_ghost_food_spell_icon({index});" for pc, reg, index in (
            (0xab26e, "r0", "r3 - 12u"), (0xab2da, "r0", "r3 - 12u"), (0xab2f2, "r3", "r2 - 12u"),
            (0xab3c2, "r0", "r3 - 12u"), (0xab3da, "r3", "r2 - 12u"), (0xab472, "r0", "r3 - 12u"),
            (0xab48a, "r2", "r1 - 12u"), (0xab51e, "r0", "0u"), (0xab534, "r2", "r1 - 12u"),
            (0xab5ac, "r0", "r2 - 12u"), (0xab5ea, "r0", "r3 - 12u"), (0xab60a, "r2", "r1 - 12u"),
            (0xab694, "r0", "r2 - 12u"), (0xab6d4, "r0", "r3 - 12u"), (0xab6f4, "r2", "r1 - 12u"),
            (0xabc10, "r2", "r2 - 12u"), (0xabc34, "r1", "r1 - 12u"),
        )},
        **{pc: f"{reg} = swd_selected_ghost_food_spell_id({index});" for pc, reg, index in (
            (0xab324, "r5", "4u"), (0xab328, "r5", "3u"), (0xab32c, "r5", "2u"), (0xab330, "r5", "1u"),
            (0xab334, "r0", "0u"), (0xab450, "r1", "4u"), (0xab456, "r1", "3u"), (0xab45c, "r1", "2u"),
            (0xab462, "r1", "1u"), (0xab466, "r3", "0u"), (0xabb92, "r2", "r2"), (0xabc00, "r9", "r2"),
            (0xabd5a, "r1", "0u"), (0xabe30, "r2", "r0"), (0xabef6, "r1", "r1"),
        )},
    }
    return replace_instructions(source, edits)


def port_ghost_food(lifted, module, got):
    regions = menu_array_regions(module, got, GHOST_FOOD_BINDINGS)
    path = lifted / "swd_funcs_023.c"
    source = path.read_text(encoding="utf-8")

    table = lifted / "swd_table.c"
    dispatch = table.read_text(encoding="utf-8")
    keep = {0xaa8bc: BUILDER_RESUMES | {0xaa8bc}, 0xaba08: FEEDING_RESUMES | {0xaba08}, 0xaa150: set()}
    retired = set()
    for entry, targets in keep.items():
        def keep_dispatch(match):
            address = int(match[1], 16)
            if address & ~1 in targets:
                return match[0]
            retired.update((address, address & ~1))
            return ""

        dispatch = re.sub(rf"^  \{{(0x[0-9a-f]+)u, swd_f_{entry:08x}, [^\n]+\n", keep_dispatch, dispatch, flags=re.M)
    if any(read_word(module.initial, offset, 4) - module.base in retired for offset in module.initial):
        raise ValueError("Unexpected stored ghost food routine or continuation")

    start = source.index("/* _Z13ClearLiveListP13_gh_live_pack */")
    stop = source.index("/* _Z10GetHotLiveP13_gh_live_pack */", start)
    source = source[:start] + source[stop:]
    source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_ghost_food.h"\n', 1)
    source = port_food_menu(port_food_feeding(port_food_builder(source)))

    stale = re.compile(r"\b(?:0x1937a0u|0xfffffb1cu|LiveList|swd_HotLive|swd_f_000aa150)\b")
    for shard in lifted.glob("swd_funcs_*.c"):
        if stale.search(source if shard == path else shard.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy ghost food storage in {shard.name}")
    write_changed(path, source.encode("utf-8"))
    write_changed(table, dispatch.encode("utf-8"))

    decls = lifted / "swd_decls.h"
    source = decls.read_text(encoding="utf-8").replace("void swd_f_000aa150(rc_state *s);\n", "", 1)
    write_changed(decls, source.encode("utf-8"))
    for filename in ("swd_scalar_globals.c", "swd_scalar_globals.h"):
        scalar = lifted / filename
        source = re.sub(r"^(?:extern )?uint32_t swd_HotLive[^\n]*\n", "", scalar.read_text(encoding="utf-8"), flags=re.M)
        write_changed(scalar, source.encode("utf-8"))
    return regions
