"""Keep the TSW loader calls resumable while the cache lives in native code."""

import re

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import write_changed

NATIVE_ANIMATION_ENTRIES = (0x505b8, 0x505c8, 0x508cc, 0x50ab8)
RETIRED_ANIMATION_ENTRIES = (0x5075c, 0x50848, 0x508e4)
RETIRED_ANIMATION_GLOBALS = ("MAX_MEMORY", "pMemLink", "MemHost", "HostNum", "All_Memory_tsw", "f_ptr")
RETIRED_ANIMATION_SLOTS = (0xdf8c4, 0xdf8d8, 0xdf8dc, 0xdf8e0, 0xdf8e4, 0xdf8e8)
TSW_WORK_BUFFER_SLOT = 0xdf93c
TSW_WORK_BUFFER_BINDING = "swd_tsw_work_buffer"
TSW_PALETTE_SLOT = 0xdf940
TSW_PALETTE_BINDING = "swd_tsw_palette"
TSW_FRAME_SCRATCH_SLOT = 0xdf8d4
TSW_FRAME_SCRATCH_BINDING = "swd_tsw_frame_scratch"
TSW_LOADING_BINDINGS = {
    0xdf8cc: ("TswOffset", "swd_tsw_offsets", 0x11940),
    0xdf944: ("PreSize", "swd_tsw_frame_input.capacity", 4),
    0xdf948: ("src_pack", "swd_tsw_frame_input.data", 4),
    0xdf94c: ("PreSize1", "swd_tsw_temporary_input.capacity", 4),
    0xdf950: ("src_pack1", "swd_tsw_temporary_input.data", 4),
}
ACT_INDEX_BINDINGS = {
    0xdf90c: ("pActIndex", None, 4),
    0xdf910: ("ActIndexHost", "swd_act_index[].head", 0x140),
    0xdf914: ("ActIndexNum", "swd_act_index[].count", 0x20),
}
ACT_CACHE_BINDINGS = {
    0xdf8f0: ("ActHost", "swd_act_cache[].head", 0x180),
    0xdf8f4: ("a_ptr", "swd_cached_act_words", 4),
    0xdf8f8: ("pActLink", None, 4),
    0xdf8fc: ("HostActNum", "swd_act_cache[].count", 0x20),
    0xdf924: ("a_ptr1", None, 4),
}
ACT_INDEX_ROUTINES = {
    0x510ec: """\
  RC_TICK();
  SDL_RWops* stream = swd_load_stream(s->stack - SWD_STREAM_SLOT_SIZE);
  uint32_t file_id = s->r[1];
  uint32_t object_id = s->r[2];
  uint8_t* offset_output = swd_game_pointer(s->memory, s->r[3]);
  uint8_t* size_output = swd_game_pointer(s->memory, rc_ld32(s->stack));
  uint32_t directory_entry[11] = {0};
  uint32_t size = 0;
  uint32_t offset = 0;
  if (object_id != 0u) {
    int64_t directory_offset = 0x1c + (int64_t)(object_id - 1u) * sizeof(directory_entry);
    if (swd_seek_file(stream, directory_offset, RW_SEEK_SET) >= 0 &&
        swd_read_file(stream, directory_entry, sizeof(directory_entry)).count == sizeof(directory_entry)) {
      size = directory_entry[5];
      offset = directory_entry[6];
      SwdActIndexNode* node = swd_try_zeroed_buffer(sizeof(*node));
      if (node) {
        SwdActIndexBucket* bucket = &swd_act_index[object_id & 15u];
        *node = (SwdActIndexNode){bucket->head, file_id, object_id, offset, size};
        bucket->head = node;
        ++bucket->count;
      }
    }
  }
  swd_ReadActCount += 2u;
  rc_st32(offset_output, offset);
  rc_st32(size_output, size);
  s->r[0] = size;
  rc_return(s);
""",
    0x51204: """\
  RC_TICK();
  uint32_t file_id = s->r[0];
  uint32_t object_id = s->r[1];
  SwdActIndexBucket* bucket = &swd_act_index[object_id & 15u];
  SwdActIndexNode** link = &bucket->head;
  while (*link) {
    SwdActIndexNode* node = *link;
    if (node->file_id == file_id && node->object_id == object_id) {
      *link = node->next;
      node->next = bucket->head;
      bucket->head = node;
      rc_st32(swd_game_pointer(s->memory, s->r[2]), node->offset);
      rc_st32(swd_game_pointer(s->memory, s->r[3]), node->size);
      break;
    }
    link = &node->next;
    RC_TICK();
  }
  rc_return(s);
""",
    0x51ec8: """\
  RC_TICK();
  for (size_t index = 0; index < sizeof(swd_act_index) / sizeof(*swd_act_index); ++index) {
    SwdActIndexBucket* bucket = &swd_act_index[index];
    while (bucket->head) {
      SwdActIndexNode* node = bucket->head;
      bucket->head = node->next;
      swd_heap_release(node);
      RC_TICK();
    }
    bucket->count = 0;
  }
  s->r[0] = 0;
  rc_return(s);
""",
}


