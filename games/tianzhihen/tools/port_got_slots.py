"""Find unused words in the pinned game's address table after C lowering."""

import re

from layout_ir import COMMENT, MASK
from port_static_branches import read_word
from source_inputs import HERE, SWD_GOT_BASE, SWD_GOT_END, SWD_GOT_START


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
