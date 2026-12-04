"""Call native printf-family functions with the types at each pinned call site."""
import json
import re

from port_events import replace_instructions


STDIO_IMPORTS = {
    ("swd", 0xdf81c): "__sF",
    ("swd", 0xe0d3c): "printf",
    ("swd", 0xe0d08): "sprintf",
    ("swd", 0xe0db4): "fprintf",
    ("swd", 0xe0e90): "__android_log_vprint",
    ("swd", 0xe0f0c): "SDL_snprintf",
}
REMOVED_STDIO = {
    "swd": (0x2a678, 0x2a714, 0x2a87c, 0x2ab10, 0x2ac84, 0x2ee6c, 0x4b330, 0x4b35c),
}


def console(fd, format_string, *args):
    arguments = ", ".join([str(fd), json.dumps(format_string), *args])
    return f"r0 = (uint32_t)dprintf({arguments});"


def output(format_string, *args):
    arguments = ", ".join(["r0", json.dumps(format_string), *args])
    return f"r0 = (uint32_t)swd_format_output({arguments});"


def android_log(format_string, *args):
    arguments = ", ".join(["ANDROID_LOG_DEBUG", '"DebugLog"', format_string, *args])
    return f"__android_log_print({arguments}); r0 = 0;"


def log(format_string, *args):
    return android_log(json.dumps(format_string), *args)


def ints(start, count):
    return [f"(int32_t)LD32(r13 + {offset}u)" for offset in range(start, start + count * 4, 4)]


# DrawInfoText consumes text in its existing 256-byte local buffer. The
# callers format it before entry, while the arguments are still available
# with their individual types. Localized templates use the same arguments.
INFO_TEMPLATE = "swd_format_string(LD32(r13))"
INFO_CALLS = {
    0xc6328: (json.dumps("MAct[%4.1f/%4.1f] LTCor[%4d/%4d]"),
               "swd_double_from_words(LD32(r13 + 8u), LD32(r13 + 12u))",
               "swd_double_from_words(LD32(r13 + 16u), LD32(r13 + 20u))", *ints(24, 2)),
    0xc636a: (json.dumps("Mouse :OnMap[%4d/%4d] OnScr[%4d/%4d]"), *ints(4, 4)),
    0xc63c6: (json.dumps("FPS[%2d] FUsed(%d),kr.d[%1d] ,kr.p[%4d] _IPA[%4d]"), *ints(4, 5)),
    0xc63fc: (json.dumps("MapID[%d] MapCyc[%d] %d"), *ints(4, 3)),
    0xc6456: (json.dumps("ULck[%x] UIpt[%x] gTm[%d] Fsc[%d] ,BtlM[%d] ,BtnIp[%d]"),
              "(unsigned)LD32(r13 + 4u)", "(unsigned)LD32(r13 + 8u)", *ints(12, 4)),
    0xc6492: (json.dumps("T.Gd[%d] T.Tid[%d] dbg1[%d] dbg2[%d]"), *ints(4, 4)),
    0xc6530: (INFO_TEMPLATE, *ints(4, 5), "swd_format_string(LD32(r13 + 24u))",
              "swd_format_string(LD32(r13 + 28u))", "swd_format_string(LD32(r13 + 32u))"),
    0xc667a: (json.dumps("%s"), INFO_TEMPLATE),
    0xc66d8: (INFO_TEMPLATE, *ints(4, 6)),
    0xc6710: (json.dumps("[GUID %d] [Talk %d] [Path %d] [Argu %4x] [ArrIdx %d]"),
              *ints(4, 3), "(unsigned)LD32(r13 + 16u)", *ints(20, 1)),
    0xc67ee: (json.dumps("%s"), "swd_format_string(LD32(r13 + 4u))"),
    0xc6856: (INFO_TEMPLATE, *ints(4, 2), "swd_format_string(LD32(r13 + 12u))",
              *ints(16, 1), "swd_format_string(LD32(r13 + 20u))"),
    0xc689a: (INFO_TEMPLATE, *ints(4, 1)),
}