def replace_act_routines(source, routines):
    for address, body in routines.items():
        prototype = f"void swd_f_{address:08x}(rc_state *s)"
        pattern = rf"^{re.escape(prototype)} \{{\n.*?^\}}\n"
        source, replaced = re.subn(pattern, lambda _: prototype + " {\n" + body + "}\n", source, flags=re.M | re.S)
        if replaced != 1:
            raise ValueError(f"Unexpected ACT function at {address:#x}")
    return source


def port_act_index(lifted, module, got):
    pools = {
        0x511f4: 0xffffec34, 0x511f8: 0xffffec38, 0x511fc: 0xffffec3c,
        0x51278: 0x8e6f0, 0x5127c: 0x8e6e6,
        0x51f20: 0x8da32, 0x51f24: 0x8da28, 0x51f28: 0x8da1e,
    }
    regions = {(pool, 4) for pool in pools}
    for pool, value in pools.items():
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Unexpected ACT index displacement at {pool:#x}")
    for slot, (symbol, _, size) in ACT_INDEX_BINDINGS.items():
        record = got[slot]
        if record.symbol != symbol or record.size != size or read_word(module.initial, record.target, size):
            raise ValueError(f"Unexpected ACT index storage for {symbol}")
        regions.update(((slot, 4), (record.target, size)))

    path = lifted / "swd_funcs_007.c"
    source = replace_act_routines(path.read_text(encoding="utf-8"), ACT_INDEX_ROUTINES)
    first_body = source.index("/* _ZN")
    source = source[:first_body] + """typedef struct SwdActIndexNode {
  struct SwdActIndexNode* next;
  uint32_t file_id, object_id, offset, size;
} SwdActIndexNode;

typedef struct {
  SwdActIndexNode* head;
  uint16_t count;
} SwdActIndexBucket;

static SwdActIndexBucket swd_act_index[16];

""" + source[first_body:]
    write_changed(path, source.encode("utf-8"))

    table = lifted / "swd_table.c"
    source = table.read_text(encoding="utf-8")
    write_changed(table, source.replace('  {0x00051183u, swd_f_000510ec, 0},\n', "").encode("utf-8"))
    return regions


ACT_CACHE_ROUTINES = {
    0x50ed4: """\
  RC_TICK();
  SwdActCacheBucket* bucket = &swd_act_cache[0];
  for (size_t index = 1; index < sizeof(swd_act_cache) / sizeof(*swd_act_cache); ++index) {
    if (swd_act_cache[index].count > bucket->count) {
      bucket = &swd_act_cache[index];
    }
  }
  while (bucket->head && (int32_t)swd_All_Memory_act >= (int32_t)swd_MAX_ACT_MEMORY) {
    SwdActCacheNode** link = &bucket->head;
    while ((*link)->next) {
      link = &(*link)->next;
      RC_TICK();
    }
    SwdActCacheNode* node = *link;
    *link = NULL;
    --bucket->count;
    swd_All_Memory_act -= node->size;
    swd_heap_release(node->data);
    swd_heap_release(node);
    RC_TICK();
  }
  s->r[0] = 0;
  rc_return(s);
""",
    0x51044: """\
  RC_TICK();
  for (size_t index = 0; index < sizeof(swd_act_cache) / sizeof(*swd_act_cache); ++index) {
    SwdActCacheBucket* bucket = &swd_act_cache[index];
    while (bucket->head) {
      SwdActCacheNode* node = bucket->head;
      bucket->head = node->next;
      swd_heap_release(node->data);
      swd_heap_release(node);
      RC_TICK();
    }
    bucket->count = 0;
  }
  swd_All_Memory_act = 0;
  swd_cached_act_words = NULL;
  s->r[0] = 0;
  rc_return(s);
""",
}


def port_act_cache(lifted, module, got):
    pools = {
        0x50ec8: 0x8eaa2, 0x50ecc: 0x8ea94, 0x50ed0: 0x8ea92,
        0x51030: 0xffffec24, 0x5103c: 0xffffec18, 0x51040: 0xffffec20,
        0x510bc: 0x8e898, 0x510c0: 0x8e89a, 0x510c4: 0x8e886,
        0x51418: 0xffffec4c, 0x51518: 0xffffec1c, 0x5151c: 0xffffec20,
        0x51520: 0xffffec18, 0x51524: 0xffffec24, 0x51604: 0xffffec1c,
    }
    regions = {(pool, 4) for pool in pools}
    for pool, value in pools.items():
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Unexpected ACT cache displacement at {pool:#x}")
    for slot, (symbol, _, size) in ACT_CACHE_BINDINGS.items():
        record = got[slot]
        if record.symbol != symbol or record.size != size or read_word(module.initial, record.target, size):
            raise ValueError(f"Unexpected ACT cache storage for {symbol}")
        regions.update(((slot, 4), (record.target, size)))

    path = lifted / "swd_funcs_007.c"
    source = replace_act_routines(path.read_text(encoding="utf-8"), ACT_CACHE_ROUTINES)
    start = source.index("  /*50e38*/")
    end = source.index("  /*50eb8*/", start)
    source = source[:start] + """  {
    uint32_t bucket_index = (r0 == 0xffffu ? r1 : r0) & 15u;
    SwdActCacheBucket* bucket = &swd_act_cache[bucket_index];
    SwdActCacheNode** link = &bucket->head;
    swd_cached_act_words = NULL;
    while (*link && (*link)->file_id != r0) {
      link = &(*link)->next;
      RC_TICK();
    }
    SwdActCacheNode* node = *link;
    if (!node) {
      r0 = 0;
      NZ(r0);
      goto act_cache_find_done;
    }
    *link = node->next;
    node->next = bucket->head;
    bucket->head = node;
    r0 = swd_game_offset(node->data);
    r2 = node->size;
  }
""" + source[end:]
    start = source.index("  /*51472*/")
    end = source.index("  /*514fc*/", start)
    source = source[:start] + """  swd_cached_act_words = NULL;
  if (!r0) goto L_51508;
  {
    SwdActCacheNode* node = swd_try_zeroed_buffer(sizeof(*node));
    uint8_t* data = swd_game_pointer(m, r0);
    if (!node) {
      swd_heap_release(data);
      r0 = 0;
      goto L_51508;
    }
    uint32_t bucket_index = (r5 == 0xffffu ? r8 : r5) & 15u;
    SwdActCacheBucket* bucket = &swd_act_cache[bucket_index];
    uint32_t size = LD32(sp + 0xcu);
    *node = (SwdActCacheNode){bucket->head, data, r5, size};
    bucket->head = node;
    ++bucket->count;
    swd_All_Memory_act += size;
    r1 = r8;
    r2 = size;
  }
""" + source[end:]
    source = replace_instructions(source, {
        0x50ebe: "swd_cached_act_words = swd_game_pointer(m, r0);",
        0x50ec4: "act_cache_find_done: " + source.split("  /*50ec4*/ ", 1)[1].splitlines()[0],
        **dict.fromkeys((0x51382, 0x51388, 0x5138a, 0x51390, 0x51564, 0x51566), ""),
        0x51500: "swd_cached_act_words = swd_game_pointer(m, r0);",
        0x51568: "r0 = swd_game_offset(swd_cached_act_words);",
    })
    source = source.replace("    case 0x514ccu: goto L_514cc;\n", "", 1)
    first_body = source.index("/* _ZN")
    source = source[:first_body] + """typedef struct SwdActCacheNode {
  struct SwdActCacheNode* next;
  uint8_t* data;
  uint32_t file_id, size;
} SwdActCacheNode;

typedef struct {
  SwdActCacheNode* head;
  uint16_t count;
} SwdActCacheBucket;

static SwdActCacheBucket swd_act_cache[16];
static uint8_t* swd_cached_act_words;

""" + source[first_body:]
    write_changed(path, source.encode("utf-8"))

    table = lifted / "swd_table.c"
    source = table.read_text(encoding="utf-8")
    write_changed(table, source.replace('  {0x000514cdu, swd_f_00051438, 0},\n', "").encode("utf-8"))
    return regions


def port_tsw_loading_storage(lifted, module, got):
    pools = {
        0x50710: 0xffffebf4, 0x523e8: 0x8d584, 0x52860: 0x8d10c,
        0x52308: 0xffffec6c, 0x5230c: 0xffffec70, 0x52780: 0xffffec74, 0x52784: 0xffffec78,
        0x52950: 0x8d02c, 0x52954: 0x8d022, 0x52958: 0x8d000, 0x5295c: 0x8d004,
    }
    regions = {(pool, 4) for pool in pools}
    for pool, value in pools.items():
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Unexpected TSW data displacement at {pool:#x}")
    for slot, (symbol, _, size) in TSW_LOADING_BINDINGS.items():
        record = got[slot]
        if record.symbol != symbol or record.size != size or read_word(module.initial, record.target, size):
            raise ValueError(f"Unexpected TSW data storage for {symbol}")
        regions.update(((slot, 4), (record.target, size)))

    edits = {
        # The index is a disk table of 4-byte offsets. Keep only a byte
        # cursor in the loader loop so its seek and termination arithmetic
        # stays the same.
        **dict.fromkeys((0x50674, 0x50678, 0x5067a, 0x50680, 0x50684,
                         0x5233e, 0x52344, 0x52346, 0x527b6, 0x527bc, 0x527be), ""),
        0x5067c: "r9 = 0;",
        0x50688: "ST32(sp + 0x4u, sizeof(swd_tsw_offsets));",
        0x506b0: "swd_tsw_offsets[r11 / sizeof(*swd_tsw_offsets)] = r2;\n"
                 "r11 += sizeof(*swd_tsw_offsets);",
        0x52348: "if (r1 >= SWD_TSW_OFFSET_COUNT) goto L_52366;\n"
                 "r4 = swd_tsw_offsets[r1];",
        0x527c0: "if (r1 >= SWD_TSW_OFFSET_COUNT) goto L_527de;\n"
                 "r4 = swd_tsw_offsets[r1];",
        # ReadAllOne and ReadAllOne1 each own a growable input buffer.
        **dict.fromkeys((0x52260, 0x5226c, 0x5226e, 0x52272, 0x52278, 0x5227a, 0x5227e,
                         0x522e6, 0x522e8, 0x522ec,
                         0x526d0, 0x526dc, 0x526de, 0x526e2, 0x526e8, 0x526ea, 0x526ee,
                         0x52756, 0x52758, 0x5275c), ""),
        0x52274: "r3 = swd_tsw_frame_input.capacity;",
        0x52286: "r14 = B + 0x5228bu;\n"
                 "r0 = (uint32_t)swd_store_transfer_count(swd_read_file(swd_load_stream(sp + 0x30u), "
                 "swd_tsw_frame_input.data, r2), swd_game_pointer(m, r3));",
        0x52296: "r0 = swd_game_offset(swd_tsw_frame_input.data);",
        0x522d6: "r0 = swd_tsw_frame_input.data != NULL;",
        0x522da: "r14 = B + 0x522dfu; swd_heap_release(swd_tsw_frame_input.data); r0 = 0;",
        0x522e0: "r14 = B + 0x522e5u;\n"
                 "swd_tsw_frame_input.data = swd_allocate_zeroed_buffer((int32_t)r0);",
        0x522e4: "swd_tsw_frame_input.capacity = swd_tsw_frame_input.data ? r5 : 0;",
        0x522ee: "r14 = B + 0x522f3u; swd_heap_release(swd_tsw_frame_input.data); r0 = 0;",
        0x522f4: "swd_tsw_frame_input = (SwdTswInputBuffer){0};",
        0x526e4: "r3 = swd_tsw_temporary_input.capacity;",
        0x526f6: "r14 = B + 0x526fbu;\n"
                 "r0 = (uint32_t)swd_store_transfer_count(swd_read_file(swd_load_stream(sp + 0x30u), "
                 "swd_tsw_temporary_input.data, r2), swd_game_pointer(m, r3));",
        0x52706: "r0 = swd_game_offset(swd_tsw_temporary_input.data);",
        0x52746: "r0 = swd_tsw_temporary_input.data != NULL;",
        0x5274a: "r14 = B + 0x5274fu; swd_heap_release(swd_tsw_temporary_input.data); r0 = 0;",
        0x52750: "r14 = B + 0x52755u;\n"
                 "swd_tsw_temporary_input.data = swd_allocate_zeroed_buffer((int32_t)r0);",
        0x52754: "swd_tsw_temporary_input.capacity = swd_tsw_temporary_input.data ? r5 : 0;",
        0x5275e: "r14 = B + 0x52763u; swd_heap_release(swd_tsw_temporary_input.data); r0 = 0;",
        0x5276a: "swd_tsw_temporary_input = (SwdTswInputBuffer){0};",
        **dict.fromkeys((0x52916, 0x52918, 0x5291a, 0x52926, 0x52928, 0x5292a, 0x5292c,
                         0x52938, 0x5293a, 0x5293e, 0x52940, 0x52942, 0x52944, 0x52946), ""),
        0x5291c: "r0 = swd_tsw_frame_input.data != NULL;",
        0x52920: "r14 = B + 0x52925u; swd_heap_release(swd_tsw_frame_input.data); r0 = 0;",
        0x5292e: "r0 = swd_tsw_temporary_input.data != NULL;",
        0x52932: "r14 = B + 0x52937u; swd_heap_release(swd_tsw_temporary_input.data); r0 = 0;",
        0x52948: "swd_tsw_frame_input = (SwdTswInputBuffer){0};",
        0x5294a: "swd_tsw_temporary_input = (SwdTswInputBuffer){0};",
    }
    path = lifted / "swd_funcs_007.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    first_body = source.index("/* _ZN")
    source = source[:first_body] + """enum { SWD_TSW_OFFSET_COUNT = SWD_RESOURCE_STREAM_COUNT * 3000 };
static uint32_t swd_tsw_offsets[SWD_TSW_OFFSET_COUNT];

typedef struct {
  uint8_t* data;
  uint32_t capacity;
} SwdTswInputBuffer;

static SwdTswInputBuffer swd_tsw_frame_input;
static SwdTswInputBuffer swd_tsw_temporary_input;

""" + source[first_body:]
    write_changed(path, source.encode("utf-8"))
    return regions


def port_tsw_work_buffer(lifted, module, got):
    record = got[TSW_WORK_BUFFER_SLOT]
    if (record.symbol != "tsw_work_mem" or record.size != 12000
            or read_word(module.initial, record.target, record.size)
            or read_word(module.initial, 0x5207c, 4) != TSW_WORK_BUFFER_SLOT - 0x51ff6):
        raise ValueError("Unexpected TSW work buffer storage")
    palette = got[TSW_PALETTE_SLOT]
    if (palette.symbol != "Pal" or palette.size != 0x200
            or read_word(module.initial, palette.target, palette.size)
            or read_word(module.initial, 0x52080, 4) != TSW_PALETTE_SLOT - 0x5206e):
        raise ValueError("Unexpected shared TSW palette storage")

    path = lifted / "swd_funcs_007.c"
    source = path.read_text(encoding="utf-8")
    entry = "void swd_f_00051fe4(rc_state *s) {\n"
    source = source.replace(entry, entry + f"  static uint8_t {TSW_WORK_BUFFER_BINDING}[{record.size}];\n", 1)
    edits = {
        0x51fea: "",
        0x51ff2: "",
        # r4 and r5 index the disk buffer. The destination is still the
        # caller's on-stack TSW record.
        0x51ff4: "r4 = 0;",
        0x51ff6: "",
        0x51ffc: "",
        0x51ffe: "r14 = B + 0x52003u;\n"
                 "r0 = (uint32_t)swd_store_transfer_count("
                 f"swd_read_file(swd_load_stream(sp + 0x20u), {TSW_WORK_BUFFER_BINDING}, r2), sp + 0x4u);",
        0x52002: f"r5 = LD16({TSW_WORK_BUFFER_BINDING} + 0x4u);",
        0x52008: f"r3 = LD16({TSW_WORK_BUFFER_BINDING} + 0x8u);",
        0x52026: f"if (r7 > (sizeof({TSW_WORK_BUFFER_BINDING}) - r4 - 0x24u) / 0x24u) {{\n"
                 "  r3 = 0;\n"
                 "  goto L_52012;\n"
                 "}\n"
                 "r7 = r7 + (r7 << 3);",
        0x52036: f"r0 = LD32({TSW_WORK_BUFFER_BINDING} + r5);\n"
                 f"r1 = LD32({TSW_WORK_BUFFER_BINDING} + r5 + 4u);\n"
                 f"r2 = LD32({TSW_WORK_BUFFER_BINDING} + r5 + 8u);\n"
                 f"r3 = LD32({TSW_WORK_BUFFER_BINDING} + r5 + 12u);\n"
                 "r5 += 16u;",
        0x5204e: f"r0 = LD32({TSW_WORK_BUFFER_BINDING} + r4);",
        **dict.fromkeys((0x5205c, 0x5206a, 0x5206c, 0x5206e), ""),
        0x52070: "r14 = B + 0x52075u;\n"
                 "r0 = swd_game_offset(swd_memory_move("
                 f"{TSW_PALETTE_BINDING}, {TSW_WORK_BUFFER_BINDING} + r1, r2));",
    }
    source = replace_instructions(source, edits)
    source = source.replace("  /*52012*/ r0 = r3;", "L_52012: RC_BLOCK(0x52012u);\n  /*52012*/ r0 = r3;", 1)
    write_changed(path, source.encode("utf-8"))
    return {(TSW_WORK_BUFFER_SLOT, 4), (record.target, record.size), (0x5207c, 4),
            (TSW_PALETTE_SLOT, 4), (palette.target, palette.size), (0x52080, 4)}


def port_tsw_frame_scratch(lifted, module, got):
    record = got[TSW_FRAME_SCRATCH_SLOT]
    if (record.symbol != "fmem" or record.size != 0x14
            or read_word(module.initial, record.target, record.size)
            or read_word(module.initial, 0x50758, 4) != TSW_FRAME_SCRATCH_SLOT - 0x50734
            or read_word(module.initial, 0x50754, 4) != 0xdf8c8 - 0x50730):
        raise ValueError("Unexpected TSW scratch frame storage")
    scratch = TSW_FRAME_SCRATCH_BINDING
    edits = {
        **dict.fromkeys((0x50722, 0x5072a, 0x5072c, 0x50730, 0x50732), ""),
        0x50734: f"r3 = swd_game_offset({scratch});",
        0x50742: f"r0 = swd_game_offset({scratch});",
        0x50748: f"r0 = {scratch}->image_offset;\n"
                 f"r1 = {scratch}->auxiliary_offset;\n"
                 f"r2 = {scratch}->palette_offset;\n"
                 f"r3 = {scratch}->width | ((uint32_t){scratch}->height << 16);",
        0x5074a: f"r5 = {scratch}->byte_count;",
    }
    path = lifted / "swd_funcs_007.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    write_changed(path, source.encode("utf-8"))
    return {(TSW_FRAME_SCRATCH_SLOT, 4), (record.target, record.size), (0x50754, 4), (0x50758, 4)}


def port_animation_cache(source, address):
    if address != 0x50a5c:
        return source

    # The saved registers carry the frame address and ids across the existing
    # loader calls. Both map loads and TSW conversion finish at the publish
    # continuation. Keep those continuations available to the dispatcher.
    return source[:source.index("{\n") + 2] + """\
  RC_LOCALS(swd_base);
  RC_SYNC_IN();
  RC_TICK();
  if (rc_entry_offset(s, B) != 0x50a5cu) switch (rc_entry_offset(s, B)) {
    case 0x50a66u: goto L_50a66;
    case 0x50a90u: goto L_50a90;
    case 0x50aa6u: goto L_50aa6;
    default: rc_bad_entry(s); return;
  }
L_50a5c: RC_BLOCK(0x50a5cu);
  /*50a5c*/ {
    SwdAnimationFrame* frame = swd_find_cached_animation((uint16_t)r0, (uint16_t)r1);
    if (frame) {
      r0 = swd_game_offset(frame);
      EXIT(r14);
    }
  }
  /*50a5e*/ sp -= 24u;
  /*50a60*/ ST32(sp, r3); ST32(sp + 4u, r4); ST32(sp + 8u, r5); ST32(sp + 12u, r6);
  /*50a62*/ ST32(sp + 20u, r14);
  r5 = (uint16_t)r0;
  r6 = (uint16_t)r1;
  r4 = swd_game_offset(swd_prepare_cached_animation(m, (uint16_t)r5, (uint16_t)r6));
  if (!r4) goto L_50a98;
  r14 = B + 0x50a67u;
  CALL(swd_f_00051fa8, B + 0x51fa9u, B + 0x50a67u);
L_50a66: RC_BLOCK(0x50a66u);
  ((SwdAnimationFrame*)(m + r4))->cache_mode = (uint8_t)r0;
  if (r5 == 0xffffu) {
    r0 = r6;
    r1 = r4;
    r14 = B + 0x50aa7u;
    CALL(swd_f_00030f08, B + 0x30f09u, B + 0x50aa7u);
    goto L_50aa6;
  }
  {
    SDL_RWops* input = swd_resource_stream(swd_tsw_streams, r5 / 3000u);
    if (!input) goto L_50a94;
    swd_store_stream(sp - SWD_STREAM_SLOT_SIZE, input);
    r0 = 1;
    r1 = r5;
    r2 = r6;
    r3 = r4;
    r14 = B + 0x50a91u;
    CALL(swd_f_00052310, B + 0x52311u, B + 0x50a91u);
  }
L_50a90: RC_BLOCK(0x50a90u);
  if (!r0) goto L_50a94;
  r0 = r4;
  r14 = B + 0x50aa7u;
  CALL(swd_f_00031918, B + 0x31919u, B + 0x50aa7u);
L_50aa6: RC_BLOCK(0x50aa6u);
  swd_publish_cached_animation((SwdAnimationFrame*)(m + r4));
  goto L_50a98;
L_50a94: RC_BLOCK(0x50a94u);
  swd_discard_cached_animation(m, (SwdAnimationFrame*)(m + r4));
  r4 = 0;
L_50a98: RC_BLOCK(0x50a98u);
  r0 = r4;
  r3 = LD32(sp);
  r4 = LD32(sp + 4u);
  r5 = LD32(sp + 8u);
  r6 = LD32(sp + 12u);
  r14 = LD32(sp + 20u);
  sp += 24u;
  EXIT(r14);
L_exit:
  RC_SYNC_OUT();
  rc_set_pc(s, npc);
}

"""
