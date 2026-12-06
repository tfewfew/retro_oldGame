"""Move the script dialogue button list and battle hit result to native storage."""

import re

from port_android import FUNCTION
from port_events import replace_instructions
from port_runtime import replace_direct_calls
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


DIALOG_BUTTON_BINDINGS = {
    0xdf9d4: ("sBtnHead", "swd_dialog_buttons", 20,
              (0x54650, 0x6bf28, 0x71900, 0x72598, 0xbc2fc, 0xc4954, 0xc523c)),
    0xe0184: ("temp", "swd_dialog_button_was_hit", 4, (0x6bf2c, 0x71904, 0x725d4)),
}

COUNT_BUTTONS = 0xcbf54
FIND_BUTTON = 0xcbf74
CLEAR_BUTTONS = 0xcbfcc
OLD_BUTTON_FUNCTIONS = {COUNT_BUTTONS, FIND_BUTTON, CLEAR_BUTTONS}

NATIVE_CALLS = {
    COUNT_BUTTONS: "r0 = swd_dialog_button_count(); r3 = 0; "
                   "if (r0) (void)ADDS(0u, UINT32_MAX, 1);",
    FIND_BUTTON: "SwdDialogButtonHit hit = swd_dialog_button_under_pointer(); "
                 "r0 = r2 = hit.index; r3 = hit.matched;",
    CLEAR_BUTTONS: "if (swd_dialog_buttons.first) (void)ADDS(0u, UINT32_MAX, 1); "
                   "swd_clear_dialog_buttons(); r0 = r2 = 0; NZ(r2);",
}

BUTTON_EDITS = {
    7: {
        **dict.fromkeys((0x53d58, 0x53d68, 0x53df2, 0x53dfa, 0x54440, 0x5444c), ""),
        0x53d6c: "r2 = swd_dialog_buttons.first != NULL;",
        **dict.fromkeys((0x54030, 0x54046, 0x5441a), "r3 = swd_dialog_buttons.first != NULL;"),
        **dict.fromkeys((0x54072, 0x543cc), "r1 = swd_dialog_buttons.first != NULL;"),
        0x54374: "r3 = swd_dialog_buttons.flags;",
    },
    12: {
        **dict.fromkeys((0x6b3f6, 0x6b3fe, 0x6b404, 0x6b408, 0x6b40c), ""),
        0x6b400: "r3 = swd_dialog_buttons.first != NULL;",
        0x6b412: "swd_dialog_button_was_hit = r3;",
    },
    13: {
        **dict.fromkeys((0x71722, 0x71724, 0x7172a, 0x7172c, 0x7172e, 0x71b74,
                         0x71b7e, 0x71bda, 0x71be4, 0x71f20, 0x71f24, 0x720de, 0x720e2), ""),
        **dict.fromkeys((0x71726, 0x71b82, 0x71be8, 0x720e6), "r3 = swd_dialog_buttons.first != NULL;"),
        0x71734: "swd_dialog_button_was_hit = r3;",
        0x71f28: "r3 = swd_dialog_button_was_hit;",
    },
    27: {
        **dict.fromkeys((0xbbc56, 0xbbc5a, 0xbbc6a, 0xbbc74), ""),
        0xbbc5c: "r3 = swd_dialog_buttons.first != NULL;",
    },
    28: {
        **dict.fromkeys((0xc3f50, 0xc3f5c, 0xc41e0, 0xc41f2, 0xc4646, 0xc4652,
                         0xc4e00, 0xc4e10, 0xc5040, 0xc5046, 0xc50b0, 0xc50b2,
                         0xc50b6, 0xc50ba, 0xc50be, 0xc50cc, 0xc50d6, 0xc50e8, 0xc50ee,
                         0xc50f4, 0xc50f6, 0xc50fc, 0xc50fe, 0xc5100, 0xc5102,
                         0xc5104, 0xc510a), ""),
        0xc3f60: "r2 = swd_dialog_buttons.first != NULL;",
        0xc41f4: "r1 = swd_dialog_buttons.first != NULL;",
        0xc4656: "r2 = swd_dialog_buttons.first != NULL;",
        0xc4e12: "r1 = swd_dialog_buttons.first != NULL;",
        0xc504a: "r2 = swd_dialog_buttons.first != NULL;",
        0xc465e: "r2 = swd_dialog_buttons.flags;",
        0xc4e16: "r1 = swd_dialog_buttons.flags;",
        0xc504e: "r2 = swd_dialog_buttons.flags;",
        0xc4664: "swd_dialog_buttons.flags = r2;",
        0xc4e1c: "swd_dialog_buttons.flags = r1;",
        0xc5054: "swd_dialog_buttons.flags = r2;",
        0xc5106: "swd_append_dialog_button((uint16_t)r1, (uint16_t)r14, (uint16_t)r3, (uint16_t)r2); "
                 "(void)ADDS(0u, UINT32_MAX, 1);",
    },
}


def port_dialog_buttons(lifted, module, got):
    regions = set()
    for slot, (symbol, _, size, pools) in DIALOG_BUTTON_BINDINGS.items():
        record = got[slot]
        aliases = {address for address in module.initial if
                   record.target <= read_word(module.initial, address, 4) - module.base < record.target + size}
        if (record.symbol != symbol or record.size != size or aliases != {slot}
                or read_word(module.initial, record.target, size)):
            raise ValueError(f"Unexpected dialogue button storage for {symbol}")
        displacement = (slot - SWD_GOT_BASE) & 0xffffffff
        for pool in pools:
            if read_word(module.initial, pool, 4) != displacement:
                raise ValueError(f"Unexpected dialogue button address at {pool:#x}")
        regions.update(((slot, 4), (record.target, size), *((pool, 4) for pool in pools)))

    resumes = set()
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        updated = FUNCTION.sub(lambda match: "" if int(match[2], 16) in OLD_BUTTON_FUNCTIONS else match[0],
                               source) if path.name == "swd_funcs_029.c" else source
        local_resumes = set()
        updated = replace_direct_calls(updated, NATIVE_CALLS, local_resumes)
        if edits := BUTTON_EDITS.get(int(path.stem[-3:])):
            updated = replace_instructions(updated, edits)
        if updated == source:
            continue
        for address in local_resumes | ({0xc50bb} if path.name == "swd_funcs_028.c" else set()):
            block = address & ~1
            updated = updated.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
            resumes.add(address)
        include = '#include "swd_input.h"\n'
        if "swd_dialog_button" in updated and include not in updated:
            updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, updated.encode("utf-8"))

    old_offsets = {address | 1 for address in OLD_BUTTON_FUNCTIONS} | resumes
    for filename, pattern, offsets in (
        ("swd_decls.h", r"^void swd_f_([0-9a-f]+)\(rc_state \*s\);\n", OLD_BUTTON_FUNCTIONS),
        ("swd_table.c", r"^  \{0x([0-9a-f]+)u, [^\n]+\n", old_offsets),
    ):
        path = lifted / filename
        if not path.exists():
            continue
        source = path.read_text(encoding="utf-8")
        updated = re.sub(pattern, lambda match: "" if int(match[1], 16) in offsets else match[0], source, flags=re.M)
        write_changed(path, updated.encode("utf-8"))
    regions.add((COUNT_BUTTONS, 0xcc004 - COUNT_BUTTONS))
    return regions
