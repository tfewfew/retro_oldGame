"""One-time conversion of the pinned ARMv7 build into C++ initialized data."""
import json
import re
import struct


from source_inputs import LIBRARIES, SWD_GOT_BASE, SWD_GOT_END, SWD_GOT_START
from elf_imports import content, entries, name, sections
from port_lookup_tables import extract_lookup_tables

BASES = {"libSWD3E.so": 0x06500000}
ELF_TABLES = {".interp", ".dynsym", ".dynstr", ".hash", ".gnu.hash", ".dynamic",
              ".gnu.version", ".gnu.version_d", ".gnu.version_r", ".plt",
              ".ARM.extab", ".ARM.exidx", ".fini_array"}
RETIRED_EXPORTS = {
    "libSWD3E.so": {"AC_BACK", "Java_com_softstar_swd3e_SDLActivity_BackPressed",
                    "Java_com_softstar_swd3e_SDLActivity_SoundVolumeCtrlDown",
                    "Java_com_softstar_swd3e_SDLActivity_SoundVolumeCtrlUp",
                    "Java_com_softstar_swd3e_SDLActivity_definit", "_Z12RecallMagic1R4ROLEiib",
                    "_Z11AddSeeCountP8_TAG_FAMtt", "_Z11SetSeeCountP8_TAG_FAMtt", "_Z12FindSeeCountP8_TAG_FAMt",
                    "_Z14AddWeaponCountP8_TAG_FAMttt", "_Z8Init_SeeP8_TAG_FAM", "_Z14SetWeaponCountP8_TAG_FAMttt",
                    "_Z12GetLaBarFameP8_TAG_FAMt", "_Z11SetMitemExpP8_TAG_FAMtt",
                    "_Z13AutoDirectionPK5_rolePiS2_", "_Z16TakeNoncrossRingPjiij", "_Z23RefreshRoleNodePositioniiii",
                    "_Z11AddRoleNodeP5_rolei", "_Z11DelRoleNodeP5_rolei", "_Z13SetRoleAttribP5_role", "_Z15ClearRoleAttribP5_role"},
}


