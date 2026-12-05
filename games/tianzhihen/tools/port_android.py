"""Retire routines and data replaced by the native Android game code."""
import re
from collections import defaultdict

from bind_imports import clear_image_slots
from extract_static import BASES
from port_animation_cache import (NATIVE_ANIMATION_ENTRIES, RETIRED_ANIMATION_ENTRIES,
                                  RETIRED_ANIMATION_GLOBALS, RETIRED_ANIMATION_SLOTS, port_animation_cache)
from port_battle_items import BATTLE_ITEM_READS, BATTLE_ITEM_RELEASES, port_battle_item_data
from port_battle_roles import port_battle_role_source
from port_display import (DISPLAY_IMPORTS, DISPLAY_RESUME_POINTS, NATIVE_DISPLAY_ENTRIES,
                          REMOVED_DISPLAY_ENTRIES, port_display_source)
from port_events import EVENT_RESUME_POINTS, port_event_source, replace_instructions
from port_exceptions import (EXCEPTION_DATA_WORDS, EXCEPTION_IMPORTS, LEGACY_RTTI_DATA,
                             NATIVE_EXCEPTIONS, REMOVED_EXCEPTIONS)
from port_file_streams import (BORROWED_FRAMES, RETIRED_STREAM_ENTRIES, RETIRED_STREAM_GLOBALS, RETIRED_STREAM_SLOTS,
                               port_standalone_streams)
from port_files import FILE_IMPORTS, FILE_RESUME_POINTS, REMOVED_FILE_ENTRIES, port_file_source
from port_fonts import FONT_IMPORTS, REMOVED_FONT_ENTRIES, port_font_source
from port_heap import HEAP_DATA_WORDS, RETIRED_HEAP_ENTRIES, port_heap_source
from port_lookup_tables import port_lookup_tables
from port_media import MEDIA_GLOBALS, MEDIA_IMPORTS, NATIVE_MEDIA, REMOVED_MEDIA, port_media_source
from port_native_calls import port_native_calls
from port_objects import (NATIVE_STRING_ENTRIES, REMOVED_STRING_ENTRIES, port_game_object_source,
                          port_string_db)
from port_popups import POPUP_CALLS, POPUP_ENTRY, port_popup_source
from port_role_data import FIELDS as ROLE_DATA_FIELDS, NATIVE_PATHS as NATIVE_ROLE_DATA_PATHS, port_role_data_source
from port_role_members import (FIELDS as ROLE_MEMBER_FIELDS, ROLE_MEMBER_RESUMES, port_role_instructions,
                               port_role_members)
from port_role_particles import port_role_particles
from port_save_slots import REMOVED_SAVE_SLOT_ENTRIES, port_save_slot_fields, port_save_slot_source
from port_runtime import (NATIVE_RUNTIME, REMOVED_RUNTIME, RUNTIME_IMPORTS, port_runtime_source,
                          replace_direct_calls)
from port_stdio import REMOVED_STDIO, STDIO_IMPORTS, port_stdio_source
from port_surface_owners import OWNER_RESUME_POINTS, port_surface_owner_source
from port_surfaces import (NATIVE_SURFACE_ENTRIES, RETIRED_SURFACE_ENTRIES, SURFACE_IMPORTS,
                           SURFACE_RESUME_POINTS, port_surface_source)
from source_inputs import LIBRARIES, write_changed


