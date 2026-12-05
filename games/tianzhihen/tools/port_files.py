"""Store cFILE's SDL_RWops pointer in the object and call it directly."""

import re

from port_events import replace_instructions


FILE_IMPORTS = {0xe0ec4: "IMG_Load_RW"}
REMOVED_FILE_ENTRIES = (0x2abac, 0x4c7a8, 0x4fbec)

FILE_CHANGES = {
    0x2e754: {
        0x2e75c: "swd_store_stream(m + r4, NULL);",
        0x2e78a: "",
    },
    0x2e790: {
        0x2e798: "swd_store_stream(m + r4, NULL);",
        0x2e79c: "swd_store_file_mapping(m + r4, NULL, 0); swd_store_file_view(m + r4, NULL);",
    },
    0x2e7b0: {
        0x2e7bc: "swd_close_cfile(m + r4);",
        0x2e7c0: "swd_store_file_mapping(m + r4, NULL, 0); swd_store_file_view(m + r4, NULL);",
    },
    0x2e7dc: {
        0x2e7f0: "swd_store_file_view(m + r4, NULL);",
        0x2e7f8: "",
        0x2e7fa: "swd_release_file_view(m + r4); r0 = 0;",
    },
    0x2e810: {
        0x2e820: "r3 = swd_file_mapping(m + r0) != NULL;",
        0x2e836: "swd_unmap_disk_file(swd_file_mapping(m + r4), swd_file_mapping_size(m + r4));\n"
                 "swd_store_file_mapping(m + r4, NULL, 0); ST32(r4 + 0x74u, UINT32_MAX);",
        0x2e838: "",
    },
    0x2e864: {
        0x2e86c: "r0 = swd_load_stream(m + r4) != NULL;",
        0x2e870: "swd_close_cfile(m + r4);",
    },
    0x2e880: {
        0x2e880: "SDL_RWops* stream = swd_load_stream(m + r0);\n"
                 "r0 = stream ? (uint32_t)swd_file_size(stream) : 0;",
        0x2e882: "",
        0x2e886: "EXIT(r14);",
    },
    0x2e88c: {
        0x2e88e: "r3 = r0;",
        0x2e890: "if (!swd_load_stream(m + r3)) goto L_2e8c4;",
        0x2e8b8: "r0 = (uint32_t)swd_seek_file(swd_load_stream(m + r0), 0, RW_SEEK_END);",
        0x2e8c4: "r0 = 0;",
    },
    0x2e8cc: {
        0x2e8d2: "r0 = swd_load_stream(m + r0) != NULL;",
        0x2e8de: "swd_close_cfile(m + r4);",
        0x2e900: "SDL_RWops* disk = swd_open_file(r6, r8, r7);\n"
                 "swd_store_stream(m + r4, disk);\n"
                 "r0 = disk != NULL;",
        0x2e904: "",
        0x2e92e: "",
        0x2e930: "r0 = (uint32_t)swd_seek_file(swd_load_stream(m + r4), 0, RW_SEEK_SET);",
        0x2e964: "SDL_RWops* archive = swd_open_file(r6, r8, r7);\n"
                 "swd_store_stream(m + r4, archive);\n"
                 "r0 = archive != NULL;",
        0x2e968: "",
    },
    0x2e9c4: {
        0x2e9cc: "r0 = swd_load_stream(m + r4) != NULL;",
        0x2e9d8: "r0 = (uint32_t)swd_close_cfile(m + r4);",
        0x2e9f8: "",
    },
    0x2ea0c: {
        0x2ea30: "r3 = swd_load_stream(m + r0) != NULL;",
        **dict.fromkeys((0x2ea68, 0x2ea6a, 0x2ea6c, 0x2ea6e, 0x2ea70, 0x2ea72, 0x2ea76,
                         0x2ea78, 0x2ea7a, 0x2ea7c, 0x2ea80, 0x2ea84, 0x2ea86, 0x2ea88, 0x2ea8a,
                         0x2ea8c, 0x2ea8e, 0x2ea92, 0x2ea94, 0x2ea96, 0x2ea98, 0x2ea9a, 0x2ea9c,
                         0x2ea9e, 0x2eaa0, 0x2eaa2), ""),
        0x2eaa4: "{ size_t size; int descriptor;\n"
                 "void* mapping = swd_map_disk_file(swd_load_stream(m + r4), &size, &descriptor);\n"
                 "ST32(r4 + 0x74u, (uint32_t)descriptor);\n"
                 "if (descriptor < 0) goto L_2eaea;\n"
                 "swd_store_file_mapping(m + r4, mapping, size);\n"
                 "ST32(r4 + 0x8u, (uint32_t)size); r0 = mapping ? 1u : UINT32_MAX; r6 = 0; }",
        0x2eaac: "",
        0x2eab0: "swd_store_file_view(m + r4, swd_file_mapping(m + r4));",
        0x2eab8: "", 0x2eaba: "",
        # The mapping flag at 0x79 drives the mapping lifetime.
        0x2eabe: "",
        0x2eb28: "",
    },
    0x2eb50: {
        0x2eb54: "r0 = swd_load_stream(m + r0) != NULL;",
        0x2eb72: "r0 = (uint32_t)swd_store_transfer_count(swd_read_file(swd_load_stream(m + r4), "
                 "swd_game_pointer(m, r1), r2), swd_game_pointer(m, r3));",
    },
    0x2eb94: {
        0x2eb98: "r0 = swd_load_stream(m + r0) != NULL;",
        0x2ebb6: "r0 = (uint32_t)swd_store_transfer_count(swd_write_file(swd_load_stream(m + r4), "
                 "swd_game_pointer(m, r1), r2), swd_game_pointer(m, r3));",
    },
    0x2ebd8: {
        0x2ebdc: "r3 = swd_load_stream(m + r0) != NULL;",
        0x2ec0c: "",
        0x2ec14: "r0 = (uint32_t)swd_store_transfer_count(swd_write_file(swd_load_stream(m + r4), "
                 "swd_game_pointer(m, r1), r2), swd_game_pointer(m, r3));",
    },
    0x2ec3c: {
        0x2ec40: "r5 = swd_load_stream(m + r0) != NULL;",
        0x2ec56: "r0 = (uint32_t)swd_seek_file(swd_load_stream(m + r6), (int32_t)r1, (int32_t)r3);",
    },
    0x2eca8: {
        0x2ecca: "", 0x2ecd0: "",
        0x2ecd6: "swd_store_file_view(m + r4, swd_game_pointer(m, r0));",
        0x2ecde: "",
        0x2ed02: "r0 = swd_game_offset(swd_file_mapping_view(m + r4, r6, r5));",
        0x2ed04: "", 0x2ed06: "", 0x2ed08: "", 0x2ed0a: "", 0x2ed14: "",
        0x2ed18: "r0 = swd_file_view(m + r4) != NULL;",
        0x2ed1c: "swd_release_file_view(m + r4); r0 = 0;",
        0x2ed22: "",
        0x2ed30: "swd_store_file_view(m + r4, swd_game_pointer(m, r0));",
        0x2ed3a: "r1 = swd_game_offset(swd_file_view(m + r4));",
        0x2ed5c: "", 0x2ed5e: "swd_release_file_view(m + r4); r0 = 0;",
        0x2ed72: "r0 = swd_game_offset(swd_file_view(m + r4));",
    },
    0x2edbc: {
        0x2edc0: "r4 = swd_load_stream(m + r0) != NULL;",
        0x2edc4: "",
        0x2edc8: "r0 = (uint32_t)SDL_RWtell(swd_load_stream(m + r0));",
    },
    0x4c840: {
        0x4c846: "",
        0x4c84c: "r0 = swd_image_load(swd_open_asset_stream(r0));",
    },
    0x4fcac: {
        0x4fd10: "swd_copy_game_file(swd_open_asset_stream(r0), swd_format_string(r1)); r0 = 0;",
    },
    0xcf09c: {
        0xcf0b2: "FILE* probe = r0 && r1 ? fopen((const char*)(m + r0), (const char*)(m + r1)) : NULL;\n"
                 "r0 = probe != NULL;\n"
                 "if (probe) fclose(probe);",
        0xcf0ba: "",
    },
}

