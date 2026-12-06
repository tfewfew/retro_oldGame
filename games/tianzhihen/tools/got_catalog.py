"""Record every GOT word in the pinned ARMv7 game and its current image value."""

import argparse
from collections import defaultdict
from dataclasses import dataclass
import json
from pathlib import Path
import re
import sqlite3
import struct

from bind_imports import STACK_GUARD_SLOT
from elf_imports import content, entries, name, sections
from port_android import REMOVED_ENTRIES, RETIRED_IMPORTS
from port_animation_cache import (ACT_CACHE_BINDINGS, ACT_INDEX_BINDINGS, RETIRED_ANIMATION_SLOTS,
                                  TSW_FRAME_SCRATCH_BINDING, TSW_FRAME_SCRATCH_SLOT,
                                  TSW_LOADING_BINDINGS, TSW_PALETTE_BINDING, TSW_PALETTE_SLOT,
                                  TSW_WORK_BUFFER_BINDING, TSW_WORK_BUFFER_SLOT)
from port_battle_counters import BATTLE_COUNTER_BINDINGS, EXPLOSION_BINDINGS, LEVEL_UP_BINDINGS
from port_attack_effects import ATTACK_EFFECT_BINDINGS
from port_battle_recall_cache import RECALL_CACHE_SLOTS
from port_encounter_counts import ENCOUNTER_COUNT_BINDINGS
from port_weapon_fame import WEAPON_FAME_BINDINGS
from port_item_fame import ITEM_FAME_BINDINGS
from port_battle_toggle_buttons import ROOT_BUTTON_BINDINGS, TOGGLE_BUTTON_BINDINGS, UNUSED_MENU_BUTTONS_SLOT
from port_battle_command_buttons import COMMAND_BUTTON_BINDINGS
from port_battle_roll_menu import BATTLE_ROLL_MENU_BINDINGS
from port_bottle_slots import BOTTLE_SLOT_BINDINGS
from port_equipment_list import EQUIPMENT_LIST_BINDINGS, EQUIPMENT_SNAPSHOT_RETIREMENTS, REJECTED_EQUIPMENT_BINDINGS
from port_live_stock_list import LIVE_STOCK_LIST_BINDINGS
from port_store_inventory import STORE_CURSOR_BINDINGS, STORE_INVENTORY_BINDINGS, STORE_STOCK_BINDINGS
from port_live_stock_cursor import EQUIPMENT_CURSOR_BINDINGS, EQUIPMENT_HELP_BINDINGS, LIVE_STOCK_CURSOR_BINDINGS
from port_battle_curve_points import CURVE_POINTS_BINDING, CURVE_POINTS_SLOT
from port_battle_command_queues import COMMAND_QUEUE_BINDINGS
from port_battle_message_queues import MESSAGE_QUEUE_BINDINGS
from port_battle_field_record import FIELD_RECORD_BINDINGS
from port_battle_actor_placements import MONSTER_PLACEMENT_BINDINGS, PARTY_PLACEMENT_BINDINGS
from port_level_stats import LEVEL_STAT_BINDINGS
from port_battle_hit import HIT_BINDINGS
from port_battle_command_types import (MONSTER_COMMAND_TYPES, MONSTER_COMMAND_TYPES_SLOT,
                                      PARTY_COMMAND_TYPES, PARTY_COMMAND_TYPES_SLOT)
from port_floating_messages import FLOATING_MESSAGES_BINDING, FLOATING_MESSAGES_SLOT
from port_battle_hud import BATTLE_HUD_BINDINGS
from port_battle_items import BATTLE_DROP_BINDINGS, KEEPER_ITEM_BINDING, KEEPER_ITEM_SLOT
from port_battle_spells import BATTLE_SPELL_BINDINGS
from port_battle_storage import BATTLE_STORAGE_BINDINGS, GHOST_STORAGE_BINDINGS
from port_swimming import SWIMMING_BINDINGS
from port_menu_animations import MENU_ANIMATION_BINDINGS
from port_battle_roles import (COUNT_BAR_ANIMATION_FIELDS, COUNT_BAR_FIELDS, COUNT_BAR_FLASH_BINDING,
                               COUNT_BAR_FLASH_SLOT, EFFECT_HIT_BINDING, EFFECT_HIT_SLOT,
                               EXTENDED_COMMAND_IDS_BINDING, EXTENDED_COMMAND_IDS_SLOT, MENU_BAR_FIELDS,
                               NUMBER_ROLL_BINDINGS, RESET_ONLY_BATTLE_OBJECTS, UNUSED_MONSTER_TEAM_SLOT)
