"""Replace the pixel analyzer's original callback slots with native routines."""

import re

from port_events import replace_instructions
from scan_layouts import function_bodies
from source_inputs import write_changed


CALLBACK_SLOTS = (0xe1a58, 0xe1a5c)
PIXEL_CALLBACK_BINDINGS = {
    0xdf588: "swd_convert_pixels",
    0xdf5f4: "swd_convert_pixels",
    0xdf5f8: "swd_restore_pixels",
    0xdf5fc: "swd_restore_pixels",
    0xdf600: "swd_convert_pixels",
    0xdf604: "swd_restore_pixels",
    0xdf608: "swd_convert_pixels",
    0xdf60c: "swd_convert_pixels",
}
RETIRED = (0x31fa0, 0x31fa4, 0x31fa8, 0x31fc0, 0x31fe8, 0x32010, 0x32974, 0x32988)
ANALYZER_RESUMES = (0x323f3, 0x32401, 0x3240b)
ANALYZER_CHANGES = {
    # Every incoming path enters the common color-key code with the current
    # conversion selected. The stack no longer needs its two callback slots.
    **dict.fromkeys((0x320c2, 0x3254e, 0x325a6, 0x32608, 0x32662, 0x32698,
                     0x3269e, 0x326a2, 0x326b0, 0x326fc, 0x32744, 0x32788,
                     0x3278c, 0x32790, 0x327ac, 0x327f6, 0x327fa, 0x3286e,
                     0x32874), ""),
    **dict.fromkeys((0x320d6, 0x320dc, 0x320e2, 0x320ea, 0x320f4,
                     0x323ee, 0x323f2, 0x323fa, 0x32400,
                     0x32568, 0x3256e, 0x32572, 0x3257a,
                     0x325ac, 0x325b6, 0x325b8, 0x325be,
                     0x3261e, 0x3262c, 0x3262e, 0x32636,
                     0x32670, 0x3267a, 0x3267e, 0x32686,
                     0x326aa, 0x326b4, 0x326b6, 0x326c0,
                     0x326c2, 0x326c6, 0x326c8, 0x326cc, 0x326d2,
                     0x32706, 0x3270e, 0x32710, 0x32718,
                     0x3275c, 0x3276a, 0x32776, 0x32778,
                     0x32796, 0x327a2, 0x327a6, 0x327ae, 0x327b2,
                     0x327be, 0x327c6, 0x327ca,
                     0x32802, 0x32814, 0x3281a, 0x32820, 0x3283a,
                     0x3287c, 0x32884, 0x32888, 0x3288e, 0x32896), ""),
    0x323f0: "swd_convert_pixels(m + r0, r1);",
    0x323fe: "swd_convert_pixels(m + r0, r1);",
    0x32408: "swd_convert_pixels(m + r0, r1);",
    0x326be: "swd_select_pixel_format(SWD_PIXEL_RGB555);",
    0x327b8: "swd_select_pixel_format(SWD_PIXEL_RGB565);",
    0x32824: "swd_select_pixel_format(SWD_PIXEL_RGB655);",
    0x3289a: "swd_select_pixel_format(SWD_PIXEL_RGB556);",
}
DIRECT_CALL = re.compile(r"CALL\(swd_f_000329(74|88), B \+ 0x329(?:75|89)u, B \+ (0x[a-f0-9]+)u\);")


def port_pixel_callbacks(lifted):
    retired_names = {f"swd_f_{address:08x}" for address in RETIRED}
    retired_resumes = set(ANALYZER_RESUMES)
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")

        def direct_call(match):
            retired_resumes.add(int(match[2], 16))
            name = "convert" if match[1] == "74" else "restore"
            return f"swd_{name}_pixels(m + r0, r1);"

        updated = DIRECT_CALL.sub(direct_call, source)
        lines = updated.splitlines(keepends=True)
        for name, _, start, body in reversed(list(function_bodies(iter(enumerate(updated.splitlines(), 1))))):
            end = start + len(body) + 1
            if name in retired_names:
                if lines[start - 2].startswith("/* _Z"):
                    start -= 1
                lines[start - 1:end] = []
                continue
            if name == "swd_f_00032054":
                lines[start - 1:end] = [replace_instructions("".join(lines[start - 1:end]), ANALYZER_CHANGES)]
        updated = "".join(lines)
        if re.search(r"\bswd_(?:convert_pixels|restore_pixels|select_pixel_format)\(", updated):
            if '#include "swd_display.h"' not in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_display.h"\n', 1)
        if updated != source:
            write_changed(path, updated.encode("utf-8"))

    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        updated = re.sub(r"^    case (0x[a-f0-9]+)u: goto L_[a-f0-9]+;\n",
                         lambda match: "" if (int(match[1], 16) | 1) in retired_resumes else match[0],
                         source, flags=re.M)
        if updated != source:
            write_changed(path, updated.encode("utf-8"))

    decls = lifted / "swd_decls.h"
    updated = "".join(line for line in decls.read_text(encoding="utf-8").splitlines(keepends=True)
                      if not any(name + "(" in line for name in retired_names))
    write_changed(decls, updated.encode("utf-8"))
    table = lifted / "swd_table.c"
    entries = re.compile(r"^  \{(0x[a-f0-9]+)u, (swd_f_[a-f0-9]+), [^\n]*\n", re.M)
    updated = entries.sub(lambda match: "" if match[2] in retired_names or
                          int(match[1], 16) in retired_resumes else match[0],
                          table.read_text(encoding="utf-8"))
    write_changed(table, updated.encode("utf-8"))
