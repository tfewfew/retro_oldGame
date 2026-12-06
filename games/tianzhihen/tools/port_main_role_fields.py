"""Use typed player fields for the script attribute accessors."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import write_changed


ATTRIBUTES = (
    ("hp", "int16_t"), ("mp", "int16_t"), ("tp", "int16_t"),
    ("max_hp", "int16_t"), ("max_mp", "int16_t"), ("max_tp", "int16_t"),
    *((f"attributes[{index}]", "uint16_t") for index in range(8)),
    ("next_level_experience", "uint32_t"), ("experience", "uint32_t"),
)

SETTERS = (
    (0xcda20, 0xcda22, 0xcda26, 0xcda28, 0xcda2c),
    *((pc, pc + 2, pc + 6, pc + 8, pc + 12) for pc in range(0xcda58, 0xcdb29, 0x10)),
    (0xcdb38, 0xcdb3a, 0xcdb3e, 0xcdb40),
)

GETTER_BLOCKS = (
    *((pc, pc + 2, pc + 6, pc + 8, pc + 12) for pc in range(0xcdb88, 0xcdbf5, 0x12)),
    *((pc, pc + 2, pc + 6, pc + 8, pc + 12) for pc in range(0xcdc04, 0xcdc75, 0x10)),
    (0xcdc84, 0xcdc86, 0xcdc8a, 0xcdc8c),
)


def port_main_role_fields(lifted, module, _got):
    regions = {(0xcdb4c, 4), (0xcdc9c, 4)}
    if any(read_word(module.initial, offset, size) != 0xfffff2fc for offset, size in regions):
        raise ValueError("Unexpected script attribute displacement")

    edits = {
        **dict.fromkeys((0xcda34, 0xcda40, 0xcda42, 0xcdb72, 0xcdb74, 0xcdb78, 0xcdb7a), ""),
        0xcda36: "r5 = r2;",
        0xcda46: "roles[r5].level = (uint8_t)r4;",
        0xcda54: "roles[r5].next_level_experience = r3;",
        0xcdb7e: "r0 = roles[r1].level;",
    }
    for (*setup, pc), (field, field_type) in zip(SETTERS, ATTRIBUTES, strict=True):
        edits.update(dict.fromkeys(setup, ""))
        edits[pc] = f"roles[r2].{field} = ({field_type})r4;"

    for (*setup, pc), (field, field_type) in zip(GETTER_BLOCKS, ATTRIBUTES, strict=True):
        edits.update(dict.fromkeys(setup, ""))
        cast = "(uint32_t)(int32_t)" if field_type == "int16_t" else ""
        edits[pc] = f"r0 = {cast}roles[r1].{field};"
    path = lifted / "swd_funcs_030.c"
    source = path.read_text(encoding="utf-8")
    for entry in (0xcd9fc, 0xcdb50):
        header = f"void swd_f_{entry:08x}(rc_state *s) {{\n  RC_LOCALS(swd_base);\n"
        source = source.replace(header, header + "  SwdManData* roles = (SwdManData*)(m + B + 0x129f04u);\n", 1)
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))
    return regions
