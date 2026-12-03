"""Read the undefined ELF32 relocations from the six pinned APK entries."""
import struct

def entries(data, layout):
    return struct.iter_unpack("<" + layout, data)

def name(data, offset):
    return data[offset:data.index(0, offset)].decode("ascii")

def sections(data):
    shoff = struct.unpack_from("<I", data, 32)[0]
    size, count = struct.unpack_from("<HH", data, 46)
    return list(entries(data[shoff:shoff + size * count], "10I"))

def content(data, section):
    return data[section[4]:section[4] + section[5]]

def imports(elf):
    headers = sections(elf)
    for header in headers:
        if header[1] != 9:  # SHT_REL
            continue
        symtab = headers[header[6]]
        if symtab[1] != 11:  # SHT_DYNSYM
            continue
        symbols = list(entries(content(elf, symtab), "IIIBBH"))
        strtab = content(elf, headers[symtab[6]])
        for address, info in entries(content(elf, header), "II"):
            index = info >> 8
            if index:
                sym_name, _, _, binding, _, defined = symbols[index]
                if defined == 0:
                    symbol = name(strtab, sym_name)
                    relocation = info & 255
                    if relocation not in (2, 21, 22):
                        raise ValueError((symbol, relocation))
                    yield address, symbol, binding >> 4 == 2

def audit_table(libraries):
    return "// Generated from the checked ELF files.\n" + "".join(
        f'{{"{module}", 0x{address:x}, "{symbol}", {str(weak).lower()}}},\n'
        for module, data in libraries.items() for address, symbol, weak in imports(data)
    )
