"""Find unused words in the pinned game's address table after C lowering."""

import re
import struct
from collections import Counter

from layout_ir import COMMENT, MASK
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import HERE, SWD_GOT_BASE, SWD_GOT_END, SWD_GOT_START, write_changed


# The old exit registrations have been removed. The runner owns shutdown.
EXIT_DESTRUCTOR_POOLS = {
    0xdf4d4: (),
    0xdf4f0: (0x2b0c0, 0x2b468),
    0xdf830: (0x2b184,),
    0xdf868: (0x2b220,),
    0xdf870: (0x2b228,),
    0xdf878: (0x2b230,),
    0xe0174: (0x2b45c,),
    0xe0220: (0x2b508,),
    0xe0224: (0x2b510,),
    0xe0c60: (0x2b7d4,),
}
FUNCTION_POOLS = {
    **EXIT_DESTRUCTOR_POOLS,
    0xdf5f4: (0x32958,),
    0xdf5fc: (0x32960,),
    0xdf600: (0x32964,),
    0xdf604: (0x32968,),
    0xdf608: (0x3296c,),
    0xdf60c: (0x32970,),
    0xe0570: (0xa02e0, 0xa243c),  # equipMouse
    0xe08c0: (0xae690,),           # BotlDestruct
}
PIXEL_OBJECT_POOLS = {
    0xdf588: (0x328d4,),
    0xdf5f8: (0x3295c,),
}
PIXEL_STATIC_ALIASES = {0xdf5f4: 0xe1a5c, 0xdf5fc: 0xe1a58}
MOD_PATH_SLOT = 0xe0c54
MOD_PATH_POOL = 0xd0050
CURSOR_BINDINGS = {0xdf474: "cursor_x", 0xdf478: "cursor_y"}
# GetCursorPos and SetCursorPos used PC-relative pairs to load each word.
CURSOR_POOLS = {0x2bb28: 0x2bb18, 0x2bb2c: 0x2bb1c, 0x2bb44: 0x2bb38, 0x2bb48: 0x2bb3c}


def port_mod_path_prefix(module, lifted, target):
    # GetModPath initializes the destination to empty before the first
    # AppendPath call. That call reads the masked first byte of GetGAMESAVEPath
    # as an empty string. The following AppendPath sets r0/r1 and its own flags.
    if read_word(module.initial, target, 1):
        raise ValueError("The source build's mod path prefix is no longer empty")
    expected = {
        0xcffe2: "/* =d0050 */ r1 = 0x10c6cu;",
        0xcffe4: "r1 = r1 + (B + 0xcffe8u);",
        0xcffe6: f"r1 = (B + {target:#x}u);",
        0xcffe8: "r14 = B + 0xcffedu; CALL(swd_f_000cff08, B + 0xcff09u, B + 0xcffedu);",
    }
    path = lifted / "swd_funcs_030.c"
    source = path.read_text(encoding="utf-8")
    for pc, statement in expected.items():
        if f"  /*{pc:x}*/ {statement}\n" not in source:
            raise ValueError(f"Changed mod path prefix instruction at {pc:#x}")
    edits = dict.fromkeys(expected, "")
    edits[0xcffe8] = "// The source build starts with an empty mod path prefix."
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))


def retired_callback_regions(module, lifted, got):
    pools = {**FUNCTION_POOLS, **PIXEL_OBJECT_POOLS, MOD_PATH_SLOT: (MOD_PATH_POOL,)}
    image = bytes(module.initial.get(offset, 0) for offset in range(module.size))
    pool_labels = Counter(int(value, 16) for path in lifted.glob("swd_funcs_*.c")
                          for value in re.findall(r"/\* =([0-9a-f]+) \*/", path.read_text(encoding="utf-8")))
    regions = set()
    for slot, literals in pools.items():
        pointer = struct.pack("<I", module.base + got[slot].target)
        expected = {slot}
        if alias := PIXEL_STATIC_ALIASES.get(slot):
            expected.add(alias)
        addresses = {ref.start() for ref in re.finditer(b"(?=" + re.escape(pointer) + b")", image)}
        kind = "OBJECT" if slot in PIXEL_OBJECT_POOLS else "FUNCTION"
        if got[slot].kind != kind or addresses != expected:
            raise ValueError(f"Unexpected static references to GOT target {slot:#x}: {sorted(map(hex, addresses))}")
        for address in (slot, *literals):
            if struct.pack("<I", module.base + address) in image or pool_labels[address]:
                raise ValueError(f"Reference to retired function GOT storage at {address:#x}")
            regions.add((address, 4))
        for literal in literals:
            base = 0xcffe8 if slot == MOD_PATH_SLOT else SWD_GOT_BASE
            if read_word(module.initial, literal, 4) != (slot - base) & MASK:
                raise ValueError(f"Unexpected GOT displacement at {literal:#x}")
    return regions


