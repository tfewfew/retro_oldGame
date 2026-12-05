"""Keep the TSW loader calls resumable while the cache lives in native code."""

NATIVE_ANIMATION_ENTRIES = (0x505b8, 0x505c8, 0x508cc, 0x50ab8)
RETIRED_ANIMATION_ENTRIES = (0x5075c, 0x50848, 0x508e4)
RETIRED_ANIMATION_GLOBALS = ("MAX_MEMORY", "pMemLink", "MemHost", "HostNum", "All_Memory_tsw", "f_ptr")
RETIRED_ANIMATION_SLOTS = (0xdf8c4, 0xdf8d8, 0xdf8dc, 0xdf8e0, 0xdf8e4, 0xdf8e8)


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
