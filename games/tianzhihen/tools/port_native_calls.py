"""Convert lifted data addresses at the call sites of native C interfaces."""
import re


# The markers select the named pointer arguments. Other arguments keep the
# width of the original protocol. A returned pointer is used as a game offset.
POINTER_RESULTS = {
    "heap_allocate", "heap_zero_allocate", "heap_resize", "allocate_or_throw",
    "try_allocate", "allocate_zeroed_buffer", "try_zeroed_buffer", "memory_move",
    "memory_fill", "memory_find", "text_find", "text_find_last", "text_find_string",
    "text_copy", "text_copy_count", "text_append", "text_duplicate",
    "effect_fly_rows", "effect_screen_rows",
}
POINTER_ARGS = {
    "heap_resize": "p", "heap_release": "p",
    "checksum_add_buffer": "-p",
    "memory_move": "pp", "memory_fill": "p", "memory_compare": "pp", "memory_find": "p",
    "text_length": "s", "text_compare": "ss", "text_compare_count": "ss",
    "text_compare_case": "ss", "text_find": "s", "text_find_last": "s", "text_find_string": "ss",
    "text_copy": "ws", "text_copy_count": "ws", "text_copy_bounded": "ws", "text_append": "ws",
    "text_duplicate": "s", "text_atoi": "s", "text_atol": "s", "text_strtol": "s", "text_strtod": "s",
    "format_string": "s", "format_into": "w", "format_output": "w", "log_popup": "sp",
    "math_frexp": "-p", "math_modf": "-p", "time_now": "p",
    "file_exists": "s", "file_last_modified": "s", "truncate_file": "s",
    "select_obb_entry": "ss", "copy_obb_entry": "w",
    "open_file": "s", "open_asset_stream": "s", "open_act_stream": "s",
    "load_menu_sound": "-s", "load_music_path": "s", "load_sound_memory": "p-",
    "video_open": "ps", "video_is_open": "p",
}
LITERAL = r'''"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*' '''.strip()
CALL = re.compile(rf'{LITERAL}|\bswd_({"|".join(sorted(POINTER_RESULTS | POINTER_ARGS.keys()))})\(')
ARG_TOKEN = re.compile(rf'{LITERAL}|[(),]')
CASTS = {"p": "", "s": "(const char*)", "w": "(char*)"}


def port_native_calls(source):
    for match in reversed(list(CALL.finditer(source))):
        name = match[1]
        if name is None:
            continue
        first = match.end()
        depth = 0
        args = []
        for token in ARG_TOKEN.finditer(source, first):
            char = token[0]
            if char == "(":
                depth += 1
            elif char == ")" and depth:
                depth -= 1
            elif depth == 0 and char in (",", ")"):
                args.append(source[first:token.start()].strip())
                first = token.end()
                if char == ")":
                    break
        else:
            raise ValueError(f"Unterminated call to swd_{name}")
        for index, kind in enumerate(POINTER_ARGS.get(name, "")):
            if kind != "-":
                args[index] = f"{CASTS[kind]}swd_game_pointer(m, {args[index]})"
        call = f"swd_{name}({', '.join(args)})"
        if name in POINTER_RESULTS:
            call = f"swd_game_offset({call})"
        source = source[:match.start()] + call + source[first:]
    return source
