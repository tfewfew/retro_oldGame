"""Use native stack cursors and instruction addresses in the game lift."""
import re

from source_inputs import write_changed


STACK = re.compile(r"\br13\b")
STACK_ADJUST = r"(?:0x[0-9a-f]+u|[0-9]+u|SWD_[A-Z_]+)"
STACK_EXPRESSION = rf"r13(?: [+-] {STACK_ADJUST})*"
STACK_TEMP = re.compile(rf"\buint32_t ([aw]_) = (\(?{STACK_EXPRESSION}\)?);")
STACK_STEP = re.compile(rf"\br13 (?:= r13 [+-] {STACK_ADJUST}|[+-]= {STACK_ADJUST}|= w_);")
STACK_ACCESS = re.compile(rf"(\b(?:LDS?(?:8|16|32)|ST(?:8|16|32))\(\(*)"
                          rf"({STACK_EXPRESSION})(?=[),])")
ENTRY = re.compile(r"s->r\[15\] != B \+ (0x[0-9a-f]+u)\) switch \(s->r\[15\] - B\)")


def port_stack(line):
    if not STACK.search(line):
        return line
    # Push/pop and writeback keep native temporaries for both addresses.
    line = STACK_TEMP.sub(lambda m: f"uint8_t *{m[1]} = {STACK.sub('sp', m[2])};", line)
    if "r13 = w_;" in line and "uint8_t *w_" not in line:
        raise ValueError(f"Stack writeback needs a native address: {line}")
    line = STACK_STEP.sub(lambda m: STACK.sub("sp", m[0]), line)
    if re.search(r"\br13\s*(?:[*/+|&^-]?=)(?!=)", line):
        raise ValueError(f"Unknown stack adjustment: {line}")
    # Memory operands and calls that already take a C pointer use SP directly.
    line = STACK_ACCESS.sub(lambda m: m[1] + STACK.sub("sp", m[2]), line)
    line = re.sub(r"\bm \+ r13\b", "sp", line)
    # Passing an address through the original registers or object slots still
    # requires a four-byte value. Keep the conversion at that use.
    return STACK.sub("rc_memory_offset(s, sp)", line)


def port_execution(lifted):
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        source = ENTRY.sub(r"rc_entry_offset(s, B) != \1) switch (rc_entry_offset(s, B))", source)
        source = source.replace("rc_set_pc(s, s->r[14]);", "rc_return(s);")
        if re.search(r"s->r\[(13|14|15)\]", source):
            raise ValueError(f"Unconverted execution register in {path}")
        updated = "".join(port_stack(line) for line in source.splitlines(keepends=True))
        write_changed(path, updated.encode("utf-8"))
