"""Retire routines and data replaced by the native Android game code."""
import re

from bind_imports import clear_image_slots
from source_inputs import write_changed


# The entry addresses still called by game logic now resolve to ARM64 code
# in the game sources. Their old resume points cannot be reached.
NATIVE_ENTRIES = {
    "swd": (
        0x2bbd4, 0x2bfa4, 0x2c194, 0x2c1f0, 0x2c24c, 0x2c264, 0x2c2c0,
        0x2e49c, 0x2e500, 0x2e580, 0x2e5e8, 0x2e60c, 0x2e61c, 0x4c7a8,
        0xd0b70, 0xd0d00, 0xd0ddc, 0xd0ed4, 0xd0f54, 0xd0ff4, 0xd10d0,
    ),
}

REMOVED_ENTRIES = {
    "swd": (
        0x2a624, 0x2a690, 0x2aaf8, 0x2aba0, 0x2ae40, 0x2ae58, 0x2ae7c, 0x2ae94, 0x2aea0,
        0x2b884, 0x2b8b8, 0x2b9c8, 0x2b9ec, 0x2ba10, 0x2ba34,
        0x2ba58, 0x2ba7c, 0x2baa0, 0x2bf18, 0x2c064, 0x2c080, 0x2c3c8,
        0x4b23c, 0x4b2a8, 0x4b2bc, 0x4b2cc, 0x4b2fc,
        0xd0410, 0xd0514, 0xd054c, 0xd080c, 0xd08e0, 0xd0998, 0xd1168,
    ),
}

RETIRED_IMPORTS = {
    ("swd", 0xe0cec): "SDL_Android_Init",
    ("swd", 0xe0d10): "Android_JNI_GetEnv",
    ("swd", 0xe0e88): "SDL_FreeRW",
    ("swd", 0xe0ec0): "SDL_AllocRW",
    ("swd", 0xe0fa0): "Android_JNI_FileOpen",
    ("swd", 0xe0fa8): "Android_JNI_FileRead",
    ("swd", 0xe0fb4): "Android_JNI_FileSeek",
    ("swd", 0xe0fbc): "Android_JNI_FileClose",
    ("swd", 0xe0fc0): "Android_JNI_FileSize",
}

RETIRED_DATA = {"APKXs", "seed", "r250_buffer", "r250_index"}
RETIRED_DATA_WORDS = {
    ("swd", offset) for offset in (
        0xdf4b4, 0xdf4b8, 0xdf4bc, 0xdf894, 0xe0c5c, 0xe0c64, *range(0xe1148, 0xe1534, 4)
    )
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
    if module == "swd" and address == 0x2b784:
        # This initializer also constructs FileIO and clears the printf buffer.
        # Remove only the APKXs tree construction and destructor registration.
        start = source.index("  /*2b7a6*/")
        end = source.index("  /*2b7c0*/", start)
        return (source[:start] + source[end:]).replace("    case 0x2b7c0u: goto L_2b7c0;\n", "")
    if module == "swd" and address == 0x4d5e4:
        # Mix_OpenAudio gets scalar arguments. This SDL_AudioSpec callback
        # was written by the constructor but never registered or read.
        return re.sub(r"^  /\*(?:4d628|4d634|4d636|4d658)\*/[^\n]*\n", "", source, flags=re.M)
    if module == "swd" and address == 0x2b814:
        # The failure call throws. The following bytes are the literal pool.
        start = source.index("L_2b866: RC_BLOCK(0x2b866u);")
        end = source.index("L_exit:", start)
        source = source[:start] + "  rc_bad_entry(s);\n  return;\n" + source[end:]
        source = source.replace("    case 0x2b866u: goto L_2b866;\n", "")
    return source


def port_android(lifted, image_path):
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
            offset, owner = match.groups()
            address = int(owner, 16)
            if address in removed:
                return ""
            if address in native and int(offset, 16) != address | 1:
                return ""
            if module == "swd" and int(offset, 16) in (0x2b7c1, 0x2b867):
                return ""
            return match[0]

        updated = re.sub(rf'^  \{{0x([0-9a-f]+)u, {module}_f_([0-9a-f]+), (?:"[^"]+"|0)\}},\n',
                         entry, source, flags=re.M)
        write_changed(table, updated.encode("utf-8"))

        declarations = lifted / f"{module}_decls.h"
        source = declarations.read_text(encoding="utf-8")
        for address in removed:
            source = source.replace(f"void {module}_f_{address:08x}(rc_state *s);\n", "")
        write_changed(declarations, source.encode("utf-8"))

    clear_image_slots(image_path, set(RETIRED_IMPORTS) | RETIRED_DATA_WORDS)
    source = image_path.read_text(encoding="utf-8")
    for (_, offset), symbol in RETIRED_IMPORTS.items():
        row = f'    {{{offset:#x}, 0x0, "{symbol}", false}},\n'
        if row not in source:
            raise ValueError(f"Missing retired import {symbol}")
        source = source.replace(row, "")
    start = source.index("constexpr StaticExport swd_exports[]")
    end = source.index("\n};", start)
    def export(match):
        name, address, function = match.groups()
        if function == "true":
            removed = ((int(address, 16) - 0x6500000) & ~1) in REMOVED_ENTRIES["swd"]
        else:
            removed = name in RETIRED_DATA
        return "" if removed else match[0]

    exports = re.sub(r'^    \{"([^"]+)", (0x[0-9a-f]+), (true|false)\},\n',
                     export, source[start:end], flags=re.M)
    source = source[:start] + exports + source[end:]
    write_changed(image_path, source.encode("utf-8"))
