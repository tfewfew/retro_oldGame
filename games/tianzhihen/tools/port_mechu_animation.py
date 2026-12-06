"""Move the Mechu animation buffers, frame list, and playback state to native objects."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


MECHU_BINDINGS = {
    0xe0ac0: ("MechuAniMode", "mode", 4, (0xbeeb4, 0xc1524, 0xca5ac)),
    0xe0ac4: ("sxHead", "head", 0x24, (0xbeec4, 0xc7a98, 0xca5bc)),
    0xe0ac8: ("tFrame", "frame_count", 4, (0xbeecc, 0xc7aa4)),
    0xe0ad4: ("FrameBuffer", "frame_buffer", 4, (0xbeed8, 0xc7844, 0xc7ab8, 0xca5c0)),
    0xe0ad8: ("PackFrame", "packed_frame", 4, (0xbeedc, 0xc7aac, 0xca59c)),
    0xe0adc: ("Palette", "palette", 4, (0xbeee0, 0xc7848, 0xc7ac4, 0xca5c4)),
    0xe0ae0: ("PalettePool", "palette_frames", 4, (0xbeee4, 0xc7ab4, 0xca5c8)),
    0xe0ae4: ("TotalPalette", "palette_count", 2, (0xbeee8, 0xc7aa8)),
    0xe0ae8: ("PalettePoolIdx", "palette_index", 2, (0xbeeec, 0xc7ab0)),
    0xe0aec: ("iFrame", "frame_index", 4, (0xbeef0, 0xc1560, 0xc7a9c, 0xca5b0)),
    0xe0bb0: ("nowPtr", "current", 4, (0xc784c, 0xc7ac0, 0xca5cc)),
}


SCRIPT_EDITS = {
    **dict.fromkeys((
        0xbe874, 0xbe880, 0xbe88c, 0xbe890, 0xbe956, 0xbe95a, 0xbe960,
        0xbe962, 0xbe964, 0xbe966, 0xbe96a, 0xbe96c, 0xbe96e, 0xbe9ae,
        0xbe9d0, 0xbe9da, 0xbe9dc, 0xbe9fc, 0xbea00, 0xbea04, 0xbea14,
        0xbea22, 0xbea26, 0xbea40, 0xbea44, 0xbea48, 0xbea4a, 0xbea50,
        0xbea54, 0xbea58, 0xbea5e, 0xbea62, 0xbea6e, 0xbea74, 0xbea78,
        0xbea7c, 0xbea80, 0xbea8a, 0xbea90, 0xbea9a, 0xbee56, 0xbee5e,
        0xc0e4c, 0xc0e56, 0xc13b2, 0xc13be, 0xc13d2, 0xc13d8, 0xc25a8,
        0xc29bc, 0xc29f4, 0xc2fa0, 0xc2fc6, 0xc2fcc,
    ), ""),
    0xbe894: "swd_mechu.mode = r1;",
    0xbe8a8: "if (fz) { swd_mechu.mode = r1; }",
    0xbe95e: "swd_clear_mechu_frames();",
    0xbe9b4: "swd_mechu.head.next_metadata = r0;",
    0xbe9b8: "swd_mechu.head.next_packed_size = r2;",
    0xbe9ba: "swd_mechu.head.frame_number = 0;",
    0xbe9bc: "swd_mechu.head.next_segment_count = r0;",
    0xbe9c2: "swd_mechu.head.next = NULL;",
    0xbe9c8: "swd_mechu.head.metadata = r3;",
    0xbe9ca: "swd_mechu.head.segment_count = r1;",
    0xbe9cc: "swd_mechu.head.packed_size = r3;",
    0xbe9ce: "swd_mechu.head.file_offset = 0;",
    0xbe9e6: "swd_mechu.frame_count = r3;",
    0xbea06: "swd_mechu.frame_buffer = swd_game_pointer(m, r0);",
    0xbea28: "swd_mechu.packed_frame = swd_game_pointer(m, r0);",
    0xbea2a: "r0 = swd_game_offset(swd_mechu.frame_buffer);",
    0xbea32: "r0 = swd_game_offset(swd_mechu.packed_frame);",
    0xbea4c: "r14 = B + 0xbea51u; swd_heap_release(swd_mechu.palette); r0 = 0;",
    0xbea5a: "r14 = B + 0xbea5fu; swd_heap_release(swd_mechu.palette_frames); r0 = 0;",
    0xbea66: "swd_mechu.palette_frames = NULL;",
    0xbea6a: "swd_mechu.palette = NULL;",
    0xbea7e: "swd_mechu.palette_count = r2;",
    0xbea84: "swd_mechu.palette_index = 0;",
    0xbea94: "swd_mechu.frame_index = r7;",
    0xbeaa2: "swd_mechu.frame_index = (int32_t)r2;",
    0xbeaa4: "r3 = swd_mechu.mode;",
    0xbee6c: "r1 = swd_mechu.mode;",
    0xbee72: "swd_mechu.mode = r1;",
    0xc0e64: "r1 = swd_mechu.mode;",
    0xc0e6a: "swd_mechu.mode = r1;",
    0xc13c6: "swd_mechu.frame_index = (int32_t)r0;",
    0xc13dc: "r3 = (uint32_t)swd_mechu.frame_index;",
    0xc25b4: "swd_mechu.mode = r6;",
    0xc291c: "swd_mechu.frame_index = r7;",
    0xc29c4: "swd_mechu.palette = (uint16_t*)swd_game_pointer(m, r0);",
    0xc29ca: "r2 = swd_game_offset(swd_mechu.palette);",
    0xc29fe: "r0 = swd_game_offset(swd_mechu.palette);",
    0xc2fb4: "swd_mechu.palette_frames = (uint16_t*)swd_game_pointer(m, r0);",
    0xc2fbc: "r1 = swd_game_offset(swd_mechu.palette_frames);",
    0xc2fd0: "r2 = swd_mechu.palette_count;",
    0xc2fd8: "r1 = swd_mechu.palette_index;",
    0xc2fde: "swd_mechu.palette_index = r1;",
}


DRAW_EDITS = {
    **dict.fromkeys((0xc7786, 0xc778c, 0xc7792, 0xc779c, 0xc779e, 0xc77a2, 0xc77ac,
                     0xc77d2, 0xc77e0, 0xc7820), ""),
    0xc779a: "r6 = swd_game_offset(swd_mechu.frame_buffer);",
    0xc77a6: "r4 = swd_mechu.palette != NULL;",
    0xc77b2: "r1 = swd_mechu.current ? swd_mechu.current->segment_count : 0u;",
    0xc77d6: "r1 = swd_mechu.palette[r0];",
    0xc77e6: "r1 = swd_mechu.current->segment_count;",
    0xc77f8: "r3 = swd_mechu.current ? swd_mechu.current->segment_count : 0u;",
    0xc7826: "r2 = swd_mechu.current->segment_count;",
}


DECODE_EDITS = {
    **dict.fromkeys((
        0xc785a, 0xc785e, 0xc786a, 0xc786e, 0xc78a6, 0xc78a8, 0xc78b8, 0xc78be,
        0xc78c4, 0xc78c6, 0xc78ca, 0xc78ce, 0xc78d2, 0xc78d4, 0xc78d6, 0xc78d8,
        0xc78dc, 0xc78de, 0xc78e4, 0xc78e8, 0xc78ea, 0xc78ee, 0xc78f6, 0xc7902,
        0xc7960, 0xc7972, 0xc7974, 0xc797c, 0xc79b2, 0xc79b8, 0xc79c2, 0xc79ca,
        0xc79d4, 0xc79d8, 0xc7a1c, 0xc7a22, 0xc7a72, 0xc7a7e, 0xc7a82,
    ), ""),
    0xc7862: "r5 = swd_game_offset(swd_mechu.head.next);",
    0xc786c: "r6 = swd_mechu_frame(m, r5)->frame_number;",
    0xc7872: "r3 = (uint32_t)swd_mechu.frame_index;",
    0xc787c: "r6 = swd_mechu_frame(m, r4)->frame_number;",
    0xc7886: "r4 = swd_game_offset(swd_mechu_frame(m, r5)->next);",
    0xc7890: "r3 = swd_mechu_frame(m, r5)->packed_size;",
    0xc7892: "r7 = swd_mechu_frame(m, r5)->file_offset;",
    0xc78ac: "r3 = swd_mechu.frame_count;",
    0xc78e0: "r2 = (uint32_t)swd_mechu.frame_index;",
    0xc78f2: "r1 = swd_mechu.palette_index;",
    0xc78f8: "r0 = swd_mechu.palette_frames[r1];",
    0xc7900: "r3 = swd_mechu_frame(m, r4)->packed_size;",
    0xc7906: "r0 = swd_game_offset(swd_mechu.packed_frame);",
    0xc7912: "swd_mechu_frame(m, r4)->next_metadata = r1;",
    0xc7918: "swd_mechu_frame(m, r4)->next_segment_count = r1;",
    0xc791e: "swd_mechu_frame(m, r4)->next = NULL;",
    0xc7922: "swd_mechu_frame(m, r4)->next_packed_size = r3;",
    0xc7924: "swd_mechu_frame(m, r5)->next = swd_mechu_frame(m, r4);",
    0xc7926: "r3 = swd_mechu_frame(m, r4)->packed_size;",
    0xc792e: "r3 = swd_mechu.frame_count;",
    0xc793a: "r0 = sizeof(SwdMechuFrame); NZ(r0);",
    0xc7942: "swd_mechu_frame(m, r0)->file_offset = r7;",
    0xc7946: "r3 = swd_mechu_frame(m, r5)->next_metadata;",
    0xc794a: "r1 = swd_game_offset(swd_mechu.packed_frame);",
    0xc794e: "swd_mechu_frame(m, r4)->metadata = r3;",
    0xc7950: "r3 = swd_mechu_frame(m, r5)->next_segment_count;",
    0xc7952: "swd_mechu_frame(m, r4)->segment_count = r3;",
    0xc7954: "r3 = swd_mechu_frame(m, r5)->next_packed_size;",
    0xc7956: "swd_mechu_frame(m, r4)->frame_number = r6;",
    0xc7958: "swd_mechu_frame(m, r4)->packed_size = r3;",
    0xc7964: "r3 = swd_mechu.palette_count;",
    0xc796c: "r2 = (uint32_t)swd_mechu.frame_index;",
    0xc7984: "r0 = swd_game_offset(swd_mechu.frame_buffer);",
    0xc7996: "r3 = swd_mechu_frame(m, r4)->packed_size;",
    0xc79a4: "r1 = swd_mechu_frame(m, r4)->file_offset;",
    0xc79bc: "r1 = swd_game_offset(swd_mechu.packed_frame);",
    0xc79c4: "r0 = swd_game_offset(swd_mechu.packed_frame);",
    0xc79ce: "r1 = swd_game_offset(swd_mechu.frame_buffer);",
    0xc79dc: "swd_mechu.current = swd_mechu_frame(m, r4);",
    0xc79ec: "swd_mechu.palette_index = r2;",
    0xc7a28: "r2 = swd_game_offset(swd_mechu.palette);",
    0xc7a56: "r0 = swd_game_offset(swd_mechu.palette);",
    0xc7a68: "r2 = (uint32_t)swd_mechu.frame_index;",
    0xc7a74: "ST32((sp + 0x28u), 0);",
    0xc7a86: "r1 = swd_game_offset(swd_mechu.frame_buffer);",
    0xc7a8e: "r6 = swd_mechu.head.frame_number;",
    0xc7a90: "r5 = 0;",
}


PLAYBACK_EDITS = {
    **dict.fromkeys((
        0xca322, 0xca32a, 0xca348, 0xca34c, 0xca374, 0xca376, 0xca378, 0xca392,
        0xca396, 0xca424, 0xca440, 0xca442, 0xca446, 0xca448, 0xca44a, 0xca44c,
        0xca450, 0xca452, 0xca454, 0xca456, 0xca45a, 0xca45e, 0xca466, 0xca46c,
        0xca470, 0xca478, 0xca47e, 0xca482, 0xca48c, 0xca490, 0xca498, 0xca4aa,
        0xca4ae, 0xca564, 0xca568,
    ), ""),
    0xca32e: "r0 = swd_game_offset(swd_mechu.packed_frame);",
    0xca350: "r1 = swd_game_offset(swd_mechu.packed_frame);",
    0xca37a: "r3 = swd_mechu.mode;",
    0xca39e: "r2 = (uint32_t)swd_mechu.frame_index;",
    0xca3da: "r2 = (uint32_t)swd_mechu.frame_index;",
    0xca426: "r2 = swd_mechu.mode;",
    0xca428: "r3 = (uint32_t)swd_mechu.frame_index;",
    0xca432: "swd_mechu.frame_index = (int32_t)r3;",
    0xca444: "swd_clear_mechu_frames();",
    0xca462: "r14 = B + 0xca467u; swd_heap_release(swd_mechu.frame_buffer); r0 = 0;",
    0xca468: "swd_mechu.frame_buffer = NULL;",
    0xca474: "r14 = B + 0xca479u; swd_heap_release(swd_mechu.packed_frame); r0 = 0;",
    0xca47a: "swd_mechu.packed_frame = NULL;",
    0xca486: "r14 = B + 0xca48bu; swd_heap_release(swd_mechu.palette); r0 = 0;",
    0xca48a: "",
    0xca494: "r14 = B + 0xca499u; swd_heap_release(swd_mechu.palette_frames); r0 = 0;",
    0xca49a: "swd_mechu.palette = NULL;",
    0xca49e: "swd_mechu.palette_frames = NULL;",
    0xca4a2: "swd_mechu.head.file_offset = 0;",
    0xca4a4: "swd_mechu.head.packed_size = 0;",
    0xca4a6: "swd_mechu.head.next_packed_size = 0;",
    0xca4a8: "swd_mechu.head.frame_number = 0;",
    0xca4b2: "swd_mechu.current = &swd_mechu.head;",
    0xca4b8: "swd_mechu.frame_index = 0;",
    0xca512: "swd_mechu.frame_index = (int32_t)r3;",
    0xca51c: "r3 = (uint32_t)swd_mechu.frame_index;",
    0xca550: "r3 = (uint32_t)swd_mechu.frame_index;",
    0xca558: "swd_mechu.frame_index = (int32_t)r3;",
    0xca56c: "r1 = swd_game_offset(swd_mechu.packed_frame);",
    0xca57e: "r3 = (uint32_t)swd_mechu.frame_index;",
    0xca586: "swd_mechu.frame_index = (int32_t)r3;",
}


def port_mechu_animation(lifted, module, got):
    regions = set()
    for slot, (symbol, _, size, pools) in MECHU_BINDINGS.items():
        record = got[slot]
        if (record.symbol != symbol or record.size != size
                or read_word(module.initial, record.target, size)):
            raise ValueError(f"Unexpected Mechu storage for {symbol}")
        regions.update(((slot, 4), (record.target, size)))
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Unexpected Mechu displacement at {pool:#x}")
            regions.add((pool, 4))

    for name, edits in (
        ("swd_funcs_027.c", SCRIPT_EDITS),
        ("swd_funcs_029.c", DRAW_EDITS | DECODE_EDITS | PLAYBACK_EDITS),
    ):
        path = lifted / name
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        source = source.replace('#include "swd_decls.h"\n',
                                '#include "swd_decls.h"\n#include "swd_mechu_animation.h"\n', 1)
        if name == "swd_funcs_029.c":
            source = source.replace("/* _Z14DrawMechuFramev */", """\
SwdMechuAnimation swd_mechu;

void swd_clear_mechu_frames(void) {
  while (swd_mechu.head.next) {
    SwdMechuFrame* frame = swd_mechu.head.next;
    swd_mechu.head.next = frame->next;
    swd_heap_release(frame);
  }
  swd_mechu.current = &swd_mechu.head;
}

static SwdMechuFrame* swd_mechu_frame(uint8_t* memory, uint32_t offset) {
  return offset ? (SwdMechuFrame*)(memory + offset) : &swd_mechu.head;
}

/* _Z14DrawMechuFramev */""", 1)
        write_changed(path, source.encode("utf-8"))
    return regions
