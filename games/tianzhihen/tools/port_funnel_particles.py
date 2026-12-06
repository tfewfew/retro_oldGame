"""Use native map funnel emitters and links between their particles."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


FUNNEL_EMITTER_BINDINGS = {
    0xe0b58: ("FunnelHead", "swd_funnel_emitters", 0x40,
              (*((pool, SWD_GOT_BASE) for pool in (0xc2e3c, 0xc80fc, 0xceab8)), (0xcd828, 0xcd7fe))),
}


def port_funnel_simulator(source):
    save = "memcpy(sp + 0x3cu, &cursor, sizeof(cursor));"
    source = replace_instructions(source, {
        **dict.fromkeys((0xc7eaa, 0xc7eac, 0xc7eb2, 0xc7eb6, 0xc7eba, 0xc7ebe, 0xc7ed0, 0xc7ed6,
                         0xc7ed8, 0xc7eda, 0xc7edc, 0xc7ef2, 0xc7f3c, 0xc7f42, 0xc7f46,
                         0xc800a, 0xc800c, 0xc800e, 0xc8012, 0xc801e, 0xc8022, 0xc8024, 0xc8026,
                         0xc8028, 0xc802a, 0xc802c, 0xc8030, 0xc8032, 0xc8034, 0xc8036,
                         0xc8068, 0xc806c, 0xc806e, 0xc807e, 0xc8084, 0xc8086, 0xc8088, 0xc808a,
                         0xc808e, 0xc8094, 0xc8098, 0xc809a, 0xc809e), ""),
        0xc7e48: "sp -= 0x3cu + sizeof(cursor);\n" + save,
        0xc7e60: "sp += 0x3cu + sizeof(cursor);",
        0xc7eb8: "cursor.emitter = swd_funnel_emitters;",
        0xc7ec2: "r3 = (uint32_t)(int32_t)cursor.emitter->actor_id;",
        0xc7ec8: save,
        0xc7ed2: "++cursor.emitter;",
        0xc7ede: "if (cursor.emitter != swd_funnel_emitters + SWD_FUNNEL_EMITTER_COUNT) { RC_TICK(); goto L_c7ec2; }",
        0xc7f02: "cursor.emitter->x = (int16_t)r2;",
        0xc7f06: "cursor.emitter->y = (int16_t)r3;",
        0xc7f0a: "r3 = cursor.emitter->spawn_flags;",
        0xc7f12: "cursor.emitter->spawn_flags = (uint16_t)r3;",
        0xc7f1e: "if (fc && !fz) { r3 = cursor.emitter->spawn_flags; }",
        0xc7f26: "if (fc && !fz) { cursor.emitter->spawn_flags = (uint16_t)r3; }",
        0xc7f2a: "r3 = (uint32_t)(int32_t)cursor.emitter->elapsed_frames;",
        0xc7f32: "r3 = cursor.emitter->spawn_flags;",
        0xc7f3e: "cursor.link = &cursor.emitter->particles;\ncursor.particle = *cursor.link;",
        0xc7f44: "if (!cursor.particle) { RC_TICK(); goto L_c7ed0; }",
        0xc7f4c: save + "\nr0 = 0x3e8u;",
        0xc7f58: "r3 = (uint16_t)cursor.particle->y;",
        0xc7f5a: "r2 = (uint16_t)cursor.particle->dy;",
        0xc7f5c: "r14 = (uint16_t)cursor.particle->dx;",
        0xc7f62: "r3 = (uint16_t)cursor.particle->frames_left;",
        0xc7f64: "r1 = (uint16_t)cursor.particle->x_fixed;",
        0xc7f6c: "cursor.particle->y = (int16_t)r2;",
        0xc7f7e: "cursor.particle->x_fixed = (int16_t)r1;",
        0xc7f8c: "if (!fz && fn == fv) { cursor.particle->frames_left = (int16_t)r3; }",
        0xc8006: "cursor.link = &cursor.particle->next;",
        0xc8008: "cursor.particle = *cursor.link;",
        0xc8010: "if (cursor.particle) { RC_TICK(); goto L_c7f4c; }",
        0xc801a: "if (!cursor.particle->next) goto L_c8068;",
        0xc801c: "",
        0xc8038: "{\n"
                 "  SwdFunnelParticle* successor = cursor.particle->next;\n"
                 "  *cursor.particle = *successor;\n"
                 "  swd_heap_release(successor);\n"
                 "}",
        0xc8074: "*cursor.link = NULL;",
        0xc8078: "swd_heap_release(cursor.particle);\ncursor.particle = NULL; r0 = 0;",
        0xc8080: "cursor.particle = swd_allocate_zeroed_buffer(sizeof(*cursor.particle));\n"
                 "cursor.particle->next = cursor.emitter->particles;\n"
                 "cursor.emitter->particles = cursor.particle;\n" + save,
        0xc80a2: "cursor.particle->y = cursor.emitter->y;",
        0xc80a4: "r8 = (uint32_t)(int32_t)cursor.emitter->x;",
        0xc80b8: "cursor.particle->x_fixed = (int16_t)r2;",
        0xc80ca: "cursor.particle->frames_left = (int16_t)r0;",
        0xc80d4: "cursor.particle->dx = (int16_t)r0;",
        0xc80de: "cursor.particle->dy = (int16_t)r0;",
        0xc80ea: "cursor.particle->frames_left = (int16_t)r0;",
    })
    entry = "  if (rc_entry_offset(s, B) != 0xc7e40u) switch (rc_entry_offset(s, B)) {"
    return source.replace(entry, "  struct {\n"
                          "    SwdFunnelEmitter* emitter;\n"
                          "    SwdFunnelParticle* particle;\n"
                          "    SwdFunnelParticle** link;\n"
                          "  } cursor = {0};\n"
                          "  if (rc_entry_offset(s, B) != 0xc7e40u)\n"
                          "    memcpy(&cursor, sp + 0x3cu, sizeof(cursor));\n" + entry, 1)


def port_funnel_particles(lifted, module, got):
    regions = menu_array_regions(module, got, FUNNEL_EMITTER_BINDINGS)
    path = lifted / "swd_funcs_027.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xc26d4, 0xc26d8, 0xc26e0, 0xc26e2, 0xc26e4, 0xc26e6, 0xc26e8, 0xc26ea,
                         0xc26ec, 0xc26ee, 0xc26f0, 0xc26f2, 0xc26f4, 0xc26f8, 0xc26fa, 0xc26fc,
                         0xc26fe, 0xc2700, 0xc2702, 0xc2704, 0xc2706, 0xc2708, 0xc270a, 0xc270c,
                         0xc2710, 0xc2712, 0xc2714, 0xc2716, 0xc2718, 0xc271a, 0xc271c, 0xc271e,
                         0xc2720, 0xc2722, 0xc2724, 0xc2728, 0xc272c, 0xc272e, 0xc2730, 0xc2734,
                         0xc2736, 0xc2738, 0xc273a, 0xc273c, 0xc273e, 0xc2740, 0xc2742), ""),
        0xc26dc: "{\n"
                 "  const SwdMapRole* role = swd_map_role_from_original_address(B, r5);\n"
                 "  const int16_t actor = (int16_t)role->actor_id;\n"
                 "  const int16_t x = (int16_t)role->position.x;\n"
                 "  const int16_t y = (int16_t)role->position.y;\n"
                 "  for (unsigned index = 0; index < SWD_FUNNEL_EMITTER_COUNT; ++index) {\n"
                 "    SwdFunnelEmitter* emitter = &swd_funnel_emitters[index];\n"
                 "    if (emitter->actor_id == 0) { swd_set_funnel_emitter(emitter, actor, x, y); }\n"
                 "  }\n"
                 "  r9 = SWD_FUNNEL_EMITTER_COUNT;\n"
                 "}",
    })
    for label in ("c26f4", "c270c", "c2724"):
        source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    write_changed(path, port_funnel_simulator(path.read_text(encoding="utf-8")).encode("utf-8"))

    path = lifted / "swd_funcs_030.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xcd7f6, 0xcd7f8, 0xcd7fa, 0xcd7fc, 0xcd7fe, 0xcd800, 0xcd802, 0xcd804,
                         0xcd806, 0xcd808, 0xcd80c, 0xcd80e, 0xcd810, 0xcd812, 0xcd814, 0xcd816,
                         0xcd818, 0xcd81a, 0xcd81c, 0xcd81e, 0xce5ee, 0xce602, 0xce610, 0xce618,
                         0xce61a, 0xce61e, 0xce620, 0xce624), ""),
        0xcd7f4: "swd_clear_funnel_emitters();",
        0xcd822: "r0 = 0; EXIT(r14);",
        0xce604: "swd_set_funnel_emitter(&swd_funnel_emitters[r12], (int16_t)r14, (int16_t)r0, (int16_t)r1);",
    })
    for label in ("cd7fe", "cd804", "cd80c", "cd812"):
        source = source.replace(f"L_{label}: RC_BLOCK(0x{label}u);\n", "", 1)
    write_changed(path, source.encode("utf-8"))
    return regions