NATIVE_CALLS = {
    0x2c0cc: "swd_update_game_mode((int32_t)r0);",
    0x2c0fc: "r0 = (uint32_t)swd_file_exists(r0);",
    0x2c140: "r0 = (uint32_t)swd_file_last_modified(r0);",
    0x4fb74: "swd_checksum_add_byte(m + r0, (uint8_t)r1);",
    0x4fb94: "swd_checksum_add_word(m + r0, r1);",
    0x4fbb8: "swd_checksum_add_halfword(m + r0, (uint16_t)r1);",
    0x4fbd0: "swd_checksum_add_buffer(m + r0, r1, r2);",
    0x2e754: "swd_initialize_file((SwdFile*)(m + r0));",
    0x4d154: "swd_initialize_button((SwdButton*)(m + r0));",
    0x45e14: "swd_import_map_scale(r1 ? m + r1 : NULL, r2); r0 = 0;",
    0x45e64: "r0 = (uint32_t)swd_import_map_depth(r1 ? m + r1 : NULL, r2);",
    0x45ea8: "swd_reset_map_scale(); r0 = 1;",
    0x45f08: "r0 = (uint32_t)swd_map_scale_level((int32_t)r1, (int32_t)r2);",
    0x45f54: "r0 = (uint32_t)swd_map_scale_value(r1);",
    0x45fb4: "r0 = swd_map_scale_mode();",
    0x46008: "swd_initialize_water((SwdWater*)(m + r0), r1, r2, r3, "
             "LD32(r13), LD32(r13 + 4u), LD32(r13 + 8u));",
    0x46604: "r0 = swd_effect_fly_rows((SwdEffect*)(m + r0), r1, r2);",
    0x46654: "r0 = swd_effect_screen_rows((SwdEffect*)(m + r0), r1, r2);",
    0x46fdc: "swd_effect_view((SwdEffect*)(m + r0), (int32_t)r1, (int32_t)r2, (int32_t)r3, "
             "(int32_t)LD32(r13));",
    0x48694: "swd_set_font_view((SwdFont*)(m + r0), (int32_t)r1, (int32_t)r2, (int32_t)r3, "
             "(int32_t)LD32(r13));",
    0x486a8: "if (!swd_set_font_screen_size((SwdFont*)(m + r0), r1, r2)) r0 = 0;",
    0x48714: "swd_set_font_background((SwdFont*)(m + r0), (uint16_t)r1);",
}

# Remove the old cMS3 receiver from the map loader and draw path.
MAP_SCALE_RECEIVER = {
    0xbb3ec: (0xbb416, 0xbb420, 0xbb422, 0xbb424, 0xbb9da, 0xbba30),
    0xc8118: (0xc85f4, 0xc85fa, 0xc85fe, 0xc8606, 0xc860e, 0xc8658, 0xc8664),
}

# The entry addresses still called by game logic now resolve to ARM64 code
# in the game sources. Their old resume points cannot be reached.
NATIVE_ENTRIES = {
    "swd": (
        0x2bb10, 0x2bb30, 0x2bbd4, 0x2bfa4, 0x2c194, 0x2c1f0, 0x2c24c, 0x2c264, 0x2c2c0,
        0x2e49c, 0x2e500, 0x2e580, 0x2e5e8, 0x2e60c, 0x2e61c, 0x45fb8, 0x4605c, 0x497ec, 0x4cec0,
        *NATIVE_MEDIA, *NATIVE_RUNTIME["swd"], *NATIVE_EXCEPTIONS, *NATIVE_DISPLAY_ENTRIES,
        *NATIVE_SURFACE_ENTRIES,
        *NATIVE_STRING_ENTRIES, *NATIVE_ANIMATION_ENTRIES,
    ),
}

# The startup order is explicit in swd_initialization.cpp.
STATIC_INITIALIZERS = (
    0x2af70, 0x2afc4, 0x2aff8, 0x2b0e4, 0x2b114, 0x2b194, 0x2b1c4, 0x2b234,
    0x2b264, 0x2b294, 0x2b2c4, 0x2b2e4, 0x2b334, 0x2b484, 0x2b518, 0x2b588,
    0x2b5b8, 0x2b5e8, 0x2b618, 0x2b648, 0x2b674, 0x2b6bc, 0x2b6e8, 0x2b714,
    0x2b754, 0x2b784,
)
STATIC_INIT_ARRAY = 0xdecb8
STATIC_INIT_SIZE = 0x74

REMOVED_ENTRIES = {
    "swd": (
        0x2a624, 0x2a690, 0x2a750, 0x2aae0, 0x2aaf8, 0x2ab64,
        0x2ab70, 0x2ab7c, 0x2ab88, 0x2ab94, 0x2aba0,
        0x2acc0, 0x2ace4, 0x2acf0, 0x2ad08, 0x2ad50, 0x2ad74,
        0x2adbc, 0x2adc8, 0x2add4, 0x2ae1c, 0x2ae40, 0x2ae58, 0x2ae7c, 0x2ae94, 0x2aea0,
        0x2b884, 0x2b8b8, 0x2b9c8, 0x2b9ec, 0x2ba10, 0x2ba34,
        0x2ba58, 0x2ba7c, 0x2baa0, 0x2bf18, 0x2c064, 0x2c080, 0x2c3c8,
        0x4b23c, 0x4b2a8, 0x4b2bc, 0x4b2cc, 0x4b2fc, 0x4b77c,
        0x4becc, 0x4bf28, 0x4c378, 0x4c484, 0x4c6dc,
        0xd0410, 0xd0514, 0xd054c, 0xd080c, 0xd08e0, 0xd0998, 0xd1168,
        *REMOVED_MEDIA, *REMOVED_RUNTIME["swd"], *REMOVED_STDIO["swd"], *REMOVED_FONT_ENTRIES,
        *REMOVED_EXCEPTIONS, *REMOVED_DISPLAY_ENTRIES, *RETIRED_SURFACE_ENTRIES, *REMOVED_FILE_ENTRIES,
        POPUP_ENTRY,
        0x356c0, 0x45dd8, 0x45efc, 0x45f84, 0x47030, 0x4871c, 0x49dac, 0x4a19c,
        0x4b0dc, 0x4d5b4, 0x4d5e4,
        0x6abd8, 0x7e65c, 0x868dc,
        0x89658, 0x9ccf4, 0x9ec4c,
        *RETIRED_STREAM_ENTRIES, *RETIRED_HEAP_ENTRIES, *NATIVE_CALLS, *STATIC_INITIALIZERS,
        *REMOVED_STRING_ENTRIES, *REMOVED_SAVE_SLOT_ENTRIES, *RETIRED_ANIMATION_ENTRIES,
    ),
}

