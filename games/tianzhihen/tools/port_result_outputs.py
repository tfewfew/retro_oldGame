"""Pass native result pointers through battle menu and level-data routines."""

import re

from port_android import FUNCTION
from port_events import replace_instructions
from source_inputs import write_changed


def port_result_outputs(lifted):
    routines = {
        0x7fefc: ("uint8_t", 24, (0x7ff64,), {
            0x7ff04: "",
            0x7ff54: "r3 = *output;",
            0x7ff58: "*output = (uint8_t)r3;",
            0x7ffa8: "r3 = *output;",
            0x7ffac: "*output = (uint8_t)r3;",
        }),
        0x805d8: ("uint16_t", 24, (0x80648,), {
            0x805da: "",
            0x80634: "if ((!fz && fn == fv)) { r3 = *output; }",
            0x8063a: "if ((!fz && fn == fv)) { *output = (uint16_t)r3; }",
            0x80684: "r3 = *output;",
            0x80688: "*output = (uint16_t)r3;",
            0x80694: "r3 = *output;",
            0x80698: "*output = (uint16_t)r3;",
            0x80704: "if ((!fz && fn == fv)) { r3 = *output; }",
            0x8070a: "if ((!fz && fn == fv)) { *output = (uint16_t)r3; }",
        }),
        0x88984: ("uint8_t", 0x44 + 36, (0x88a24, 0x88b46), {
            0x8899a: "",
            0x88b0a: "",
            0x88b12: "*output = (uint8_t)r2;",
        }),
    }
    port_result_routines(lifted, routines, (15, 17))


def port_result_routines(lifted, routines, shards, encoded_outputs=None, aggregate_outputs=None, parameter="output"):
    encoded_outputs = encoded_outputs or {}
    aggregate_outputs = aggregate_outputs or {}
    for shard in shards:
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")

        def replace_routine(match):
            entry = int(match[2], 16)
            if entry not in routines:
                return match[0]
            value_type, frame, exits, edits = routines[entry]
            name = f"swd_f_{entry:08x}"
            output = f"{value_type} {parameter}" if entry in aggregate_outputs else f"{value_type} *{parameter}"
            body = replace_instructions(match[0], edits)
            body = body.replace(f"void {name}(rc_state *s)",
                                f"void {name}_body(rc_state *s, {output})", 1)

            # Carry the actual pointer in an extra private stack word so it
            # survives dispatcher reentry at an existing call continuation.
            if frame:
                body = body.replace(
                    f"  /*{entry:x}*/ ",
                    f"  /*{entry:x}*/ sp -= sizeof({parameter}); memcpy(sp, &{parameter}, sizeof({parameter}));\n  ",
                    1,
                )
            for pc in exits:
                pattern = rf"(/\*{pc:x}\*/ .*?\*w_ = \(sp \+ \d+u)\)"
                body, changed = re.subn(pattern, rf"\1 + sizeof({parameter}))", body)
                if changed != 1:
                    raise ValueError(f"Missing result frame exit at {pc:#x}")
            original_entry = ""
            original_argument = aggregate_outputs.get(entry)
            if entry in encoded_outputs:
                argument = encoded_outputs[entry]
                original_argument = f"({value_type}*)(s->memory + s->r[{argument}])"
            if not frame:
                return body + (
                    f"void {name}(rc_state *s)\n{{\n"
                    f"  {name}_body(s, {original_argument});\n"
                    "}\n\n"
                )
            if original_argument:
                original_entry = (
                    f"  if (rc_entry_offset(s, swd_base) == {entry:#x}u) {{\n"
                    f"    {name}_body(s, {original_argument});\n"
                    "    return;\n"
                    "  }\n"
                )
            return body + (
                f"void {name}(rc_state *s)\n{{\n"
                f"{original_entry}"
                f"  {output};\n"
                f"  memcpy(&{parameter}, s->stack + {frame:#x}u, sizeof({parameter}));\n"
                f"  {name}_body(s, {parameter});\n"
                "}\n\n"
            )

        write_changed(path, FUNCTION.sub(replace_routine, source).encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8")
    for entry, (value_type, *_rest) in routines.items():
        name = f"swd_f_{entry:08x}"
        output = f"{value_type} {parameter}" if entry in aggregate_outputs else f"{value_type} *{parameter}"
        declaration = f"void {name}(rc_state *s);\n"
        source = source.replace(declaration, declaration +
                                f"void {name}_body(rc_state *s, {output});\n", 1)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_table.c"
    source = path.read_text(encoding="utf-8")
    entries = "|".join(f"{entry | 1:08x}" for entry in routines if entry not in encoded_outputs | aggregate_outputs)
    if entries:
        source = re.sub(rf"^  \{{0x(?:{entries})u, [^\n]+\n", "", source, flags=re.M)
        write_changed(path, source.encode("utf-8"))
