"""Use native SDL objects in the title, game loop and player input."""
import re


def replace_instructions(source, changes):
    for address, replacement in changes.items():
        line = rf"^  /\*{address:x}\*/[^\n]*\n"
        code = replacement.replace("\n", "\n  ")
        code = f"  /*{address:x}*/ {code}\n" if code else ""
        source, count = re.subn(line, lambda _: code, source, flags=re.M)
        if count != 1:
            raise ValueError(f"Expected one input instruction at {address:#x}, found {count}")
    return source


POLL_TITLE = {
    0xb9eac: "",
    0xb9ed6: "",
    0xb9ed8: "r0 = swd_poll_game_event();",
    0xb9ede: "r3 = event->type;",
    0xb9f22: "r1 = (uint32_t)event->motion.x;",
    0xb9f24: "r2 = (uint32_t)event->motion.y;",
    0xb9f2c: "",
    0xb9f2e: "r0 = swd_poll_game_event();",
    0xb9f82: "switch (swd_root_menu_key(event->key.keysym.scancode, event->key.repeat)) {\n"
    "case SWD_ROOT_LOAD_GAME: r8 = 0u; goto L_ba0d6;\n"
    "case SWD_ROOT_NEW_GAME: ST32(r13 + 0xcu, 0u); goto L_ba100;\n"
             "}\nr3 = (uint32_t)event->key.keysym.scancode;",
    **{pc: "r1 = event->button.button;"
       for pc in (0xb9fcc, 0xb9ff4, 0xba07a, 0xba09e, 0xba0ba, 0xba0d0)},
}

POLL_GAME = {
    # The original purchase timer has no consumer in the source build.
    0x529ac: "",
    0x529b4: "",
    0x529b6: "",
    0x5296a: "",
    0x529d8: "",
    0x529da: "r0 = swd_poll_game_event();",
    0x529e6: "",
    0x529ea: "r0 = LD32(r6);",
    0x529ec: "r0 = swd_handle_common_event(event, (LD32((r0 + 4u)) & 8u) != 0);",
    0x529f8: "r3 = event->type;",
    0x52a20: "r3 = (uint32_t)event->key.keysym.scancode;",
    0x52a4e: """r2 = event->type;
int menu_key = (r2 == SDL_KEYDOWN || r2 == SDL_KEYUP) && swd_consume_navigation_key(
    event->key.keysym.scancode, r2 == SDL_KEYDOWN, event->key.repeat);
if (menu_key) { RC_TICK(); goto L_529d8; }""",
    0x52a6c: "r7 = (uint32_t)event->key.keysym.scancode;",
    0x52a8e: "",
    0x52a94: "r0 = swd_poll_game_event();",
    0x52b56: "r3 = event->window.event;",
    0x52c68: "",
    0x52c6e: "r0 = (uint32_t)SDL_GetNumTouchFingers(event->tfinger.touchId);",
    0x52c82: "",
    0x52c84: "",
    0x52c88: "",
    0x52c8c: "",
    0x52c90: "",
    0x52c92: "",
    0x52c96: "const SDL_Finger* second_finger = SDL_GetTouchFinger(event->tfinger.touchId, 1);",
    0x52c98: "if (!second_finger || !(second_finger->pressure > 0.0f)) { RC_TICK(); goto L_529d8; }",
    0x52c9c: "",
    0x52ca0: "",
    0x52ca4: "",
    0x52ca8: "",
    0x52cbe: "r12 = (uint32_t)event->key.keysym.scancode;",
    0x52d12: "r1 = (uint32_t)event->motion.x;",
    0x52d14: "r2 = (uint32_t)event->motion.y;",
    0x52e24: "",
    0x52e26: "",
    0x52e2a: "",
    0x52e2e: "const SDL_Finger* first_finger = SDL_GetTouchFinger(event->tfinger.touchId, (int32_t)r3);",
    0x52e30: "if (!first_finger || !(first_finger->pressure > 0.0f)) { RC_TICK(); goto L_529d8; }",
    0x52e34: "",
    0x52e38: "",
    0x52e3c: "",
    0x52e40: "",
    0x52e9c: "",
}

PLAYER_EVENT = {
    0x53a5a: "",
    0x53a84: "r3 = event->key.keysym.mod;",
    0x53a98: "r3 = event->type;",
    0x53b1a: "r3 = (uint32_t)event->key.keysym.sym;",
}

KEYBOARD_STATE = {
    0x4b13a: "",
    0x4b13c: "int key_count;\nconst Uint8* keys = SDL_GetKeyboardState(&key_count);",
    0x4b140: "r0 = r4 < (uint32_t)key_count ? keys[r4] : 0;",
}

MAIN_MENU_KEYS = {
    0x9f588: """int key = swd_take_main_menu_key();
if (key) {
  // Use the tab handlers at level 1 and the current panel's handlers below it.
  const rc_func* callback;
  switch (key) {
    case SWD_MENU_LEFT: callback = swd_fcs_Level == 1u ? &swd_menu_mainArrowLeft : swd_fArrowLeft; break;
    case SWD_MENU_RIGHT: callback = swd_fcs_Level == 1u ? &swd_menu_mainArrowRight : swd_fArrowRight; break;
    case SWD_MENU_UP: callback = swd_fArrowUp; break;
    case SWD_MENU_DOWN: callback = swd_fcs_Level == 1u ? &swd_menu_mainExecute : swd_fArrowDown; break;
    case SWD_MENU_CONFIRM: callback = swd_fcs_Level == 1u ? &swd_menu_mainExecute : swd_fExecute; break;
    case SWD_MENU_CANCEL: callback = swd_fCancel; break;
    default: callback = 0; break;
  }
  if (callback) {
    if ((key == SWD_MENU_UP || key == SWD_MENU_DOWN) && swd_fcs_Level != 1u) {
      swd_input_device->keys[15].event_flags |= 1u;
    }
    r4 = LD32(r13);
    r5 = LD32(r13 + 4u);
    r6 = LD32(r13 + 8u);
    r14 = LD32(r13 + 12u);
    r13 += 16u;
    RC_SYNC_OUT();
    rc_jump_offset(s, B + callback->addr);
    callback->fn(s);
    return;
  }
}
r3 = 0xffffebb8u;""",
}

# Direct C calls resume in their own stack frame. These ARM continuations
# are no longer dispatch targets.
EVENT_RESUME_POINTS = {
    0x4b120: (0x4b141,),
    0x52960: (0x529df, 0x529f1, 0x52a99, 0x52c73, 0x52c8d, 0x52c97, 0x52e2f),
    0xb9e94: (0xb9edd, 0xb9f33),
}


def port_event_source(source, offset):
    if offset in (0x52960, 0x53a50, 0xb9e94):
        source = source.replace("  RC_TICK();\n",
                                "  RC_TICK();\n  const SDL_Event* event = swd_current_event();\n", 1)
    changes = {0x52960: POLL_GAME, 0x53a50: PLAYER_EVENT, 0xb9e94: POLL_TITLE, 0x9f570: MAIN_MENU_KEYS,
               0x4b120: KEYBOARD_STATE, 0xd1428: {0xd142c: "", 0xd1600: ""}}
    if offset not in changes:
        return source
    source = replace_instructions(source, changes[offset])
    for resume in EVENT_RESUME_POINTS.get(offset, ()):
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    # GetKey has no remaining resumable calls and its locals now stay live.
    if offset == 0x4b120:
        source = source.replace("  if (s->r[15] != B + 0x4b120u) switch (s->r[15] - B) {\n"
                                "    default: rc_bad_entry(s); return;\n  }\n", "")
    return source
