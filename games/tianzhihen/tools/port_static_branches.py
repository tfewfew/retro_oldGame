"""Replace lifted switch-table reads with the verified native case lists."""

import re

from source_inputs import write_changed


THUMB_SWITCH = re.compile(
    r"switch \((?P<index>r\d+)\) \{ "
    r"(?P<cases>(?:case \d+: goto L_[a-f0-9]+; )+)"
    r"default: EXIT\(\(B \+ (?P<base>0x[a-f0-9]+)u \+ 2u \* LD(?P<width>8|16)"
    r"\(\(B \+ (?P=base)u\) \+ (?P<scale>2u \* )?(?P=index)\)\) \| 1u\); \}"
)
PIC_SWITCH = re.compile(
    r"switch \((?P<target>r\d+) - B\) \{ "
    r"(?P<cases>(?:case 0x[a-f0-9]+u: goto L_[a-f0-9]+; )+)"
    r"default: EXIT\((?P=target)\); \}"
)
PIC_ADDRESS = re.compile(r"^  /\*[a-f0-9]+\*/ (r\d+) = \(B \+ (0x[a-f0-9]+)u\);$")
PIC_LOAD = re.compile(r"^  /\*[a-f0-9]+\*/ (r\d+) = LD32\(\((r\d+) \+ \((r\d+) << 2\)\)\);$")
PIC_ADD = re.compile(r"^  /\*[a-f0-9]+\*/ (r\d+) = (r\d+) \+ (r\d+);$")
CASE = re.compile(r"case (\d+|0x[a-f0-9]+u): goto (L_[a-f0-9]+);")
PC = re.compile(r"^  /\*([a-f0-9]+)\*/")
BOUNDS_TEST = re.compile(r"/\*[a-f0-9]+\*/ \(void\)ADDS\((r\d+), (0x[a-f0-9]+)u, 1\);$")
BOUNDS_BRANCH = re.compile(r"if \(\(fc && !fz\)\) \{ (?:\{ RC_TICK\(\); )?goto (L_[a-f0-9]+);")


def read_word(image, offset, size):
    return int.from_bytes(bytes(image.get(offset + byte, 0) for byte in range(size)), "little")


def bound_guard(lines, first, index):
    comparison = BOUNDS_TEST.search(lines[first - 2])
    branch = BOUNDS_BRANCH.search(lines[first - 1])
    if comparison and branch and comparison[1] == index:
        return ((-int(comparison[2], 16)) & 0xffffffff), branch[1]
    return None


def invalid_index(line, guard):
    if guard:
        return f"goto {guard[1]};"
    pc = int(PC.match(line)[1], 16)
    return f"rc_jump_offset(s, B + {pc | 1:#x}u); rc_bad_entry(s); return;"


def rewrite_thumb_switch(match, lines, index, image):
    base = int(match["base"], 16)
    size = int(match["width"]) // 8
    cases = CASE.findall(match["cases"])
    count = len(cases)
    targets = [base + 2 * read_word(image, base + item * size, size) for item in range(count)]
    if any(int(number) != item or int(label[2:], 16) != targets[item]
           for item, (number, label) in enumerate(cases)):
        raise ValueError(f"Thumb jump table at {base:#x} disagrees with the lifted case list")
    if (match["scale"] is not None) != (size == 2):
        raise ValueError(f"Unexpected index scale for the jump table at {base:#x}")
    guard = bound_guard(lines, index, match["index"])
    if guard and guard[0] != count:
        raise ValueError(f"Unexpected index bound for the jump table at {base:#x}")
    # Without an explicit bound, the first case begins immediately after the
    # table (with at most the byte needed to align Thumb instructions).
    if not guard and not 0 <= min(targets) - (base + count * size) <= 1:
        raise ValueError(f"Unconfirmed extent of the jump table at {base:#x}")
    default = invalid_index(lines[index], guard)
    return f"switch ({match['index']}) {{ {match['cases']}default: {default} }}", (base, count * size)


def rewrite_pic_switch(match, lines, index, image):
    address, load, add = (pattern.fullmatch(line) for pattern, line in
                          zip((PIC_ADDRESS, PIC_LOAD, PIC_ADD), lines[index - 3:index], strict=True))
    target = match["target"]
    if not address or not load or not add or (address[1], load[2], *add.groups()) != (
            target, target, target, target, load[1]):
        raise ValueError(f"Unrecognized PIC jump sequence at {lines[index].strip()}")
    base = int(address[2], 16)
    guard = bound_guard(lines, index - 3, load[3])
    if not guard:
        raise ValueError(f"Unconfirmed extent of PIC table at {base:#x}")
    count, _ = guard
    labels = {int(key[:-1], 16): label for key, label in CASE.findall(match["cases"])}
    offsets = [read_word(image, base + item * 4, 4) for item in range(count)]
    targets = [(base + offset) & 0xffffffff for offset in offsets]
    if set(targets) != labels.keys() or any(int(label[2:], 16) != (key & ~1) for key, label in labels.items()):
        raise ValueError(f"PIC jump table at {base:#x} disagrees with the lifted case list")
    cases = "".join(f"case {item}: {load[1]} = {offset:#x}u; {target} = B + {entry:#x}u; goto {labels[entry]}; "
                    for item, (offset, entry) in enumerate(zip(offsets, targets, strict=True)))
    return f"switch ({load[3]}) {{ {cases}default: goto {guard[1]}; }}", (base, count * 4)


def port_static_branches(lifted, image):
    ranges = set()
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        lines = source.splitlines()
        for index, line in enumerate(lines):
            if match := THUMB_SWITCH.search(line):
                code, region = rewrite_thumb_switch(match, lines, index, image)
            elif match := PIC_SWITCH.search(line):
                code, region = rewrite_pic_switch(match, lines, index, image)
                lines[index - 3:index] = ["", "", ""]
            else:
                continue
            ranges.add(region)
            lines[index] = line[:match.start()] + code + line[match.end():]
        updated = "\n".join(lines) + "\n"
        if updated != source:
            write_changed(path, updated.encode("utf-8"))
    return ranges