FILE_RESUME_POINTS = {
    0x2e864: (0x2e875,),
    0x2e88c: (0x2e8bd,),
    0x2e8cc: (0x2e8e3, 0x2e905, 0x2e935, 0x2e969),
    0x2e9c4: (0x2e9dd,),
    0x2ea0c: (0x2ea85, 0x2ea93, 0x2eaa9),
    0x2eb50: (0x2eb77,),
    0x2eb94: (0x2ebbb,),
    0x2ebd8: (0x2ec19,),
    0x2ec3c: (0x2ec5b,),
    0x2edbc: (0x2edcd,),
    0x485b0: (0x485e3, 0x48615),
    0x4c840: (0x4c84b, 0x4c851),
    0x4fcac: (0x4fd15,),
    0xcf09c: (0xcf0b7, 0xcf0bf),
}


def port_file_source(source, offset):
    if offset in FILE_CHANGES:
        source = replace_instructions(source, FILE_CHANGES[offset])
    if offset in (0x2e790, 0x2e7b0, 0x2e7dc, 0x2e810, 0x2e864, 0x2e88c, 0x2e8cc,
                  0x2e9c4, 0x2ea0c, 0x2eca8):
        source = re.sub(r"(r\d+) = LD32\(\((r[04]) \+ 0x1cu\)\);",
                        r"\1 = swd_game_offset(swd_file_name(m + \2));", source)
        source = re.sub(r"ST32\(\((r[04]) \+ 0x1cu\), (r\d+)\);",
                        r"swd_store_file_name(m + \1, (char*)swd_game_pointer(m, \2));", source)
    for resume in FILE_RESUME_POINTS.get(offset, ()):
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    return source