def retired_cursor_regions(module, got):
    regions = set()
    for slot in CURSOR_BINDINGS:
        target = got[slot].target
        aliases = {addr for addr in module.initial if read_word(module.initial, addr, 4) == module.base + target}
        if got[slot].size != 4 or read_word(module.initial, target, 4) or aliases != {slot}:
            raise ValueError(f"Unexpected cursor storage at {target:#x}")
        regions.update(((target, 4), (slot, 4)))
    for pool, pc in CURSOR_POOLS.items():
        slot = read_word(module.initial, pool, 4) + pc
        if slot not in CURSOR_BINDINGS:
            raise ValueError(f"Unexpected cursor GOT load at {pool:#x}")
        regions.add((pool, 4))
    return regions


LITERAL_LOAD = re.compile(
    r"^  /\*[0-9a-f]+\*/ /\* =[0-9a-f]+ \*/ (r(?:1[0-4]|[0-9])) = (0x[0-9a-f]+)u;$")
NUMBER = re.compile(r"\b(0x[0-9a-fA-F]+|[0-9]+)[uUlL]*\b")
CONTROL = re.compile(
    r"^(?:L_|\}|\{|if\s|switch\s|case\s)|"
    r"\b(?:CALLX?|EXIT|UNSUP|SVC|goto|return|RC_SYNC_OUT|RC_SYNC_IN)\b")
REGISTER = {f"r{i}": re.compile(rf"\br{i}\b") for i in range(15)}


def live_literals(path):
    lines = path.read_text(encoding="utf-8").splitlines()
    statements = [COMMENT.sub("", line).strip() for line in lines]
    for index, (line, statement) in enumerate(zip(lines, statements, strict=True)):
        load = LITERAL_LOAD.fullmatch(line)
        if load and SWD_GOT_START <= ((int(load[2], 16) + SWD_GOT_BASE) & MASK) < SWD_GOT_END:
            register = REGISTER[load[1]]
            # A straight-line overwrite before use makes the old immediate dead.
            for following in statements[index + 1:]:
                if CONTROL.search(following):
                    break
                if register.search(following):
                    if following.startswith(f"{load[1]} = ") and len(register.findall(following)) == 1:
                        statement = ""
                    break
        for literal in NUMBER.findall(statement):
            yield (int(literal, 16 if literal.startswith("0x") else 10) & MASK)


def unused_got_regions(module, lifted):
    # This PIC release addresses GOT words by a linked displacement from
    # DT_PLTGOT or a module-relative address. Check the retained C literals
    # and embedded words as well as absolute addresses. A pointer into the
    # table in initialized data would prevent pruning it by displacement.
    words = {read_word(module.initial, address - byte, 4)
             for address in module.initial for byte in range(4) if address >= byte}
    if any(value % 4 == 0 and module.base + SWD_GOT_START <= value < module.base + SWD_GOT_END
           for value in words):
        return set()
    sources = [*lifted.glob("swd_funcs_*.c"), *HERE.glob("swd_*.cpp"), *HERE.glob("swd_*.h")]
    literals = {value for path in sources for value in live_literals(path)}
    used = words | literals
    used |= {(-value) & MASK for value in used}
    return {
        (offset, 4) for offset in range(SWD_GOT_START, SWD_GOT_END, 4)
        if read_word(module.initial, offset, 4)
        and not any(value in used for value in
                    (offset, module.base + offset, (offset - SWD_GOT_BASE) & MASK))
    }