def extract(soname, base, elf, lifted):
    assert elf[:5] == b"\x7fELF\x01"
    prefix = LIBRARIES[soname][0]
    ph_offset = struct.unpack_from("<I", elf, 28)[0]
    ph_size, ph_count, _, _, sh_strings = struct.unpack_from("<5H", elf, 42)
    assert ph_size == 32
    segments = list(entries(elf[ph_offset:ph_offset + ph_count * ph_size], "8I"))
    if prefix == "swd" and not any(
            s[0] == 0x6474e552 and s[2] <= SWD_GOT_START and SWD_GOT_END <= s[2] + s[5]
            for s in segments):
        raise ValueError("Tianzhihen address slots are no longer covered by GNU RELRO")
    if prefix == "swd":
        dynamic = next(s for s in segments if s[0] == 2)
        offset, size = dynamic[1], dynamic[4]
        if (3, SWD_GOT_BASE) not in entries(elf[offset:offset + size], "II"):
            raise ValueError("Unexpected Tianzhihen DT_PLTGOT address")
    image_size = max(s[2] + s[5] for s in segments if s[0] == 1)
    original = bytearray(image_size)
    for kind, offset, vaddr, _, file_size, mem_size, *_ in segments:
        if kind == 1:
            assert file_size <= mem_size
            original[vaddr:vaddr + file_size] = elf[offset:offset + file_size]

    headers = sections(elf)
    sh_names = content(elf, headers[sh_strings])
    image = bytearray(image_size)
    fini_start = fini_end = 0
    for header in headers:
        sym_name, kind, flags, address, _, size, *_ = header
        if not flags & 2 or kind in (8, 9, 4):
            continue
        section_name = name(sh_names, sym_name)
        if section_name == ".fini_array":
            fini_start, fini_end = address, address + size
        if section_name not in ELF_TABLES:
            image[address:address + size] = original[address:address + size]
    assert len(image) == image_size

    # Explicitly translated instructions are never read by the translated code.
    # Preserve literal pools, jump tables, and unidentified bytes in .text.
    instructions = set()
    table = (lifted / f"{prefix}_table.c").read_text(encoding="utf-8")
    modes = {}
    for item in re.finditer(rf"\{{0x([0-9a-f]+)u, ({prefix}_f_[0-9a-f]+),", table):
        address, function = int(item[1], 16), item[2]
        modes.setdefault(function, address & 1)
    for path in sorted(lifted.glob(f"{prefix}_funcs_*.c")):
        for match in re.finditer(
                rf"void ({prefix}_f_[0-9a-f]+)\(rc_state \*s\) \{{(.*?)\n\}}",
                path.read_text(encoding="utf-8"), re.S):
            thumb = modes.get(match[1])
            if thumb is None:
                continue
            for entry in re.finditer(r"/\*([0-9a-f]+)\*/", match[2]):
                address = int(entry[1], 16)
                width = 4
                if thumb:
                    first = struct.unpack_from("<H", original, address)[0]
                    width = 4 if first & 0xf800 >= 0xe800 else 2
                instructions.update(range(address, address + width))
    for offset in instructions:
        image[offset] = 0

    dynsym = next(header for header in headers if header[1] == 11)
    strings = content(elf, headers[dynsym[6]])
    symbols = list(entries(content(elf, dynsym), "IIIBBH"))
    dynamic = next(header for header in headers if header[1] == 6)
    tags = list(entries(content(elf, dynamic), "II"))
    init, init_array, init_size = (dict(tags).get(tag, 0) for tag in (12, 25, 27))
    imports = []
    exports = {}
    relocations = {}
    relocated = 0
    for sym_name, address, size, info, visibility, defined in symbols:
        if sym_name and defined and info >> 4 in (1, 2):
            label = name(strings, sym_name)
            if label in RETIRED_EXPORTS.get(soname, ()):
                continue
            exports.setdefault(label, (address if defined == 0xfff1 else base + address, info & 15 == 2))
            if label.startswith("__gnu_Unwind_") and "WMMX" in label:
                start = address & ~1
                image[start:start + size] = bytes(size)
    for header in headers:
        if header[1] != 9 or headers[header[6]][1] != 11:
            continue
        for offset, info in entries(content(elf, header), "II"):
            kind, index = info & 255, info >> 8
            if kind == 0 or fini_start <= offset < fini_end:
                continue
            addend = struct.unpack_from("<I", original, offset)[0]
            relocated += 1
            if kind == 23:
                assert not index
                target = base + addend
            elif kind in (2, 21, 22):
                sym_name, value, _, binding, _, defined = symbols[index]
                if kind != 2:
                    addend = 0
                if not defined:
                    imports.append((offset, addend, name(strings, sym_name), binding >> 4 == 2))
                    continue
                target = value + addend if defined == 0xfff1 else base + value + addend
            else:
                raise ValueError(f"{soname} has relocation type {kind} at {offset:#x}")
            struct.pack_into("<I", image, offset, target & 0xffffffff)
            relocations[offset] = target

    if prefix == "swd":
        extract_lookup_tables(image, exports, relocations, base, lifted)

    runs = []
    nonzero = re.finditer(rb"[^\x00]+(?:\x00{1,63}[^\x00]+)*", image)
    for match in nonzero:
        runs.append((match.start(), match.group()))
    print(f"{soname} {base:#010x}: {len(instructions)} instruction bytes removed,"
          f" {sum(len(data) for _, data in runs)} initialized bytes,"
          f" {relocated - len(imports)} fixed relocations, {len(imports)} imports,"
          f" {len(exports)} exports, {init_size // 4} constructors")

    def str_literal(value):
        return json.dumps(value, ensure_ascii=True)

    output = []
    for index, (_, data) in enumerate(runs):
        array = ",\n".join(", ".join(f"0x{b:02x}" for b in data[i:i + 24])
                            for i in range(0, len(data), 24))
        output.append(f"constexpr std::uint8_t {prefix}_data_{index}[] = {{\n{array}\n}};")
    output.extend([
        f"constexpr StaticBytes {prefix}_contents[] = {{\n" +
        "\n".join(f"    {{{addr:#x}, {prefix}_data_{index}}}," for index, (addr, _) in enumerate(runs)) +
        "\n};",
        f"[[maybe_unused]] constexpr StaticImport {prefix}_imports[] = {{\n" +
        "\n".join(f"    {{{addr:#x}, {addend:#x}, {str_literal(label)}, {str(weak).lower()}}},"
                  for addr, addend, label, weak in imports) + "\n};",
        "// Symbol metadata for scan_layouts.py.\n"
        f"[[maybe_unused]] constexpr StaticExport {prefix}_exports[] = {{\n" +
        "\n".join(f"    {{{str_literal(label)}, {address:#x}, {str(function).lower()}}},"
                  for label, (address, function) in sorted(exports.items())) + "\n};",
    ])
    metadata = (f'    {{"{soname}", {base:#x}, {image_size:#x}, {init:#x}, {init_array:#x}, '
                f'{init_size:#x}, {prefix}_contents,'
                '},')
    return "\n\n".join(output), metadata, image_size


def generate_static(libraries, lifted, destination):
    bodies, images = [], []
    for soname, base in BASES.items():
        declarations, image, _ = extract(soname, base, libraries[soname], lifted)
        bodies.append(declarations)
        images.append(image)
    output = """// Generated by extract_static.py from the pinned release images.
#include "static_images.h"
namespace swd {
namespace {
"""
    output += "\n\n".join(bodies) + "\n\nconstexpr StaticImage images[] = {\n"
    output += "\n".join(images) + "\n};\n}  // namespace\n"
    output += """std::span<const StaticImage> SwdStaticImages() { return images; }
}  // namespace swd
"""
    destination.write_text(output, encoding="utf-8", newline="\n")