from port_display import (DISPLAY_OBJECT_BINDING, DISPLAY_OBJECT_SLOT, FRAME_BUFFERS, GIG_POSITIONS,
                          OVERLAY_COLOR_SLOTS, PIXEL_MASK_BINDING, PIXEL_MASK_SLOT,
                          SCALE_POSITION_SLOTS,
                          SCREEN_ROWS_BINDING, SCREEN_ROWS_SLOT, SCREEN_SHAKE, WALK_BOUNDS,
                          X_SLOPE_BINDING, X_SLOPE_SLOT)
from port_dialog_buttons import DIALOG_BUTTON_BINDINGS
from port_dialogue_text_records import DEBUG_TEXT_BINDING, DEBUG_TEXT_SLOT, TEXT_RECORD_BINDING, TEXT_RECORD_SLOT
from port_dialogue_messages import DIALOGUE_MESSAGE_BINDINGS
from port_funnel_particles import FUNNEL_EMITTER_BINDINGS
from port_playing_animations import PLAYING_ANIMATION_BINDINGS
from port_map_effects import MAP_EFFECT_BINDINGS, UNUSED_ROLE_EFFECT_PREDECESSOR_SLOT
from port_sparks import SPARK_BINDING, SPARK_SLOT
from port_company_paths import COMPANY_PATH_BINDING, COMPANY_PATH_SLOT
from port_map_role_paths import ROLE_PATH_BINDINGS
from port_map_data import MAP_DATA_BINDINGS
from port_map_layers import MAP_LAYER_BINDINGS
from port_map_resources import MAP_RESOURCE_BINDINGS
from port_save_state import SAVE_STATE_BINDINGS
from port_text_palette import TEXT_PALETTE_BINDINGS
from port_text_buffers import (BATTLE_ACTION_NAME_BINDINGS, BATTLE_DIALOGUE_SPEAKER_BINDINGS,
                               SKILL_NAME_BINDINGS, TEXT_BUFFER_NAMES,
                               UNUSED_TEXT_SCRATCH_SLOT)
from port_role_menu_icons import ROLE_ICON_BINDINGS, SELECTED_ROLE_BINDINGS, WORK_MENU_SLOT
from port_compendium_state import COMPENDIUM_BINDINGS
from port_ghost_magic import GHOST_MAGIC_BINDINGS
from port_ghost_food import FOOD_SELECTION_SLOT, GHOST_FOOD_BINDINGS
from port_magic_menu import (MAGIC_MENU_CURSOR_BINDINGS, MAGIC_MENU_ITEMS_BINDINGS, MAGIC_MENU_KIND_BINDINGS,
                             MAGIC_MENU_VISIBLE_BINDINGS)
from port_inventory_menu import INVENTORY_MENU_CURSOR_BINDINGS, INVENTORY_MENU_ITEMS_BINDINGS
from port_role_magic import ROLE_MAGIC_BINDINGS
from port_primary_inventory import PRIMARY_INVENTORY_BINDINGS
from port_equipped_items import EQUIPPED_ITEM_BINDINGS
from port_role_battle_progress import BATTLE_PROGRESS_BINDINGS
from port_main_role_storage import ROLE_STORAGE_BINDINGS
from port_exceptions import EXCEPTION_SECTION_SLOTS, LEGACY_RTTI_SLOTS, REMOVED_EXCEPTIONS
from port_file_streams import RETIRED_STREAM_SLOTS
from port_files import FILE_RECEIVERS, FILE_SCRATCH_BINDING, FILE_SCRATCH_SLOT
from port_fx_callbacks import fx_bindings
from port_globals import BLIT_GLOBALS, GLOBALS, ROLE_BUFFERS
from port_ghost_walls import GHOST_WALL_BINDINGS
from port_file_paths import FILE_PATHS_BINDING, FILE_PATHS_SLOT, MAPPING_PATH_BINDING, MAPPING_PATH_SLOT
from port_got_slots import (APK_EXIT_STREAM_SLOT, AUDIO_RECEIVERS, BACK_PRESSED_SLOT, CURSOR_BINDINGS, DRAWING_DEVICE_BINDING,
                            DRAWING_DEVICE_SLOT, EXIT_DESTRUCTOR_POOLS, FONT_GOT_BINDINGS, FPS_TIMER_SLOT,
                            FONT_RECEIVERS, FONT_TEXT_BINDING, FONT_TEXT_SLOT, GHOST_TIMER_BINDING, GHOST_TIMER_SLOT,
                            INPUT_DEVICE_BINDING, INPUT_DEVICE_SLOT,
                            IAP_TIMER_SLOT, LZO_COPYRIGHT_SLOT, MOD_PATH_SLOT, RETIRED_MEDIA_OBJECTS)
from port_key_mapping import KEY_MAPPING_BINDINGS
from port_action_keys import ACTION_KEY_BINDINGS
from port_battle_damage import (CURRENT_OPPONENT_BINDING, CURRENT_OPPONENT_SLOT, DAMAGE_BINDINGS,
                                DISPLAY_ORDER_BINDINGS, HEALING_BINDINGS, MONSTER_AI_BINDING, MONSTER_AI_SLOT)