RETIRED_IMPORTS = {
    **RUNTIME_IMPORTS,
    **STDIO_IMPORTS,
    **{("swd", offset): symbol for offset, symbol in FONT_IMPORTS.items()},
    **{("swd", offset): symbol for offset, symbol in FILE_IMPORTS.items()},
    **{("swd", offset): symbol for offset, symbol in MEDIA_IMPORTS.items()},
    **{("swd", offset): symbol for offset, symbol in EXCEPTION_IMPORTS.items()},
    **{("swd", offset): symbol for offset, symbol in DISPLAY_IMPORTS.items()},
    **{("swd", offset): symbol for offset, symbol in SURFACE_IMPORTS.items()},
    ("swd", 0xe0cec): "SDL_Android_Init",
    ("swd", 0xe0d10): "Android_JNI_GetEnv",
    ("swd", 0xe0d50): "fclose",
    ("swd", 0xe0e80): "SDL_GetKeyboardState",
    ("swd", 0xe0e88): "SDL_FreeRW",
    ("swd", 0xe0eac): "SDL_LoadBMP_RW",
    ("swd", 0xe0eb0): "SDL_GetKeyName",
    ("swd", 0xe0eb4): "SDL_GetWindowFromID",
    ("swd", 0xe0eb8): "SDL_DestroyWindow",
    ("swd", 0xe0ebc): "SDL_SetWindowFullscreen",
    ("swd", 0xe0ec0): "SDL_AllocRW",
    ("swd", 0xe0f20): "SDL_SetWindowDisplayMode",
    ("swd", 0xe0f2c): "SDL_GetRenderDriverInfo",
    ("swd", 0xe0f30): "SDL_strcasecmp",
    ("swd", 0xe0f38): "SDL_GetRendererInfo",
    ("swd", 0xe0f50): "SDL_GetDesktopDisplayMode",
    ("swd", 0xe0f5c): "SDL_GetDisplayMode",
    ("swd", 0xe0f74): "SDL_PollEvent",
    ("swd", 0xe0f78): "SDL_GetNumTouchFingers",
    ("swd", 0xe0f7c): "SDL_GetTouchFinger",
    ("swd", 0xe0f94): "fopen",
    ("swd", 0xe0fa0): "Android_JNI_FileOpen",
    ("swd", 0xe0fa8): "Android_JNI_FileRead",
    ("swd", 0xe0fb4): "Android_JNI_FileSeek",
    ("swd", 0xe0fbc): "Android_JNI_FileClose",
    ("swd", 0xe0fc0): "Android_JNI_FileSize",
}

RETIRED_DATA = {"APKXs", "cMS3", "pBink", "seed", "r250_buffer", "r250_index", "StringDBmap", "sFSlot_idx",
                "HeadWater", "effect",
                *RETIRED_STREAM_GLOBALS, *RETIRED_ANIMATION_GLOBALS}
RETIRED_DATA_WORDS = {
    ("swd", offset) for offset in (
        0xdf4b4, 0xdf4b8, 0xdf4bc, 0xdf4d8, 0xdf808, 0xdf80c, 0xdf894, 0xdfa2c, 0xdfb14,
        0xe03bc, 0xe0c5c, 0xe0c64,
        *EXCEPTION_DATA_WORDS,
        *range(0xe1148, 0xe1534, 4),
        *MEDIA_GLOBALS, *RETIRED_STREAM_SLOTS, *HEAP_DATA_WORDS, *RETIRED_ANIMATION_SLOTS,
        *range(STATIC_INIT_ARRAY, STATIC_INIT_ARRAY + STATIC_INIT_SIZE, 4),
    )
}

