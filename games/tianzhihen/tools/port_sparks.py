"""Use native animation records and list links for battle sparks."""

from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


SPARK_SLOT = 0xe0180
SPARK_BINDING = "swd_spark_head"


def port_sparks(lifted, module, got):
    regions = retired_damage_regions(module, got, {
        SPARK_SLOT: ("SparkHead", SPARK_BINDING, 0xac, (0x6abac,)),
    })
    for pool, displacement in ((0x6aab4, SPARK_SLOT - 0x6aa6c),
                               (0x6aba8, SWD_GOT_BASE - 0x6aaca),
                               (0x6abd4, SPARK_SLOT - 0x6abc6)):
        if read_word(module.initial, pool, 4) != displacement:
            raise ValueError(f"Unexpected spark head displacement at {pool:#x}")
        regions.add((pool, 4))

    path = lifted / "swd_funcs_011.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0x6aa5e, 0x6aa68, 0x6aa6a, 0x6aa6c, 0x6aa72, 0x6aa74,
                         0x6aa76, 0x6aa78, 0x6aa7c, 0x6aac0, 0x6aac4, 0x6aac6,
                         0x6aac8, 0x6aacc, 0x6aace, 0x6ab52, 0x6ab54, 0x6ab62, 0x6ab72,
                         0x6abc0, 0x6abc2, 0x6abc4, 0x6abc8, 0x6abcc, 0x6abce), ""),
        0x6aa48: "sp -= 0xcu + sizeof(spark);",
        0x6aa4e: "r5 = LDS16(sp + 0x34u + sizeof(spark));",
        0x6aa58: "r10 = LDS16(sp + 0x30u + sizeof(spark));",
        0x6aa6e: "{\n"
                 "  SwdSpark* next = swd_allocate_zeroed_buffer(sizeof(*next));\n"
                 "  SwdSpark** link = spark ? &spark->next : &swd_spark_head;\n"
                 "  *link = next;\n"
                 "  spark = next;\n"
                 "  memcpy(sp + 0xcu, &spark, sizeof(spark));\n"
                 "}",
        0x6aa82: "spark->animation.file_id = r6;",
        0x6aa84: "spark->x = r3;",
        0x6aa88: "spark->animation.action_id = r7;",
        0x6aa8a: "spark->y = r9;",
        0x6aa8e: "spark->drift = (int16_t)r10;",
        0x6aa92: "spark->frames_left = (int16_t)r11;",
        0x6aaa8: "spark->drift_left = (int16_t)r0;",
        0x6aaae: "sp += 0xcu + sizeof(spark);",
        0x6aac2: "sp -= 0xcu + sizeof(cursor);",
        0x6aaca: "cursor.link = &swd_spark_head;\ncursor.spark = *cursor.link;",
        0x6aad0: "if (!cursor.spark) goto L_6ab66;",
        0x6aad2: "memcpy(sp + 0xcu, &cursor, sizeof(cursor));\n"
                 "r0 = swd_game_offset(&cursor.spark->animation);",
        0x6aadc: "r1 = cursor.spark->animation.frame_id;",
        0x6aae0: "r0 = cursor.spark->animation.frame_file_id;",
        0x6aae8: "r3 = (uint16_t)cursor.spark->frames_left;",
        0x6aafa: "r1 = ((const SwdAnimationFrame*)swd_game_pointer(m, r0))->image_offset;",
        0x6aafe: "if (!fz && fn == fv) { cursor.spark->frames_left = (int16_t)r3; }",
        0x6ab06: "r3 = (uint16_t)cursor.spark->drift;",
        0x6ab16: "if (!fz && fn == fv) { cursor.spark->drift = (int16_t)r3; }",
        0x6ab1c: "r3 = (uint32_t)(int32_t)cursor.spark->drift_left;",
        0x6ab22: "r3 = cursor.spark->x;",
        0x6ab2a: "r7 = cursor.spark->animation.draw_flags;",
        0x6ab2c: "r1 = (uint32_t)cursor.spark->animation.offset_x;",
        0x6ab2e: "r5 = cursor.spark->y;",
        0x6ab32: "cursor.spark->x = r14;",
        0x6ab36: "r3 = ((const SwdAnimationFrame*)swd_game_pointer(m, r0))->height;",
        0x6ab38: "r2 = ((const SwdAnimationFrame*)swd_game_pointer(m, r0))->width;",
        0x6ab4a: "r3 = (uint32_t)(int32_t)cursor.spark->fade;",
        0x6ab56: "*cursor.link = cursor.spark->next;",
        0x6ab5a: "r14 = B + 0x6ab5fu; swd_heap_release(cursor.spark); r0 = 0;",
        0x6ab5e: "cursor.spark = *cursor.link;",
        0x6ab64: "if (cursor.spark) { RC_TICK(); goto L_6aad2; }",
        0x6ab68: "sp += 0xcu + sizeof(cursor);",
        0x6ab6e: "cursor.link = &cursor.spark->next;",
        0x6ab70: "cursor.spark = *cursor.link;",
        0x6ab74: "if (cursor.spark) { RC_TICK(); goto L_6aad2; }",
        0x6ab78: "r3 = cursor.spark->x;",
        0x6ab82: "r2 = (uint16_t)cursor.spark->fade;",
        0x6ab94: "cursor.spark->fade = (int16_t)r2;",
        0x6abc6: "r0 = swd_spark_head == NULL;",
    })
    source = source.replace('#include "swd_decls.h"\n',
                            '#include "swd_decls.h"\n#include "swd_animation_cache.h"\n', 1)
    entry = "  if (rc_entry_offset(s, B) != 0x6aa44u) switch (rc_entry_offset(s, B)) {"
    source = source.replace(entry, "  SwdSpark* spark = NULL;\n"
                            "  if (rc_entry_offset(s, B) != 0x6aa44u)\n"
                            "    memcpy(&spark, sp + 0xcu, sizeof(spark));\n" + entry, 1)
    entry = "  if (rc_entry_offset(s, B) != 0x6aab8u) switch (rc_entry_offset(s, B)) {"
    source = source.replace(entry,
                            "  struct { SwdSpark* spark; SwdSpark** link; } cursor = {0};\n"
                            "  if (rc_entry_offset(s, B) != 0x6aab8u)\n"
                            "    memcpy(&cursor, sp + 0xcu, sizeof(cursor));\n" + entry, 1)
    source = source.replace("L_6aa72: RC_BLOCK(0x6aa72u);\n", "", 1)
    write_changed(path, source.encode("utf-8"))
    return regions