from port_lookup_tables import TABLES
from port_map_objects import (ACTOR_HISTORY_BINDINGS, COMPANY_BINDINGS, MAP_OBJECT_BINDINGS, MAP_PALETTE_BINDINGS, MAP_PATH_BINDINGS,
                              MAP_PROPERTY_BINDINGS, MAP_TRIGGER_BINDINGS, MAP_VIEW_BINDINGS,
                              TRANSFER_LOCATION_BINDINGS)
from port_map_role_rows import ROLE_DRAW_ROWS_BINDING, ROLE_DRAW_ROWS_SLOT
from port_map_script_actor import MAP_SCRIPT_ACTOR_BINDING, MAP_SCRIPT_ACTOR_SLOT
from port_mechu_animation import MECHU_BINDINGS
from port_menu_arrays import (EQUIPMENT_SLIDE_BINDINGS, MENU_ARRAY_BINDINGS, MENU_ARRAY_RETIREMENTS,
                              MENU_ATTRIBUTE_BINDINGS, MENU_COMMON_IMAGES_BINDINGS, STORE_DIFFERENCE_BINDINGS,
                              TITLE_IMAGES_BINDINGS)
from port_menu_callbacks import (MENU_ENTRY_RECT_BINDING, MENU_ENTRY_RECT_SLOT, MENU_MEMBER_BINDINGS,
                                 UNUSED_MISSION_CURSOR_SLOT,
                                 menu_bindings, menu_function_bindings)
from port_menu_labels import (ATTRIBUTE_COMMAND_LABELS, BATTLE_COMMAND_LABELS, CHARGE_COMMAND_LABELS, MENU_LABELS,
                              SELECTED_COMMAND_LABELS, UNUSED_ITEM_NAMES_SLOT)
from port_menu_scrollbar import SCROLLBAR_BINDINGS
from port_monster_catalog import (COMPENDIUM_RACE_BINDING, COMPENDIUM_RACE_SLOT, MONSTER_CATALOG_BINDINGS,
                                  RACE_NAMES_BINDING, RACE_NAMES_SLOT)
from port_music_selection import MUSIC_SELECTION_BINDING, MUSIC_SELECTION_SLOT
from port_name_inputs import NAME_INPUT_BINDINGS
from port_objects import GHOST_STATE_TEXT_BINDING, GHOST_STATE_TEXT_SLOT
from port_overlay_animations import DIALOGUE_BUTTON_ANIMATIONS, OVERLAY_ANIMATION_NAMES
from port_mouse_cursor import MOUSE_CURSOR_BINDINGS
from port_battle_background_objects import BATTLE_BACKGROUND_OBJECT_BINDINGS
from port_battle_animations import BATTLE_ANIMATION_BINDINGS
from port_pixel_callbacks import PIXEL_CALLBACK_BINDINGS
from port_runtime import CALL_IMPORTS, DIRECT_OPERATIONS
from port_save_slots import GAME_FLAGS_BINDING, GAME_FLAGS_SLOT, GAME_VARIABLE_BINDING, GAME_VARIABLE_SLOT
from port_scalar_globals import SCALAR_GLOBALS
from port_surface_owners import SAVE_WALLPAPER_SLOTS
from port_talk_role_indices import MAP_ROLES_BINDING, MAP_ROLES_SLOT
from port_scene_animations import ACTOR_GLOBALS, RIVER_ANIMATION_BINDINGS, SCENE_ANIMATION_OBJECTS
from port_script_state import SCRIPT_BLOCKED_BINDINGS, SCRIPT_TRACE_BINDINGS
from port_weather_particles import WEATHER_PARTICLE_BINDINGS
from port_weather_paths import FOG_STRIP_BINDINGS, WEATHER_PATH_BINDINGS
from port_render_buffers import BATTLE_BACKDROP_BINDINGS, RENDER_BUFFER_BINDINGS, UNUSED_BATTLE_BACKDROP_SLOT
from scan_layouts import SCHEMA, catalog
from source_inputs import HERE, SWD_GOT_END, SWD_GOT_START, inputs, write_changed


