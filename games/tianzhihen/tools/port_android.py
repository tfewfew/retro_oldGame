"""Retire the original JNI routines after applying the lifted source fixes."""
import re

from bind_imports import clear_image_slots
from source_inputs import write_changed


# The entry addresses still called by game logic now resolve to ARM64 code
# in swd_android.cpp. Their old resume points cannot be reached.
NATIVE_ENTRIES = {
    "sdl": (
        0x2c9cc, 0x2ca48, 0x2ca64, 0x2d0b8, 0x2d270, 0x2d3ac, 0x2d3b8, 0x2d40c,
        0x2d43c, 0x2d4c8, 0x2d638, 0x2d640, 0x2d8dc, 0x2d9f8, 0x2dac0, 0x2dc04,
        0x2dca8, 0x2dfe4, 0x2e09c, 0x2e0b8, 0x2e128, 0x2e188, 0x2e404, 0x2e538, 0x2e624,
    ),
    "swd": (0x2bbd4, 0x2bfa4, 0x2c194, 0x2c1f0, 0x2c24c, 0x2c264, 0x2c2c0),
}

REMOVED_ENTRIES = {
    "sdl": (
        0xf3b0, 0x2c6ac, 0x2c6b8, 0x2c6c0, 0x2c6c8, 0x2c6d4, 0x2c6e0, 0x2c734,
        0x2c73c, 0x2c778, 0x2c788, 0x2c790, 0x2c798, 0x2c79c, 0x2c7d4, 0x2c7dc,
        0x2c814, 0x2c880, 0x2c8ec, 0x2c914, 0x2c99c, 0x2ca04, 0x2cac4, 0x2cbc8,
        0x2cc9c, 0x2d120, 0x2e3c0, 0x2e3c4,
    ),
    "swd": (
        0x2a624, 0x2a690, 0x2b884, 0x2b8b8, 0x2b9c8, 0x2b9ec, 0x2ba10, 0x2ba34,
        0x2ba58, 0x2ba7c, 0x2baa0, 0x2bf18, 0x2c064, 0x2c080, 0x2c3c8,
    ),
}

RETIRED_IMPORTS = {
    ("sdl", 0xb7e3c): "ANativeWindow_fromSurface",
    ("swd", 0xe0cec): "SDL_Android_Init",
    ("swd", 0xe0d10): "Android_JNI_GetEnv",
}

# These were already disabled in the Java application.
DISABLED_CALLBACKS = {0x2bf30: "  s->r[0] = 0;\n", 0x2c09c: "", 0x2c0b4: ""}

FUNCTION = re.compile(r"^/\* [^\n]* \*/\nvoid (\w+)_f_([0-9a-f]{8})\(rc_state \*s\) \{\n.*?^\}\n\n", re.S | re.M)


def prune_body(source, module, address):
    if address in (*NATIVE_ENTRIES[module], *REMOVED_ENTRIES[module]):
        return ""
    if module == "swd" and address in DISABLED_CALLBACKS:
        start = source[:source.index("{\n") + 2]
        return start + DISABLED_CALLBACKS[address] + "  rc_set_pc(s, s->r[14]);\n}\n\n"
    if module == "swd" and address == 0x2b814:
        # The failure call throws. The following bytes are the literal pool.
        start = source.index("L_2b866: RC_BLOCK(0x2b866u);")
        end = source.index("L_exit:", start)
        source = source[:start] + "  rc_bad_entry(s);\n  return;\n" + source[end:]
        source = source.replace("    case 0x2b866u: goto L_2b866;\n", "")
    return source


def port_android(lifted, image_path):
    removed_exports = set()
    for module in NATIVE_ENTRIES:
        removed = REMOVED_ENTRIES[module]
        native = NATIVE_ENTRIES[module]
        if module == "swd":
            native += tuple(DISABLED_CALLBACKS)
        for path in sorted(lifted.glob(f"{module}_funcs_*.c")):
            source = path.read_text(encoding="utf-8")
            updated = FUNCTION.sub(lambda m: prune_body(m[0], m[1], int(m[2], 16)), source)
            updated = updated.replace("extern uint32_t swd_android_jni_env(void);\n\n", "")
            if updated != source:
                write_changed(path, updated.encode("utf-8"))

        table = lifted / f"{module}_table.c"
        source = table.read_text(encoding="utf-8")

        def entry(match):
            offset, owner, symbol = match.groups()
            address = int(owner, 16)
            if address in removed:
                if symbol and not symbol.endswith("@plt"):
                    removed_exports.add(symbol)
                return ""
            if address in native and int(offset, 16) != address | 1:
                return ""
            if module == "swd" and int(offset, 16) == 0x2b867:
                return ""
            return match[0]

        updated = re.sub(rf'^  \{{0x([0-9a-f]+)u, {module}_f_([0-9a-f]+), (?:"([^"]+)"|0)\}},\n',
                         entry, source, flags=re.M)
        write_changed(table, updated.encode("utf-8"))

        declarations = lifted / f"{module}_decls.h"
        source = declarations.read_text(encoding="utf-8")
        for address in removed:
            source = source.replace(f"void {module}_f_{address:08x}(rc_state *s);\n", "")
        write_changed(declarations, source.encode("utf-8"))

    clear_image_slots(image_path, RETIRED_IMPORTS)
    source = image_path.read_text(encoding="utf-8")
    for (_, offset), symbol in RETIRED_IMPORTS.items():
        row = f'    {{{offset:#x}, 0x0, "{symbol}", false}},\n'
        if row not in source:
            raise ValueError(f"Missing retired import {symbol}")
        source = source.replace(row, "")
    source = re.sub(r'^    \{"([^"]+)", 0x[0-9a-f]+, true\},\n',
                    lambda m: "" if m[1] in removed_exports else m[0], source, flags=re.M)
    write_changed(image_path, source.encode("utf-8"))