ASSERT_MESSAGE = "AssertMsg:id:%d - %s\r\n"
CALLS = {
    "swd": {
        0x2e32e: console(1, "\r\nERROR - divide by zero in azrmath:normalize_3"),
        0x30938: console(1, "StringDB.txt repet ID:%d in line:%d", "(int32_t)r1", "(int32_t)r2"),
        0x4e290: console(1, "Window requested size %dx%d, got %dx%d\n",
                        "(int32_t)r1", "(int32_t)r2", "(int32_t)r3", "(int32_t)LD32(r13)"),
        0x4b740: log("Unable to set color key.\r\n"),
        0x4b75e: log("Unable to create surface: %s.\r\n", "SDL_GetError()"),
        0x4c86c: log("SDL_SS2D_LoadImage : Unable to load image file: %s\r\n%s\r\n",
                     "swd_format_string(r2)", "SDL_GetError()"),
        0x2ed4c: 'SDL_LogError((int32_t)r0, "MapViewOfFile error"); r0 = 0;',
        0x49676: 'SDL_LogError((int32_t)r0, "show_font error :%s", swd_format_string(r2)); r0 = 0;',
        0x4e176: log("No built-in video drivers\n"),
        0x4e210: 'r0 = (uint32_t)swd_format_into(r0, 1024, "%s %d", swd_format_string(r3), (int32_t)LD32(r13));',
        0x4e348: log("Couldn't initialize video driver: %s\n", "SDL_GetError()"),
        0x4e386: log("Current renderer:\n"),
        0x4e3ec: log("Video driver: %s\n", "swd_display_text(SDL_GetCurrentVideoDriver())"),
        0x4e42a: log("Number of displays: %d\n", "(int32_t)r2"),
        0x4e5c6: log("No available fullscreen video modes\n"),
        0x4e5ea: log("Display %d: %s\n", "(int32_t)r2", "swd_display_text(SDL_GetDisplayName((int32_t)r2))"),
        0x4e61c: log("Bounds: %dx%d at %d,%d\n", "(int32_t)r2", "(int32_t)r3",
                     "(int32_t)LD32(r13)", "(int32_t)LD32(r13 + 4u)"),
        0x4e65e: log("  Current mode: %dx%d@%dHz, %d bits-per-pixel (%s)\n", "(int32_t)r2", "(int32_t)r3",
                     "(int32_t)LD32(r13)", "(int32_t)LD32(r13 + 4u)",
                     "SDL_GetPixelFormatName(swd_display_info(m + r13)->detected.format)"),
        0x4e67a: log("      Red Mask   = 0x%.8x\n", "(unsigned)r2"),
        0x4e684: log("      Green Mask = 0x%.8x\n", "(unsigned)r2"),
        0x4e68e: log("      Blue Mask  = 0x%.8x\n", "(unsigned)r2"),
        0x4e6b2: log("  Fullscreen video modes:\n"),
        0x4e73c: log("    Mode %d: %dx%d@%dHz, %d bits-per-pixel (%s)\n", "(int32_t)r2", "(int32_t)r3",
                     "(int32_t)LD32(r13)", "(int32_t)LD32(r13 + 4u)", "(int32_t)LD32(r13 + 8u)",
                     "SDL_GetPixelFormatName(swd_display_info(m + r13)->detected.format)"),
        0x4e754: log("        Red Mask   = 0x%.8x\n", "(unsigned)r2"),
        0x4e75e: log("        Green Mask = 0x%.8x\n", "(unsigned)r2"),
        0x4e768: log("        Blue Mask  = 0x%.8x\n", "(unsigned)r2"),
        0x4e776: log("        Alpha Mask = 0x%.8x\n", "(unsigned)r2"),
        0x4e7be: log("No built-in render drivers\n"),
        0x4e7e8: log("      Alpha Mask = 0x%.8x\n", "(unsigned)r2"),
        0x4e842: log("Couldn't create window: %s\n", "SDL_GetError()"),
        0x4e854: log("Out of memory!\n"),
        0x4e86c: log("Can't set up fullscreen display mode: %s\n", "SDL_GetError()"),
        # Both predecessors select a fixed diagnostic with a single %s.
        0x4e884: android_log("swd_format_string(r1)", "SDL_GetError()"),
        0x4e89a: log("Built-in video drivers:"),
        0x4e8ba: log(","),
        0x4e8ce: log(" %s", "swd_display_text(SDL_GetVideoDriver((int32_t)r8 - 1))"),
        0x4e8e0: log("\n"),
        0x4e8f6: log("Built-in render drivers:\n"),
        0x4e98c: log("Couldn't find render driver named %s", "swd_format_string(r2)"),
        0x4e9a4: log("Couldn't create renderer: %s\n", "SDL_GetError()"),
        0xd2f08: console(2, "PANIC:GAbi++:%s\n", "swd_format_string(r2)"),
        **{pc: console(2, format_string, "SDL_GetError()") for pc, format_string in (
            (0x48634, "Unable to load TTF file: %s\r\n"),
            (0x4865a, "Unable to load TTF file: %s\r\n"),
            (0x49eb6, "Mix_LoadMUS: %s\r\n"),
            (0x4a9f8, "Mix_QuerySpec: %s\r\n"),
            (0x4ade8, "Mix_PlayChannel: %s\r\n"),
        )},
        **{pc: console(2, ASSERT_MESSAGE, "(int32_t)r2", "swd_format_string(r3)") for pc in (
            0x7e7e2, 0x7e9e0, 0x7eb12, 0x7edc6, 0x7f272, 0x88b32, 0x88f56,
            0x93c84, 0x93ca4, 0x93cc2,
        )},
        0x2e9a8: output("%s len=%ld off=%ld", "swd_format_string(r2)",
                       "(long)(int32_t)r3", "(long)(int32_t)LD32(r13)"),
        0x2ea48: output("MappingSize = %d", "(int32_t)r2"),
        0x9d72a: output("%d hrs %d", "(int32_t)r2", "(int32_t)r3"),
        0xa942e: output("%-2d", "(int32_t)r2"),
        0xac6b6: output("%-14s", "swd_format_string(r2)"),
        0xac858: output("~~~~~~~~%-14s~~~~~~~~", "swd_format_string(r2)"),
        0xacd20: output("%3d", "(int32_t)r2"),
        0xacf5a: output("%3d", "(int32_t)r2"),
        **{pc: output("%s/" + directory, "swd_format_string(r2)") for pc, directory in (
            (0xcfdd2, "Music"), (0xcfde0, "Resource"), (0xcfdee, "Video"),
            (0xcfe08, "zh-Hant"), (0xcfe30, "Cache"), (0xcfe4c, "Setting"),
            (0xcfe6e, "Save"), (0xcfe8c, "zh-Hans"),
        )},
        0xd016a: output("%d.cm", "(int32_t)r2"),
        0xd01ce: output("%d.sav", "(int32_t)r2"),
        0xd03b0: output("talk%d.dat", "(int32_t)r2"),
    },

}