GAME_LIBRARY = "libSWD3E.so"
CATALOG_NAME = "swd_got_slots.def"
RELOCATION_NAMES = {0: "NONE", 2: "ABS32", 21: "GLOB_DAT", 22: "JUMP_SLOT", 23: "RELATIVE"}
SYMBOL_KINDS = {1: "OBJECT", 2: "FUNCTION"}
EXISTING_NATIVE_DATA = {
    STACK_GUARD_SLOT[1]: "swd_stack_canary",
    0xdf4b4: "swd::random.cursor",
    0xdf4b8: "swd::random.pool",
    0xdf4bc: "swd::random.seed",
    0xdf4d8: "strings",
    MAP_ROLES_SLOT: MAP_ROLES_BINDING,
    0xdf808: "map_scale",
    0xdf844: "ReceiveFrame",
    0xdf848: "current_video",
    0xdf85c: "swd_music_finished",
    0xdf87c: "swd_sound_finished",
    0xdf8c4: "cache_limit",
    0xdf8c8: "swd_tsw_streams",
    0xdf8e4: "cached_bytes",
    0xdf920: "swd_act_streams",
    TSW_WORK_BUFFER_SLOT: TSW_WORK_BUFFER_BINDING,
    TSW_FRAME_SCRATCH_SLOT: TSW_FRAME_SCRATCH_BINDING,
    TSW_PALETTE_SLOT: TSW_PALETTE_BINDING,
    0xdfa2c: "swd_head_water",
    0xdfa30: "swd_release_water",
    0xdfb14: "swd_main_effect",
    0xe0240: "swd_fight_dialogue_stream",
    0xe03bc: "slots",
    KEEPER_ITEM_SLOT: KEEPER_ITEM_BINDING,
    GHOST_STATE_TEXT_SLOT: GHOST_STATE_TEXT_BINDING,
    MUSIC_SELECTION_SLOT: MUSIC_SELECTION_BINDING,
    0xe0c5c: "obb_entry",
}


def runtime_import_bindings():
    bindings = {}
    for symbol, (slot, _) in CALL_IMPORTS["swd"].items():
        operation = DIRECT_OPERATIONS[symbol.removeprefix("SDL_")]
        if symbol in {"cos", "sin", "floor", "sqrt", "tan", "sqrtf", "difftime"}:
            bindings[slot] = symbol
        elif call := re.search(r"\b(\w+)\(", operation):
            bindings[slot] = call[1]
    return bindings


@dataclass(frozen=True)
class GotSlot:
    offset: int
    relocation: str
    kind: str
    target: int
    size: int
    symbol: str


def read_got_catalog(path):
    row = re.compile(r'^SWD_GOT_SLOT\((0x[0-9a-f]+), (\w+), (\w+), (0x[0-9a-f]+), '
                     r'(0x[0-9a-f]+), ("(?:[^"\\]|\\.)*"), 0x[0-9a-f]+\)(?: // .*)?$')
    slots = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line or line.startswith("//"):
            continue
        if not (match := row.fullmatch(line)):
            raise ValueError(f"Unexpected GOT definition in {path}: {line}")
        offset, relocation, kind, target, size, symbol = match.groups()
        offset = int(offset, 16)
        slots[offset] = GotSlot(offset, relocation, kind, int(target, 16), int(size, 16), json.loads(symbol))
    if list(slots) != list(range(SWD_GOT_START, SWD_GOT_END, 4)):
        raise ValueError(f"Unexpected offsets in {path}")
    return slots


def read_original_got(elf):
    headers = sections(elf)
    string_section, = struct.unpack_from("<H", elf, 50)
    section_names = content(elf, headers[string_section])
    got = next(h for h in headers if name(section_names, h[0]) == ".got")
    if (got[3], got[3] + got[5]) != (SWD_GOT_START, SWD_GOT_END):
        raise ValueError("Unexpected bounds for the original Tianzhihen GOT")
    section_starts = {h[3]: name(section_names, h[0]) for h in headers if h[2] & 2 and h[5]}

    symtab = next(i for i, section in enumerate(headers) if section[1] == 11)
    strings = content(elf, headers[headers[symtab][6]])
    symbols = list(entries(content(elf, headers[symtab]), "IIIBBH"))
    by_address = defaultdict(list)
    for str_offset, value, size, info, _, defined in symbols:
        if str_offset and defined and info & 15 in SYMBOL_KINDS:
            by_address[value].append((SYMBOL_KINDS[info & 15], size, name(strings, str_offset)))
    relocations = {}
    for section in headers:
        if section[1] != 9 or section[6] != symtab:
            continue
        for offset, info in entries(content(elf, section), "II"):
            if SWD_GOT_START <= offset < SWD_GOT_END:
                if offset % 4 or offset in relocations:
                    raise ValueError(f"Unexpected GOT relocation at {offset:#x}")
                relocations[offset] = (info & 255, info >> 8)

    slots = {}
    for index, (word,) in enumerate(entries(content(elf, got), "I")):
        offset = SWD_GOT_START + 4 * index
        relocation, symbol_index = relocations.get(offset, (0, 0))
        if relocation == 0:
            kind, size, symbol = ("RAW" if word else "EMPTY"), 0, ""
            target = word
        elif relocation == 23:
            if symbol_index:
                raise ValueError(f"Relative GOT relocation has a symbol at {offset:#x}")
            target = word
            if named := by_address.get(target):
                kind, size, symbol = min(named, key=lambda item: item[2])
            elif target in section_starts:
                kind, size, symbol = "SECTION", 0, section_starts[target]
            else:
                executable = any(section[2] & 4 and section[3] <= (target & ~1) < section[3] + section[5]
                                 for section in headers)
                kind, size, symbol = ("CODE" if executable else "DATA"), 0, ""
        elif relocation in (2, 21, 22):
            str_offset, value, size, info, _, defined = symbols[symbol_index]
            target = value + (word if relocation == 2 else 0)
            symbol = name(strings, str_offset)
            if not defined:
                kind = "IMPORT"
            elif defined == 0xfff1:
                kind = "ABSOLUTE"
            else:
                kind = SYMBOL_KINDS.get(info & 15, "DATA")
        else:
            raise ValueError(f"Unsupported GOT relocation {relocation} at {offset:#x}")
        slots[offset] = GotSlot(offset, RELOCATION_NAMES[relocation], kind, target, size, symbol)
    return slots