# These were already disabled in the Java application.
DISABLED_CALLBACKS = {0x2bf30: "  s->r[0] = 0;\n", 0x2c09c: "", 0x2c0b4: ""}

FUNCTION = re.compile(r"^/\* [^\n]* \*/\nvoid (\w+)_f_([0-9a-f]{8})\(rc_state \*s\) \{\n.*?^\}\n\n", re.S | re.M)


def prune_body(source, module, address, audio_resumes, stream_resumes, native_resumes, popup_sites):
    if address in (*NATIVE_ENTRIES[module], *REMOVED_ENTRIES[module]):
        return ""
    if module == "swd" and address in DISABLED_CALLBACKS:
        start = source[:source.index("{\n") + 2]
        return start + DISABLED_CALLBACKS[address] + "  rc_set_pc(s, s->r[14]);\n}\n\n"
    source = port_runtime_source(source, module)
    if module == "swd":
        resumes = native_resumes[address]
        source = port_heap_source(source, address, resumes)
        source = replace_direct_calls(source, NATIVE_CALLS, resumes)
        source = port_string_db(source, address, resumes)
        source = port_save_slot_source(source, address, resumes)
        source = port_lookup_tables(source, address, resumes)
        source = port_popup_source(source, resumes, popup_sites)
        if address in MAP_SCALE_RECEIVER:
            source = replace_instructions(source, dict.fromkeys(MAP_SCALE_RECEIVER[address], ""))
        for resume in resumes:
            block = resume & ~1
            source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
        source = port_event_source(source, address)
        source = port_display_source(source, address)
        source = port_surface_source(source, address)
        source = port_file_source(source, address)
        source = port_standalone_streams(source, address, stream_resumes)
        source = port_animation_cache(source, address)
        source = port_font_source(source, address)
        source = port_game_object_source(source, address)
        source = port_surface_owner_source(source, address)
        source = port_battle_role_source(source)
        source = port_media_source(source, address, audio_resumes)
    return port_stdio_source(source, module)