# Remove the old bionic __sF addresses. The three Android varargs log callers
# pass an unused first argument.
STANDARD_STREAM_LOADS = {
    "swd": (
        0x48630, 0x48656, 0x49eb2, 0x4a9f4, 0x4ade4, 0x7e7da, 0x7e9d8,
        0x7eb0e, 0x7edc2, 0x7f26e, 0x88b2c, 0x88f52, 0x93c7e, 0x93c9e, 0x93cbc, 0xd2f00,
    ),
}
UNUSED_STREAM_ARGUMENTS = {0x4b73a: "", 0x4b73e: "r0 = 0;", 0x4b75a: "",
                           0x4b75c: "r0 = 0;", 0x4c868: "", 0x4c86a: "r0 = 0;"}
UNUSED_ERROR_READS = (0x48624, 0x4864a, 0x49ea4, 0x4a9e6, 0x4add6, 0x4b74e, 0x4c858,
                      0x4e336, 0x4e830, 0x4e85a, 0x4e872, 0x4e992, 0x4e9aa)
CALL_LINE = re.compile(r"^  /\*([0-9a-f]+)\*/ (?:(r14 = B \+ 0x[0-9a-f]+u; )|EXIT\()", re.M)
INSTRUCTION_LINE = re.compile(r"^  /\*([0-9a-f]+)\*/ ", re.M)


def port_stdio_source(source, module):
    instructions = {int(match[1], 16) for match in INSTRUCTION_LINE.finditer(source)}
    changes = dict.fromkeys(instructions.intersection(STANDARD_STREAM_LOADS[module]), "")
    if module == "swd":
        changes.update(dict.fromkeys(instructions.intersection(UNUSED_ERROR_READS), ""))
        changes.update({pc: UNUSED_STREAM_ARGUMENTS[pc] for pc in instructions.intersection(UNUSED_STREAM_ARGUMENTS)})
        # The old variadic entry now reads the text already placed in its buffer.
        changes.update(dict.fromkeys(instructions & {0xc36ce, 0xc36d8, 0xc36da, 0xc36e0, 0xc36e2, 0xc36f0}, ""))
    for match in CALL_LINE.finditer(source):
        pc = int(match[1], 16)
        if pc in CALLS[module]:
            changes[pc] = (match[2] or "") + CALLS[module][pc]
    source = replace_instructions(source, changes)
    for pc in sorted(instructions & INFO_CALLS.keys()):
        line = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)[1]
        if "CALL(swd_f_000c36c4," not in line:
            raise ValueError(f"Changed DrawInfoText call at {pc:#x}")
        args = ", ".join(INFO_CALLS[pc])
        source = replace_instructions(source, {pc: f"swd_format_into(r13 - 0x124u, 256, {args}); {line}"})
    return source