def write_got_catalog(slots, image_path, lifted):
    native_bindings = {**fx_bindings(slots), **menu_bindings(slots), **PIXEL_CALLBACK_BINDINGS, **CURSOR_BINDINGS,
                       DISPLAY_OBJECT_SLOT: DISPLAY_OBJECT_BINDING,
                       CURRENT_OPPONENT_SLOT: CURRENT_OPPONENT_BINDING,
                       **{slot: f"swd_display_targets()->save_wallpapers[{index}]"
                          for slot, (_, index, _) in SAVE_WALLPAPER_SLOTS.items()},
                       **EXISTING_NATIVE_DATA, **runtime_import_bindings(),
                       **{slot: binding for slot, (_, _, binding) in FONT_GOT_BINDINGS.items()},
                       FONT_TEXT_SLOT: FONT_TEXT_BINDING,
                       DRAWING_DEVICE_SLOT: DRAWING_DEVICE_BINDING,
                       INPUT_DEVICE_SLOT: INPUT_DEVICE_BINDING,
                       GHOST_TIMER_SLOT: GHOST_TIMER_BINDING,
                       FOOD_SELECTION_SLOT: "swd_ghost_food_selection",
                       **{slot: binding for slot, (_, binding, _) in (FONT_RECEIVERS | AUDIO_RECEIVERS).items()},
                       SCREEN_ROWS_SLOT: SCREEN_ROWS_BINDING,
                       X_SLOPE_SLOT: X_SLOPE_BINDING,
                       **{slot: binding for slot, (_, binding, _) in SCALE_POSITION_SLOTS.items()},
                       **{slot: f"swd_overlay_colors.{field}" for slot, (_, field, _, _) in OVERLAY_COLOR_SLOTS.items()},
                       MENU_ENTRY_RECT_SLOT: MENU_ENTRY_RECT_BINDING,
                       **{slot: binding for slot, (_, binding, _, _) in MENU_MEMBER_BINDINGS.items()},
                       **{slot: binding for slot, (_, binding, _, _) in
                          (ATTACK_EFFECT_BINDINGS | BATTLE_COUNTER_BINDINGS | BATTLE_HUD_BINDINGS |
                           BATTLE_ROLL_MENU_BINDINGS | BOTTLE_SLOT_BINDINGS | COMMAND_BUTTON_BINDINGS |
                           EQUIPMENT_CURSOR_BINDINGS | EQUIPMENT_HELP_BINDINGS | EQUIPMENT_LIST_BINDINGS |
                           REJECTED_EQUIPMENT_BINDINGS |
                           LIVE_STOCK_CURSOR_BINDINGS | LIVE_STOCK_LIST_BINDINGS | STORE_CURSOR_BINDINGS |
                           STORE_INVENTORY_BINDINGS | STORE_STOCK_BINDINGS |
                           COMPENDIUM_BINDINGS | GHOST_MAGIC_BINDINGS | GHOST_FOOD_BINDINGS |
                           MAGIC_MENU_KIND_BINDINGS | MAGIC_MENU_CURSOR_BINDINGS |
                           MAGIC_MENU_VISIBLE_BINDINGS | MAGIC_MENU_ITEMS_BINDINGS | ROLE_MAGIC_BINDINGS |
                           INVENTORY_MENU_CURSOR_BINDINGS | INVENTORY_MENU_ITEMS_BINDINGS | PRIMARY_INVENTORY_BINDINGS |
                           EQUIPPED_ITEM_BINDINGS | BATTLE_PROGRESS_BINDINGS | ROLE_STORAGE_BINDINGS |
                           ENCOUNTER_COUNT_BINDINGS | EXPLOSION_BINDINGS |
                           ITEM_FAME_BINDINGS | ROOT_BUTTON_BINDINGS | TOGGLE_BUTTON_BINDINGS | WEAPON_FAME_BINDINGS |
                           GHOST_WALL_BINDINGS | LEVEL_UP_BINDINGS |
                           EQUIPMENT_SLIDE_BINDINGS | MENU_ARRAY_BINDINGS | MENU_ATTRIBUTE_BINDINGS |
                           MENU_COMMON_IMAGES_BINDINGS |
                           NAME_INPUT_BINDINGS | SCROLLBAR_BINDINGS |
                           STORE_DIFFERENCE_BINDINGS | TITLE_IMAGES_BINDINGS | BATTLE_BACKDROP_BINDINGS |
                           BATTLE_STORAGE_BINDINGS | BATTLE_BACKGROUND_OBJECT_BINDINGS | BATTLE_ANIMATION_BINDINGS |
                           GHOST_STORAGE_BINDINGS |
                           SWIMMING_BINDINGS).items()},
                       **{slot: binding for slot, (_, binding, _, _) in
                          (MENU_LABELS | BATTLE_COMMAND_LABELS | CHARGE_COMMAND_LABELS | ATTRIBUTE_COMMAND_LABELS |
                           SELECTED_COMMAND_LABELS).items()},
                       **{slot: f"swd_screen_shake.{field}" for slot, (_, field, _) in SCREEN_SHAKE.items()},
                       **{slot: name for slot, (_, name) in GIG_POSITIONS.items()},
                       **{slot: name for slot, (_, name, _) in SCENE_ANIMATION_OBJECTS.items()},
                       **{slot: name for slot, (_, name, _, _) in ACTOR_GLOBALS.items()},
                       **{slot: name for slot, (_, name, _) in MENU_ANIMATION_BINDINGS.items()},
                       **TEXT_BUFFER_NAMES,
                       **OVERLAY_ANIMATION_NAMES,
                       **{slot: binding for slot, (_, binding, _, _) in DIALOGUE_BUTTON_ANIMATIONS.items()},
                       **{slot: binding for slot, (_, binding, _, _) in MOUSE_CURSOR_BINDINGS.items()},
                       **{slot: name for slot, (_, name, _) in RIVER_ANIMATION_BINDINGS.items()},
                       **{slot: name for slot, (_, name, _) in (SCRIPT_TRACE_BINDINGS | SCRIPT_BLOCKED_BINDINGS).items()},
                       **{slot: name for slot, (_, name, _) in WALK_BOUNDS.items()},
                       **{slot: name for slot, (_, name, _) in FRAME_BUFFERS.items()},
                       **{slot: name for slot, (_, name, _, _) in WEATHER_PARTICLE_BINDINGS.items()},
                       **{slot: name for slot, (_, name, _) in WEATHER_PATH_BINDINGS.items()},
                       **{slot: name for slot, (_, name, _, _) in (FOG_STRIP_BINDINGS | RENDER_BUFFER_BINDINGS).items()},
                       **{slot: name for slot, (_, name, _, _) in KEY_MAPPING_BINDINGS.items() if name},
                       PIXEL_MASK_SLOT: PIXEL_MASK_BINDING,
                       FILE_SCRATCH_SLOT: FILE_SCRATCH_BINDING,
                       FILE_PATHS_SLOT: FILE_PATHS_BINDING,
                       MAPPING_PATH_SLOT: MAPPING_PATH_BINDING,
                       **{slot: binding for slot, (_, binding, _) in TSW_LOADING_BINDINGS.items()},
                       **{slot: binding for slot, (_, binding, _) in ACT_INDEX_BINDINGS.items() if binding},
                       **{slot: binding for slot, (_, binding, _) in ACT_CACHE_BINDINGS.items() if binding},
                       **{slot: binding for slot, (_, binding, _, _) in
                          (MAP_OBJECT_BINDINGS | MAP_PROPERTY_BINDINGS | MAP_TRIGGER_BINDINGS |
                           MAP_PALETTE_BINDINGS | MAP_PATH_BINDINGS | MAP_VIEW_BINDINGS |
                           TRANSFER_LOCATION_BINDINGS | COMPANY_BINDINGS | ACTOR_HISTORY_BINDINGS).items()},
                       **{slot: f"swd_mechu.{field}" for slot, (_, field, _, _) in MECHU_BINDINGS.items()},
                       ROLE_DRAW_ROWS_SLOT: ROLE_DRAW_ROWS_BINDING,
                       MAP_SCRIPT_ACTOR_SLOT: MAP_SCRIPT_ACTOR_BINDING,
                       COMPANY_PATH_SLOT: COMPANY_PATH_BINDING,
                       **{slot: name for slot, (_, name, _, _) in
                          (ROLE_PATH_BINDINGS | MAP_LAYER_BINDINGS | MAP_RESOURCE_BINDINGS |
                           MAP_DATA_BINDINGS | SAVE_STATE_BINDINGS | BATTLE_SPELL_BINDINGS |
                           TEXT_PALETTE_BINDINGS | ROLE_ICON_BINDINGS | SELECTED_ROLE_BINDINGS |
                           ACTION_KEY_BINDINGS).items()},
                       **{slot: receiver for slot, (_, receiver) in FILE_RECEIVERS.items() if receiver},
                       GAME_FLAGS_SLOT: GAME_FLAGS_BINDING,
                       GAME_VARIABLE_SLOT: GAME_VARIABLE_BINDING,
                       **{slot: f"swd_battle_count_bars[].{field}" for slot, (_, _, field) in COUNT_BAR_FIELDS.items()},
                       **{slot: f"swd_battle_count_bars[].{field}"
                          for slot, (_, field) in COUNT_BAR_ANIMATION_FIELDS.items()},
                       COUNT_BAR_FLASH_SLOT: COUNT_BAR_FLASH_BINDING,
                       EFFECT_HIT_SLOT: EFFECT_HIT_BINDING,
                       EXTENDED_COMMAND_IDS_SLOT: EXTENDED_COMMAND_IDS_BINDING,
                       **{slot: binding for slot, (_, binding, _, _) in DIALOG_BUTTON_BINDINGS.items()},
                       **{slot: f"swd_battle_number_roll.{field}"
                          for slot, (_, _, _, field) in NUMBER_ROLL_BINDINGS.items()},
                       **{slot: f"swd_battle_menu_bar.{field}" for slot, (_, field, _) in MENU_BAR_FIELDS.items()},
                       **{slot: f"swd_battle_drops[].{field}" for slot, (_, field, _, _) in BATTLE_DROP_BINDINGS.items()},
                       **{slot: f"swd_battle_damage.{field}"
                          for slot, (_, field, _, _) in (DAMAGE_BINDINGS | HEALING_BINDINGS | DISPLAY_ORDER_BINDINGS |
                                                         HIT_BINDINGS).items()},
                       MONSTER_AI_SLOT: MONSTER_AI_BINDING,
                       FLOATING_MESSAGES_SLOT: FLOATING_MESSAGES_BINDING,
                       TEXT_RECORD_SLOT: TEXT_RECORD_BINDING,
                       DEBUG_TEXT_SLOT: DEBUG_TEXT_BINDING,
                       SPARK_SLOT: SPARK_BINDING,
                       CURVE_POINTS_SLOT: CURVE_POINTS_BINDING,
                       MONSTER_COMMAND_TYPES_SLOT: MONSTER_COMMAND_TYPES,
                       PARTY_COMMAND_TYPES_SLOT: PARTY_COMMAND_TYPES,
                       **{slot: name for slot, (_, name, _, _) in
                          (COMMAND_QUEUE_BINDINGS | MESSAGE_QUEUE_BINDINGS | FIELD_RECORD_BINDINGS |
                           MONSTER_PLACEMENT_BINDINGS | PARTY_PLACEMENT_BINDINGS | SKILL_NAME_BINDINGS |
                           BATTLE_ACTION_NAME_BINDINGS | BATTLE_DIALOGUE_SPEAKER_BINDINGS | DIALOGUE_MESSAGE_BINDINGS |
                           LEVEL_STAT_BINDINGS | FUNNEL_EMITTER_BINDINGS | PLAYING_ANIMATION_BINDINGS |
                           MAP_EFFECT_BINDINGS).items()},
                       **{slot: f"swd_monster_catalog[].{field}"
                          for slot, (_, field, _) in MONSTER_CATALOG_BINDINGS.items()},
                       COMPENDIUM_RACE_SLOT: COMPENDIUM_RACE_BINDING,
                       RACE_NAMES_SLOT: RACE_NAMES_BINDING,
                       **{slot: fields[1] for slot, fields in BLIT_GLOBALS.items()},
                       **{slot: f"swd_game_state.{fields[0].split('.')[0]}"
                          for slot, (_, _, fields, _, _) in GLOBALS.items()},
                       **{slot: fields[2] for slot, fields in ROLE_BUFFERS.items()},
                       **{slot: f"swd_lookup_{table}" if table else "crc32"
                          for _, _, slot, table, _, _ in TABLES}}
    menu_functions = menu_function_bindings(lifted)
    with sqlite3.connect(":memory:") as db:
        db.executescript(SCHEMA)
        module = catalog(db, image_path, lifted)["swd"]
    rows = [
        "// Generated from the pinned ARMv7 ELF and the checked-in game image.",
        "// SWD_GOT_SLOT(slot, relocation, kind, original_target, symbol_size, symbol, image_word)",
        "// Internal targets are original module offsets. SECTION names come from the ELF section headers.",
        "// An empty symbol marks an unidentified target or an empty slot.",
        "// image_word is the current initialized value. A zero does not encode access counts.",
        "// A native binding records a verified direct C/C++ reference.",
        "// A removed binding records the reason the old reference was eliminated.",
        "",
    ]
    for offset, slot in slots.items():
        word = int.from_bytes(bytes(module.initial.get(offset + i, 0) for i in range(4)), "little")
        symbol = json.dumps(slot.symbol, ensure_ascii=True)
        binding = ""
        if word == 0:
            native = native_bindings.get(offset) or SCALAR_GLOBALS.get(slot.symbol)
            if not native and slot.kind == "FUNCTION":
                native = menu_functions.get(slot.target)
            if offset == UNUSED_ROLE_EFFECT_PREDECESSOR_SLOT:
                binding = " // removed: write-only role effect predecessor"
            elif offset in RECALL_CACHE_SLOTS:
                binding = " // removed: unreferenced RecallMagic1 frame queue"
            elif native:
                binding = f" // native: {native}"
            elif slot.kind == "IMPORT" and RETIRED_IMPORTS.get(("swd", offset)) == slot.symbol:
                binding = " // removed: original import slot"
            elif offset in EXIT_DESTRUCTOR_POOLS:
                binding = " // removed: ELF exit registration"
            elif offset == MOD_PATH_SLOT:
                binding = " // removed: empty GetModPath prefix"
            elif offset == BACK_PRESSED_SLOT:
                binding = " // removed: Java BackPressed callback"
            elif offset == UNUSED_MISSION_CURSOR_SLOT:
                binding = " // removed: write-only mission menu cursor"
            elif offset == WORK_MENU_SLOT:
                binding = " // removed: write-only work-menu descriptor"
            elif offset == APK_EXIT_STREAM_SLOT:
                binding = " // removed: unused APK exit stream"
            elif offset == LZO_COPYRIGHT_SLOT:
                binding = " // removed: unused LZO metadata accessor"
            elif offset == IAP_TIMER_SLOT:
                binding = " // removed: unused purchase timer"
            elif offset == FPS_TIMER_SLOT:
                binding = " // removed: unused FPS timer"
            elif offset in RETIRED_MEDIA_OBJECTS:
                binding = f" // removed: {RETIRED_MEDIA_OBJECTS[offset][3]}"
            elif offset in MENU_ARRAY_RETIREMENTS:
                binding = f" // removed: {MENU_ARRAY_RETIREMENTS[offset]}"
            elif offset in EQUIPMENT_SNAPSHOT_RETIREMENTS:
                binding = f" // removed: {EQUIPMENT_SNAPSHOT_RETIREMENTS[offset]}"
            elif offset == UNUSED_MENU_BUTTONS_SLOT:
                binding = " // removed: unreferenced main menu buttons and destructor"
            elif offset in FILE_RECEIVERS:
                binding = " // removed: unused cFILE receiver"
            elif offset in ACT_INDEX_BINDINGS:
                binding = " // removed: native ACT index traversal"
            elif offset in ACT_CACHE_BINDINGS:
                binding = " // removed: native ACT cache traversal or return value"
            elif offset in KEY_MAPPING_BINDINGS:
                binding = " // removed: unused key menu scratch value"
            elif offset in (*EXCEPTION_SECTION_SLOTS, *LEGACY_RTTI_SLOTS) or (
                    slot.kind in ("FUNCTION", "CODE") and (slot.target & ~1) in REMOVED_EXCEPTIONS):
                binding = " // removed: ARM exception runtime"
            elif slot.kind in ("FUNCTION", "CODE") and (slot.target & ~1) in REMOVED_ENTRIES["swd"]:
                binding = " // removed: old function entry"
            elif offset in RETIRED_ANIMATION_SLOTS:
                binding = " // removed: old animation cache"
            elif offset in RESET_ONLY_BATTLE_OBJECTS or offset in (UNUSED_ITEM_NAMES_SLOT, UNUSED_BATTLE_BACKDROP_SLOT):
                binding = " // removed: only written during battle reset"
            elif offset == UNUSED_MONSTER_TEAM_SLOT:
                binding = " // removed: unused monster team output"
            elif offset == UNUSED_TEXT_SCRATCH_SLOT:
                binding = " // removed: unreferenced text scratch buffer"
            elif offset in RETIRED_STREAM_SLOTS:
                binding = " // removed: old file stream storage"
            elif slot.kind == "EMPTY":
                binding = " // removed: empty original slot"
        rows.append(f"SWD_GOT_SLOT({offset:#08x}, {slot.relocation}, {slot.kind}, "
                    f"{slot.target:#010x}, {slot.size:#x}, {symbol}, {word:#010x}){binding}")
    write_changed(lifted / CATALOG_NAME, ("\n".join(rows) + "\n").encode("utf-8"))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apk", type=Path, help="Read the original GOT definitions from this APK")
    parser.add_argument("--image", default=HERE / "static_images.cpp", type=Path)
    parser.add_argument("--lifted", default=HERE / "lifted", type=Path)
    args = parser.parse_args()
    slots = (read_original_got(inputs(args.apk)[GAME_LIBRARY]) if args.apk
             else read_got_catalog(args.lifted / CATALOG_NAME))
    write_got_catalog(slots, args.image, args.lifted)