def port_android(lifted, image_path):
    for module in NATIVE_ENTRIES:
        removed = REMOVED_ENTRIES[module]
        native = NATIVE_ENTRIES[module]
        if module == "swd":
            native += tuple(DISABLED_CALLBACKS)
        retired_functions = "|".join(f"{address:08x}" for address in removed)
        retired_reference = re.compile(rf"\b{module}_f_(?:{retired_functions})\b")
        audio_resumes = set()
        stream_resumes = defaultdict(set)
        native_resumes = defaultdict(set)
        popup_sites = set(POPUP_CALLS) if module == "swd" else set()
        role_data_sites = ROLE_DATA_FIELDS.keys() | NATIVE_ROLE_DATA_PATHS.keys() if module == "swd" else set()
        role_member_sites = set(ROLE_MEMBER_FIELDS) if module == "swd" else set()
        battle_item_sites = BATTLE_ITEM_READS | BATTLE_ITEM_RELEASES if module == "swd" else set()
        for path in sorted(lifted.glob(f"{module}_funcs_*.c")):
            source = path.read_text(encoding="utf-8")

            def port(match):
                address = int(match[2], 16)
                return prune_body(match[0], match[1], address, audio_resumes, stream_resumes,
                                  native_resumes, popup_sites)

            updated = port_native_calls(FUNCTION.sub(port, source))
            if module == "swd":
                updated = FUNCTION.sub(lambda match: port_save_slot_fields(match[0], int(match[2], 16)), updated)
                updated = FUNCTION.sub(lambda match: port_role_data_source(match[0], role_data_sites), updated)
                updated = FUNCTION.sub(lambda match: port_role_instructions(match[0], int(match[2], 16)), updated)
                updated = FUNCTION.sub(lambda match: port_role_particles(match[0], int(match[2], 16)), updated)
                updated = FUNCTION.sub(lambda match: port_role_members(match[0], role_member_sites), updated)
                updated = FUNCTION.sub(lambda match: port_battle_item_data(match[0], int(match[2], 16),
                                                                           battle_item_sites), updated)
            if match := retired_reference.search(updated):
                raise ValueError(f"{path.name} still references retired function {match[0]}")
            updated = updated.replace("extern uint32_t swd_android_jni_env(void);\n\n", "")
            if re.search(r"\bswd_font_\w+\(", updated):
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_font.h"\n', 1)
            if "swd_find_cached_animation(" in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_animation_cache.h"\n', 1)
            if "swd_lookup_" in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_lookup_tables.h"\n', 1)
            if "swd_curve_" in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_curve_basis.h"\n', 1)
            if "crc32((uLong)" in updated:
                updated = "#include <zlib.h>\n" + updated
            if re.search(r"\b(?:SwdWater|SwdEffect|SwdFont|SwdBattleField|SwdBattleRole|SwdBattlePartyMember|SwdRoleZoom|"
                         r"SwdParticle(?:Effect)?|SwdBattleItemData|SwdSaveSlot|swd_(?:insert|set)_string|swd_read_battle_item_data|"
                         r"swd_(?:prepare_|discard_)?save_slot|"
                         r"swd_initialize_(?:file|button)|swd_head_water|swd_main_effect)\b", updated):
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
            if re.search(r"\bswd_(?:map_scale_\w+|reset_map_scale|import_map_(?:scale|depth))\(", updated):
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_map_scale.h"\n', 1)
            if re.search(r"\b(?:pthread_mutex_\w+|"
                         r"__stack_chk_fail|swd_(?:heap|memory|text|double|float|time|checksum|sort|format|throw|log|game)_\w+|"
                         r"swd_(?:signed_divmod|unsigned_divmod|allocate_or_throw|try_allocate|"
                         r"allocate_zeroed_buffer|try_zeroed_buffer))\(",
                         updated):
                declarations = f'#include "{module}_decls.h"\n'
                updated = updated.replace(declarations, declarations + '#include "swd_runtime.h"\n', 1)
                if "swd_double_to_words(" in updated or "swd_float_to_word(" in updated:
                    updated = "#include <math.h>\n" + updated
            if re.search(r"\b(?:toupper|isspace)\(", updated):
                updated = "#include <ctype.h>\n" + updated
            if re.search(r"\b(?:lrand48|srand48|abort|exit)\(", updated):
                updated = "#include <stdlib.h>\n" + updated
            if re.search(r"\braise\(", updated):
                updated = "#include <signal.h>\n" + updated
            if "__assert2(" in updated:
                updated = "#include <assert.h>\n" + updated
            if "difftime((int32_t)" in updated:
                updated = "#include <time.h>\n" + updated
            if "close((int32_t)r0)" in updated:
                updated = "#include <unistd.h>\n" + updated
            if re.search(r"\b(?:dprintf|fputc|fwrite|putchar|puts)\(", updated):
                updated = "#include <stdio.h>\n" + updated
            if "__android_log_print(" in updated:
                updated = "#include <android/log.h>\n" + updated
            if re.search(r"\bSDL_\w+\(", updated):
                updated = "#include <SDL.h>\n" + updated
            if re.search(r"\bswd_surface_\w+\(", updated):
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_surface.h"\n', 1)
            if ("swd_update_game_mode(" in updated or "swd_take_main_menu_key(" in updated) and "swd_input.h" not in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_input.h"\n', 1)
            if "swd_current_event()" in updated or "SDL_GetKeyboardState(&key_count)" in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_event.h"\n', 1)
            if re.search(r"\b(?:Mix_\w+|swd_\w+_menu_sound\w*|swd_video_\w+|swd_(?:set_)?current_video|"
                         r"swd_\w*sound_\w+|SDL_AudioInit|SDL_AudioQuit)\(", updated):
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_media.h"\n', 1)
            if re.search(r"\bswd_(?:display_info|display_targets|display_icon|load_display_icon|"
                         r"display_banner|load_display_banner|clear_display_banners|create_display_targets|"
                         r"title_image|load_title_image|clear_title_images|"
                         r"destroy_display_targets|primary_display_target)\(", updated):
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_display.h"\n', 1)
            if re.search(r"\bswd_(?:load_stream|truncate_file|unmap_disk_file|open_asset_stream|"
                         r"close_file|close_resource_streams|copy_game_file|"
                         r"file_exists|file_last_modified|file_mapping\w*|file_view|file_name|store_file_\w+|"
                         r"release_file_view)\(", updated):
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_files.h"\n', 1)
            if "FILE* probe =" in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include <stdio.h>\n', 1)
            if "SDL_Log(" in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include <SDL_log.h>\n', 1)
            if updated != source:
                write_changed(path, updated.encode("utf-8"))

        if popup_sites:
            raise ValueError("Missing popup callers: " + ", ".join(map(hex, sorted(popup_sites))))
        if role_data_sites:
            raise ValueError("Missing ROLE instructions: " + ", ".join(map(hex, sorted(role_data_sites))))
        if battle_item_sites:
            raise ValueError(f"Missing battle item accesses: {sorted(hex(pc) for pc in battle_item_sites)}")
        if role_member_sites:
            raise ValueError("Missing ROLE member instructions: " + ", ".join(map(hex, sorted(role_member_sites))))
        table = lifted / f"{module}_table.c"
        source = table.read_text(encoding="utf-8")

        def entry(match):
            offset, owner = match.groups()
            address = int(owner, 16)
            if address in removed:
                return ""
            if address in native and int(offset, 16) != address | 1:
                return ""
            if module == "swd" and address in BORROWED_FRAMES and int(offset, 16) == address | 1:
                return ""
            if module == "swd" and int(offset, 16) in EVENT_RESUME_POINTS.get(address, ()):
                return ""
            if module == "swd" and int(offset, 16) in DISPLAY_RESUME_POINTS.get(address, ()):
                return ""
            if module == "swd" and int(offset, 16) in SURFACE_RESUME_POINTS.get(address, ()):
                return ""
            if module == "swd" and int(offset, 16) in OWNER_RESUME_POINTS.get(address, ()):
                return ""
            if module == "swd" and int(offset, 16) in ROLE_MEMBER_RESUMES.get(address, ()):
                return ""
            if module == "swd" and int(offset, 16) in FILE_RESUME_POINTS.get(address, ()):
                return ""
            if module == "swd" and int(offset, 16) in stream_resumes.get(address, ()):
                return ""
            if int(offset, 16) in audio_resumes:
                return ""
            if module == "swd" and int(offset, 16) in native_resumes.get(address, ()):
                return ""
            return match[0]

        updated = re.sub(rf'^  \{{0x([0-9a-f]+)u, {module}_f_([0-9a-f]+), (?:"[^"]+"|0)\}},\n',
                         entry, source, flags=re.M)
        write_changed(table, updated.encode("utf-8"))

        declarations = lifted / f"{module}_decls.h"
        source = declarations.read_text(encoding="utf-8")
        for address in removed:
            source = source.replace(f"void {module}_f_{address:08x}(rc_state *s);\n", "")
        write_changed(declarations, source.encode("utf-8"))

    imports = {key: symbol for key, symbol in RETIRED_IMPORTS.items() if key[0] in NATIVE_ENTRIES}
    clear_image_slots(image_path, set(imports) | RETIRED_DATA_WORDS)
    source = image_path.read_text(encoding="utf-8")
    initializer_fields = f", 0x0, {STATIC_INIT_ARRAY:#x}, {STATIC_INIT_SIZE:#x}, swd_contents,"
    if source.count(initializer_fields) != 1:
        raise ValueError("Unexpected static initializer fields in the pinned image")
    source = source.replace(initializer_fields, ", 0x0, 0x0, 0x0, swd_contents,")
    for (module, offset), symbol in imports.items():
        start = source.index(f"constexpr StaticImport {module}_imports[]")
        end = source.index("\n};", start)
        weak = "true" if symbol == "__gnu_Unwind_Find_exidx" else "false"
        row = f'\n    {{{offset:#x}, 0x0, "{symbol}", {weak}}},'
        if row not in source[start:end]:
            raise ValueError(f"Missing retired import {symbol}")
        source = source[:start] + source[start:end].replace(row, "", 1) + source[end:]
    for library, base in BASES.items():
        module = LIBRARIES[library][0]
        start = source.index(f"constexpr StaticExport {module}_exports[]")
        end = source.index("\n};", start)

        def export(match):
            name, address, function = match.groups()
            if function == "true":
                entry = (int(address, 16) - base) & ~1
                removed = entry in REMOVED_ENTRIES[module] or (module == "swd" and entry in BORROWED_FRAMES)
            else:
                removed = module == "swd" and (name in RETIRED_DATA or int(address, 16) - base in LEGACY_RTTI_DATA)
            return "" if removed else match[0]

        exports = re.sub(r'^    \{"([^"]+)", (0x[0-9a-f]+), (true|false)\},\n',
                         export, source[start:end], flags=re.M)
        source = source[:start] + exports + source[end:]
    write_changed(image_path, source.encode("utf-8"))
