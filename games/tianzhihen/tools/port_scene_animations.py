"""Use native scene objects for the GIG and the animating scene object."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


SCENE_ANIMATION_OBJECTS = {
    0xe040c: ("g_GIG", "swd_gig", {0x9c930: 0x9c914, 0x9c9b0: 0x9c962,
                                 0x9cab0: 0x9c9bc, 0x9caf0: 0x9cabc}),
    0xe0410: ("obj_01", "swd_scene_object", {0x9cb1c: 0x9cb00, 0x9cb78: 0x9cb44,
                                          0x9cc1c: 0x9cb90, 0x9cce4: 0x9cc2a}),
}
ACTOR_GLOBALS = {
    0xe03f8: ("gig_act", "swd_gig_animation", 4,
              {0x9c790: 0x9c726, 0x9c7b8: 0x9c7a8, 0x9c908: 0x9c8e0}),
    0xdf858: ("actBinkOverlap", "swd_video_overlap", 0x98,
              {0x49d28: 0x49caa, 0x49d78: 0x49d66}),
}

RIVER_ANIMATION_BINDINGS = {
    0xe041c: ("actSurface", "swd_river_animation.surface", ((0x9e130, 0x9e0d0), (0x9e99c, SWD_GOT_BASE))),
    0xe0420: ("screen_view_top", "swd_river_animation.view_top",
              ((0x9e2c4, 0x9e15e), (0x9e700, 0x9e6f0), (0x9e9a8, SWD_GOT_BASE), (0x9ec00, SWD_GOT_BASE))),
    0xe0428: ("actDest", "swd_river_animation.destination", ((0x9e9a0, SWD_GOT_BASE),)),
}


def port_river_animation(lifted, module, got):
    regions = set()
    for slot, (symbol, _, pools) in RIVER_ANIMATION_BINDINGS.items():
        record = got[slot]
        aliases = {address for address in module.initial
                   if read_word(module.initial, address, 4) == module.base + record.target}
        if record.symbol != symbol or record.size != 4 or aliases != {slot} or read_word(module.initial, record.target, 4):
            raise ValueError(f"Unexpected river animation storage for {symbol}")
        regions.update(((slot, 4), (record.target, 4)))
        for pool, base in pools:
            if read_word(module.initial, pool, 4) != (slot - base) & 0xffffffff:
                raise ValueError(f"Unexpected river animation address at {pool:#x}")
            regions.add((pool, 4))

    edits = {
        **dict.fromkeys((0x9e0c6, 0x9e0cc, 0x9e0ce, 0x9e0d6, 0x9e14c, 0x9e15a, 0x9e15c,
                         0x9e6e6, 0x9e6ec, 0x9e6ee, 0x9e758, 0x9e766, 0x9e774, 0x9e776, 0x9e798,
                         0x9e7a4, 0x9e7ac, 0x9e7b8, 0x9e7c0, 0x9e7cc, 0x9e974, 0x9e978,
                         0x9eaee, 0x9eaf2, 0x9eb86, 0x9eb88, 0x9eb92, 0x9ebb6), ""),
        0x9e0d0: "r0 = swd_game_offset(swd_river_animation.surface);",
        0x9e0d8: "r0 = swd_river_animation.surface->frame_file_id;",
        0x9e0dc: "r1 = swd_river_animation.surface->frame_id;",
        **dict.fromkeys((0x9e1ae, 0x9e206, 0x9e254, 0x9eaf8, 0x9ebbc), "r0 = swd_river_animation.view_top;"),
        0x9e28a: "r1 = swd_river_animation.view_top;",
        0x9e6f8: "swd_river_animation.view_top = r2;",
        0x9e76a: "r0 = swd_river_animation.surface != NULL;",
        0x9e770: "r14 = B + 0x9e775u; swd_heap_release(swd_river_animation.surface); r0 = 0;",
        0x9e77a: "r0 = swd_river_animation.destination != NULL;",
        0x9e780: "r14 = B + 0x9e785u; swd_heap_release(swd_river_animation.destination); r0 = 0;",
        0x9e784: "{ uint32_t r_ = sizeof(SwdActData); NZ(r_); r0 = r_; }",
        0x9e788: "r14 = B + 0x9e78du; swd_river_animation.surface = swd_allocate_zeroed_buffer((int32_t)r0); "
                 "r0 = swd_game_offset(swd_river_animation.surface);",
        0x9e7a2: "{ uint32_t r_ = sizeof(SwdActData); NZ(r_); r0 = r_; }",
        0x9e7aa: "swd_river_animation.surface->file_id = r1;",
        0x9e7b0: "swd_river_animation.surface->action_id = r2;",
        0x9e7b2: "swd_river_animation.surface->sequence_id = r7;",
        0x9e7b4: "r14 = B + 0x9e7b9u; swd_river_animation.destination = swd_allocate_zeroed_buffer((int32_t)r0); "
                 "r0 = swd_game_offset(swd_river_animation.destination);",
        0x9e7ca: "swd_river_animation.destination->file_id = r1;",
        0x9e7d4: "swd_river_animation.destination->action_id = r2;",
        0x9e7d6: "swd_river_animation.destination->sequence_id = r7;",
        0x9e980: "swd_river_animation.view_top = r2;",
        0x9eb8a: "r2 = swd_river_animation.view_top;",
    }
    path = lifted / "swd_funcs_021.c"
    source = path.read_text(encoding="utf-8")
    include = '#include "swd_game_objects.h"\n'
    if include not in source:
        source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))
    return regions


def port_actor_globals(lifted, module, got):
    regions = set()
    for slot, (symbol, _, size, pools) in ACTOR_GLOBALS.items():
        record = got[slot]
        if (record.symbol != symbol or record.size != size
                or read_word(module.initial, record.target, size)):
            raise ValueError(f"Unexpected actor storage for {symbol}")
        regions.update(((slot, 4), (record.target, size)))
        for pool, base in pools.items():
            if read_word(module.initial, pool, 4) != slot - base:
                raise ValueError(f"Unexpected actor displacement at {pool:#x}")
            regions.add((pool, 4))

    edits = {
        "swd_funcs_005.c": {
            **dict.fromkeys((0x49ca4, 0x49ca6, 0x49ca8), ""),
            0x49caa: "r3 = swd_video_overlap ? swd_video_overlap->file_id : 0;",
            0x49cb2: "r0 = swd_game_offset(swd_video_overlap);",
            0x49cba: "r1 = swd_video_overlap->frame_id;",
            0x49cbe: "r0 = swd_video_overlap->frame_file_id;",
            0x49d10: "r2 = swd_video_overlap->file_id;",
            0x49d12: "r3 = swd_video_overlap->action_id;",
            0x49d14: "r4 = swd_video_overlap->sequence_id;",
            0x49d5e: "if (!swd_video_overlap) {\n"
                     "  swd_video_overlap = swd_try_zeroed_buffer(sizeof(*swd_video_overlap));\n"
                     "  if (!swd_video_overlap) { r0 = 0; EXIT(r14); }\n"
                     "}",
            0x49d62: "",
            0x49d64: "",
            0x49d66: "swd_video_overlap->file_id = r0;",
            0x49d6a: "swd_video_overlap->action_id = r1;",
        },
        "swd_funcs_020.c": {
            **dict.fromkeys((0x9c71a, 0x9c722, 0x9c724, 0x9c728, 0x9c73a,
                             0x9c77a, 0x9c77c, 0x9c77e, 0x9c780, 0x9c78a), ""),
            0x9c726: "r6 = swd_gig_animation != NULL;",
            0x9c732: "swd_gig_animation->file_id = r5;",
            0x9c74e: "swd_gig_animation->action_id = r7;",
            0x9c754: "swd_gig_animation->sequence_id = r1;",
            0x9c76c: "gig_animation_create_done: sp = sp + 0x8u;",
            0x9c772: "r0 = sizeof(*swd_gig_animation); NZ(r0);",
            0x9c776: "r14 = B + 0x9c77bu;\n"
                     "swd_gig_animation = swd_allocate_zeroed_buffer((int32_t)r0);\n"
                     "if (!swd_gig_animation) { r0 = 0; goto gig_animation_create_done; }",
            0x9c784: "r0 = swd_game_offset(swd_gig_animation);",
            **dict.fromkeys((0x9c7a2, 0x9c7a4, 0x9c7a6), ""),
            0x9c7a8: "r5 = swd_gig_animation != NULL;",
            0x9c7b0: "r14 = B + 0x9c7b5u; swd_heap_release(swd_gig_animation); r0 = 0;",
            0x9c7b4: "swd_gig_animation = NULL;",
            0x9c8d6: "",
            0x9c8dc: "",
            0x9c8de: "",
            0x9c8e8: "r0 = swd_game_offset(swd_gig_animation);",
        },
    }
    for name, changes in edits.items():
        path = lifted / name
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n',
                                    '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_scene_animations(lifted, module, got):
    regions = set()
    for slot, (symbol, _, pools) in SCENE_ANIMATION_OBJECTS.items():
        record = got[slot]
        if (record.symbol != symbol or record.size != 4
                or read_word(module.initial, record.target, record.size)):
            raise ValueError(f"Unexpected scene animation storage for {symbol}")
        regions.update(((slot, 4), (record.target, record.size)))
        for pool, base in pools.items():
            if read_word(module.initial, pool, 4) != slot - base:
                raise ValueError(f"Unexpected scene animation displacement at {pool:#x}")
            regions.add((pool, 4))

    edits = {
        # g_GIG owns an ACTDATA allocation.
        **dict.fromkeys((0x9c90e, 0x9c910, 0x9c912, 0x9c920, 0x9c92c), ""),
        0x9c914: "r3 = swd_gig != NULL;",
        0x9c918: "r0 = swd_gig->animation != NULL;",
        0x9c91c: "r14 = B + 0x9c921u; swd_heap_release(swd_gig->animation); r0 = 0;",
        0x9c922: "r14 = B + 0x9c927u; swd_heap_release(swd_gig); r0 = 0;",
        0x9c928: "swd_gig = NULL;",
        **dict.fromkeys((0x9c954, 0x9c956, 0x9c95e, 0x9c960, 0x9c96a, 0x9c96c,
                         0x9c96e, 0x9c970, 0x9c972, 0x9c98c, 0x9c98e, 0x9c990, 0x9c994, 0x9c996), ""),
        0x9c958: "r14 = B + 0x9c95du;\n"
                 "swd_gig = swd_try_zeroed_buffer(sizeof(*swd_gig));\n"
                 "if (!swd_gig) { r0 = 0; goto gig_create_done; }",
        0x9c976: "swd_gig->position.x = FS(14);",
        0x9c982: "swd_gig->position.y = FS(15);",
        0x9c986: "r14 = B + 0x9c98bu;\n"
                 "swd_gig->animation = swd_try_zeroed_buffer(sizeof(*swd_gig->animation));\n"
                 "if (!swd_gig->animation) {\n"
                 "  swd_heap_release(swd_gig);\n"
                 "  swd_gig = NULL;\n"
                 "  r0 = 0;\n"
                 "  goto gig_create_done;\n"
                 "}\n"
                 "r0 = swd_game_offset(swd_gig->animation);",
        0x9c992: "swd_gig->animation->file_id = r7;",
        0x9c998: "swd_gig->animation->action_id = r8;",
        0x9c99c: "swd_gig->damping = swd_float_from_word(r11);",
        0x9c9a0: "swd_gig->acceleration = swd_float_from_word(r10);",
        0x9c9a4: "swd_gig->activation_distance = swd_float_from_word(r9);",
        0x9c9a8: "swd_gig->movement_state = r1;",
        0x9c9aa: "gig_create_done: sp = sp + 0xcu;",
        # The movement state machine retains its original float operations.
        **dict.fromkeys((0x9c9b6, 0x9c9b8, 0x9c9ba, 0x9ca6c), ""),
        0x9c9bc: "if (!swd_gig) goto L_9ca34;",
        0x9c9be: "r2 = swd_gig->movement_state;",
        0x9c9ca: "SFS(13, swd_gig->position.x);",
        0x9c9ce: "SFS(10, swd_gig->acceleration);",
        0x9c9da: "SFS(15, swd_gig->velocity.x);",
        0x9c9de: "SFS(14, swd_gig->position.y);",
        0x9c9e2: "SFS(11, swd_gig->velocity.y);",
        0x9c9e6: "SFS(12, swd_gig->damping);",
        0x9c9fa: "swd_gig->velocity.x = FS(15);",
        0x9ca12: "swd_gig->velocity.y = FS(11);",
        0x9ca1a: "swd_gig->position.x = FS(15);",
        0x9ca2a: "swd_gig->position.y = FS(14);",
        0x9ca3a: "SFS(14, swd_gig->position.y);",
        0x9ca42: "SFS(15, swd_gig->position.x);",
        0x9ca6e: "SFS(14, swd_gig->activation_distance);",
        0x9ca80: "swd_gig->movement_state = r1;",
        0x9ca82: "swd_gig->settled_frames = r2;",
        0x9ca92: "r2 = swd_gig->settled_frames;",
        0x9ca96: "swd_gig->settled_frames = r2;",
        0x9ca9e: "if ((!fz && fn == fv)) { swd_gig->movement_state = r2; }",
        # The shared actor renderer still receives ACTDATA at its usual entry.
        0x9cab4: "if (!swd_gig) EXIT(r14);",
        **dict.fromkeys((0x9cab8, 0x9caba, 0x9cabe), ""),
        0x9cac0: "SFS(14, swd_gig->position.x);",
        0x9cac4: "SFS(15, swd_gig->position.y);",
        0x9cad0: "r0 = swd_game_offset(swd_gig->animation);",
        # obj_01 has a separate lifecycle and a different motion record.
        **dict.fromkeys((0x9cafa, 0x9cafc, 0x9cafe, 0x9cb0c, 0x9cb18), ""),
        0x9cb00: "r3 = swd_scene_object != NULL;",
        0x9cb04: "r0 = swd_scene_object->animation != NULL;",
        0x9cb08: "r14 = B + 0x9cb0du; swd_heap_release(swd_scene_object->animation); r0 = 0;",
        0x9cb0e: "r14 = B + 0x9cb13u; swd_heap_release(swd_scene_object); r0 = 0;",
        0x9cb14: "swd_scene_object = NULL;",
        **dict.fromkeys((0x9cb38, 0x9cb3a, 0x9cb40, 0x9cb42, 0x9cb44, 0x9cb46, 0x9cb48,
                         0x9cb52, 0x9cb54, 0x9cb56, 0x9cb5a, 0x9cb5c), ""),
        0x9cb3c: "r14 = B + 0x9cb41u;\n"
                 "swd_scene_object = swd_try_zeroed_buffer(sizeof(*swd_scene_object));\n"
                 "if (!swd_scene_object) { r0 = 0; goto scene_object_create_done; }",
        0x9cb4a: "r14 = B + 0x9cb4fu;\n"
                 "swd_scene_object->animation = swd_try_zeroed_buffer(sizeof(*swd_scene_object->animation));\n"
                 "if (!swd_scene_object->animation) {\n"
                 "  swd_heap_release(swd_scene_object);\n"
                 "  swd_scene_object = NULL;\n"
                 "  r0 = 0;\n"
                 "  goto scene_object_create_done;\n"
                 "}\n"
                 "r0 = swd_game_offset(swd_scene_object->animation);",
        0x9cb58: "swd_scene_object->animation->file_id = r6;",
        0x9cb5e: "swd_scene_object->animation->action_id = r7;",
        0x9cb60: "swd_scene_object->position.x = swd_float_from_word(r8);",
        0x9cb64: "swd_scene_object->position.y = swd_float_from_word(r9);",
        0x9cb68: "swd_scene_object->parameter_1 = swd_float_from_word(r11);",
        0x9cb6c: "swd_scene_object->parameter_2 = swd_float_from_word(r10);",
        0x9cb70: "swd_scene_object->fade_step = r2;\nscene_object_create_done:;",
        **dict.fromkeys((0x9cb86, 0x9cb8c, 0x9cb8e, 0x9cb90, 0x9cbc2), ""),
        0x9cb92: "if (!swd_scene_object) goto L_9cc06;",
        0x9cb94: "SFS(17, swd_scene_object->position.y);",
        0x9cb9c: "SFS(16, swd_scene_object->position.x);",
        0x9cbc4: "SFS(12, swd_scene_object->velocity.y);",
        0x9cbc8: "SFS(13, swd_scene_object->velocity.x);",
        0x9cbcc: "SFS(10, swd_scene_object->position.y);",
        0x9cbd0: "SFS(11, swd_scene_object->position.x);",
        0x9cbd4: "r1 = swd_scene_object->fade_step;",
        0x9cbd8: "swd_scene_object->velocity.x = 0.0f;",
        0x9cbda: "swd_scene_object->velocity.y = 0.0f;",
        0x9cbe4: "swd_scene_object->fade_step = r2;",
        0x9cbfe: "swd_scene_object->position.y = FS(12);",
        0x9cc02: "swd_scene_object->position.x = FS(13);",
        **dict.fromkeys((0x9cc24, 0x9cc26, 0x9cc28, 0x9cc2a, 0x9cc2c,
                         0x9cc38, 0x9cc3a, 0x9cc48, 0x9cc7c), ""),
        0x9cc2e: "if (!swd_scene_object) goto L_9ccd2;",
        0x9cc30: "r0 = swd_game_offset(swd_scene_object->animation);",
        0x9cc3c: "r1 = swd_scene_object->animation->frame_id;",
        0x9cc40: "r0 = swd_scene_object->animation->frame_file_id;",
        0x9cc4e: "r4 = swd_scene_object->fade_step;",
        0x9cc74: "SFS(8, swd_scene_object->position.x);",
        0x9cc78: "SFS(9, swd_scene_object->position.y);",
        0x9cc8e: "s->ext[11] = (uint32_t)swd_scene_object->animation->offset_x;",
        0x9cc92: "s->ext[13] = (uint32_t)swd_scene_object->animation->offset_y;",
    }
    path = lifted / "swd_funcs_020.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    write_changed(path, source.encode("utf-8"))
    return regions
