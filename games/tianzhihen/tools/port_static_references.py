"""Fold verified reads of the original read-only address slots."""

from collections import defaultdict
import re
import sqlite3
import struct

from bind_imports import STACK_GUARD_SLOT
from layout_ir import COMMENT, OPERATION, split_arguments
from port_animation_cache import (port_act_cache, port_act_index, port_tsw_frame_scratch,
                                  port_tsw_loading_storage, port_tsw_work_buffer)
from port_battle_items import port_battle_drops, port_keeper_item
from port_battle_spells import port_battle_spells
from port_battle_storage import port_battle_storage, port_ghost_storage
from port_swimming import port_swimming
from port_menu_animations import port_menu_animations
from port_battle_roles import (port_battle_count_bars, port_battle_menu_bar, port_battle_number_roll,
                               port_battle_effect_hit, port_count_bar_animation, port_count_bar_flash,
                               port_extended_command_ids,
                               retire_monster_team_output, retire_reset_only_battle_objects)
from port_display import (port_display_banners, port_display_configuration, port_display_controls, port_display_dimensions,
                          port_display_object, port_frame_buffers, port_gig_positions, port_overlay_colors, port_pixel_masks,
                          port_scale_locations, port_screen_rows, port_screen_shake, port_system_menu_tabs,
                          port_walk_bounds, port_x_slope)
from port_dialog_buttons import port_dialog_buttons
from port_exceptions import (EXCEPTION_SECTION_POOLS, EXCEPTION_SECTION_SLOTS, LEGACY_EXCEPTION_CODE,
                             LEGACY_RTTI_DATA, LEGACY_RTTI_SLOTS, NATIVE_EXCEPTIONS)
from port_files import port_file_receivers, port_file_scratch
from port_fx_callbacks import FX_CALLBACK_SLOTS, FX_TABLE_SLOT, port_fx_callbacks
from port_globals import BLIT_GLOBALS, port_blit_globals
from port_got_slots import (MOD_PATH_SLOT, port_audio_managers, port_drawing_device, port_font_name_slots, port_font_receivers,
                            port_font_text_buffer, port_ghost_timer, port_input_device, port_mod_path_prefix,
                            port_unused_fps_timer, port_unused_media_objects, retired_apk_exit_stream_regions,
                            retired_back_pressed_regions,
                            retired_callback_regions, retired_cursor_regions,
                            retired_iap_timer_regions, retired_lzo_copyright_regions, unused_got_regions)
from port_lookup_tables import LOOKUP_RETIRED_POOLS, TABLES
from port_key_mapping import port_key_mapping
from port_action_keys import port_action_keys
from port_file_paths import port_file_paths, port_mapping_path
from port_map_objects import (port_actor_history, port_company_members, port_map_objects, port_map_palette, port_map_path,
                              port_map_properties, port_map_triggers, port_map_view_bounds, port_transfer_locations)
from port_mechu_animation import port_mechu_animation
from port_menu_callbacks import port_menu_callbacks, port_menu_entry_rect, port_menu_members, retire_unused_mission_cursor
from port_battle_counters import port_battle_counters, port_explosion_state, port_level_up_counters
from port_attack_effects import port_attack_effects
from port_battle_recall_cache import retire_recall_frame_queue
from port_encounter_counts import port_encounter_counts
from port_weapon_fame import port_weapon_fame
from port_item_fame import port_item_fame
from port_battle_toggle_buttons import (port_battle_toggle_buttons, port_root_dialog_buttons,
                                        retire_unused_main_menu_buttons)
from port_battle_command_buttons import port_battle_command_buttons
from port_battle_roll_menu import port_battle_roll_menu
from port_bottle_slots import port_bottle_slots
from port_equipment_list import port_equipment_list, port_equipment_rejections
from port_live_stock_list import port_live_stock_list
from port_store_inventory import port_store_cursor, port_store_inventory, port_store_stock
from port_live_stock_cursor import port_equipment_help_item, port_equipment_item_cursor, port_live_stock_cursor
from port_battle_hud import port_battle_hud
from port_company_paths import port_company_paths
from port_compendium_state import port_compendium_state
from port_ghost_magic import port_ghost_magic
from port_ghost_food import port_ghost_food
from port_magic_menu import port_magic_menu_cursor, port_magic_menu_items, port_magic_menu_kinds, port_magic_menu_visible_count
from port_inventory_menu import port_inventory_menu_cursor, port_inventory_menu_items
from port_role_magic import port_role_magic
from port_primary_inventory import port_primary_inventory
from port_equipped_items import port_equipped_items
from port_role_battle_progress import port_role_battle_progress
from port_main_role_fields import port_main_role_fields
from port_main_role_storage import port_main_role_storage
from port_ghost_walls import port_ghost_walls
from port_map_role_rows import port_map_role_rows
from port_map_role_paths import port_map_role_paths
from port_map_role_pool import port_map_role_pool
from port_map_role_position import port_map_role_position, port_map_role_position_readers
from port_map_role_scripts import port_map_role_scripts
from port_live_role_animation import port_live_role_animation
from port_native_role_lifecycle import (port_native_role_lifecycle, port_role_company_indices,
                                       port_role_map_instances, port_role_mouse_talk, port_role_movement_indices, port_role_paint_indices,
                                       port_role_path_references, port_role_script_movement)
from port_map_role_collision import (
    port_collision_ring,
    port_map_role_collision,
    port_map_role_collision_fields,
    port_map_role_collision_receivers,
)
from port_role_animation_receiver import port_role_animation_receiver
from port_role_overhead import port_role_overhead
from port_role_draw_nodes import port_refresh_role_draw_node, port_role_draw_nodes
from port_role_interaction import port_role_interaction
from port_talk_role_indices import (port_talk_role_indices, retire_role_address_data,
                                   retire_role_dispatch_wrappers)
from port_role_sound import port_role_sound
from port_role_identity import port_role_identity
from port_map_script_actor import port_map_script_actor
from port_map_data import port_map_data
from port_map_layers import port_map_layers
from port_map_resources import port_map_resources
from port_menu_arrays import (port_equipment_menu_slide, port_menu_arrays, port_menu_attribute_values,
                              port_menu_common_images, port_store_differences, port_title_image_storage,
                              retire_unused_menu_arrays, retire_unused_name_and_title_storage)
from port_menu_scrollbar import port_menu_scrollbar
from port_name_inputs import port_name_inputs
from port_menu_labels import (port_attribute_command_labels, port_battle_command_labels,
                              port_charge_command_labels, port_menu_labels, port_selected_command_labels)
from port_monster_catalog import port_compendium_race_ids, port_monster_catalog, port_race_names
from port_music_selection import port_music_selection
from port_objects import GHOST_STATE_TEXT_SLOT
from port_pixel_callbacks import CALLBACK_SLOTS, port_pixel_callbacks
from port_save_slots import TIMESTAMP_TEMPLATE, TIMESTAMP_TEMPLATE_ADDRESS, port_game_flags, port_game_variables
from port_save_state import port_save_state
from port_text_palette import port_text_palette
from port_text_buffers import (port_battle_action_names, port_battle_dialogue_speaker, port_skill_names,
                               port_text_buffers, retire_unused_text_scratch)
from port_overlay_animations import port_dialogue_button_animations, port_overlay_animations
from port_mouse_cursor import port_mouse_cursor
from port_battle_background_objects import port_battle_background_objects
from port_battle_animations import port_battle_animations
from port_role_menu_icons import port_role_menu_icons, port_selected_menu_role
from port_scalar_globals import port_scalar_globals
from port_result_outputs import port_result_outputs
from port_render_buffers import port_battle_backdrop, port_render_buffers
from port_battle_damage import (port_battle_damage, port_battle_display_order, port_battle_healing,
                                port_battle_script_outputs, port_current_opponent, port_monster_ai_commands)
from port_battle_command_queues import port_battle_command_queues
from port_battle_hit import port_battle_hit
from port_battle_command_types import port_monster_command_types, port_party_command_types
from port_battle_message_queues import port_battle_message_queues
from port_battle_field_record import port_battle_field_record
from port_battle_actor_placements import port_monster_placements, port_party_placements
from port_level_stats import port_level_stats
from port_floating_messages import port_floating_messages
from port_dialogue_text_records import port_debug_text, port_dialogue_text_records
from port_dialogue_messages import port_dialogue_messages
from port_funnel_particles import port_funnel_particles
from port_playing_animations import port_playing_animations
from port_map_effects import port_map_effects
from port_sparks import port_sparks
from port_battle_curve_points import port_battle_curve_points
from port_surface_owners import port_save_wallpapers
from port_scene_animations import port_actor_globals, port_river_animation, port_scene_animations
from port_script_state import port_script_blocked_messages, port_script_trace
from port_weather_particles import port_weather_particles
from port_weather_paths import port_fog_strips, port_weather_paths
from port_static_branches import port_static_branches, read_word
from scan_layouts import BYTES, SCHEMA, SECTION, catalog, scan
from source_inputs import SWD_GOT_END, SWD_GOT_START, write_changed


# These loads combine a displacement with the GOT base carried across a
# frame spill or a call. Each entry records the operand and its traced slot.
STACK_GOT_LOADS = {
    # arlePak stores the GOT base at SP + 0x1c before choosing a packing mode.
    0x3114c: ("(r1 + r3)", 0xdf534),
    0x31174: ("(r7 + r1)", 0xdf538),
    0x3117c: ("(r7 + r2)", 0xdf53c),
    0x31308: ("(r1 + r3)", 0xdf534),
    0x3132e: ("(r7 + r0)", 0xdf538),
    0x31336: ("(r7 + r1)", 0xdf540),
    0x3133a: ("(r7 + r2)", 0xdf544),
    0x31358: ("(r7 + r3)", 0xdf53c),
    # Blit_PS_Normal spills the base at 0x33e66, after earlier uses of the slot.
    0x33e88: ("(r8 + r3)", 0xdf6c8),
    0x33e8e: ("(r8 + r2)", 0xdf698),
    0x33ea4: ("(r8 + r2)", 0xdf6cc),
    0x33eda: ("(r8 + r2)", 0xdf6d4),
    0x33ede: ("(r8 + r5)", 0xdf6d0),
    0x33f00: ("(r8 + r7)", 0xdf6d8),
    0x33fe2: ("(r8 + r12)", 0xdf6dc),
    # The shadow blitters keep DT_PLTGOT in r9 across the deque constructor.
    0x4229a: ("(r9 + r0)", 0xdf688),
    0x422c6: ("(r9 + r3)", 0xdf684),
    0x42a52: ("(r9 + r0)", 0xdf688),
    0x42a7c: ("(r9 + r3)", 0xdf684),
    # The battle script restores DT_PLTGOT at 0x5b3fa before loading the key.
    0x5b466: ("(r11 + r3)", 0xdf4e4),
    0x6ec02: ("(r9 + r0)", 0xdfb08),  # MagicItemName
    0x6fef0: ("(r4 + r7)", 0xdfc58),  # ActiveMan
    0xb1d5c: ("(r4 + r0)", 0xe08e0),  # TotalProp
    # The opening script saves DT_PLTGOT at 0xc3d46 for the font setup.
    0xc44e6: ("(r8 + r2)", 0xdf7ac),  # SysWidth
    0xc44ea: ("(r8 + r3)", 0xdf7b0),  # SysHeight
    # The map frame saves r11 at 0xc9baa and restores it at 0xc9d9c.
    0xc9e7c: ("(r11 + r3)", 0xe0c0c),  # gMapLayCycle
    0xc9ea4: ("(r11 + r0)", 0xe0c10),  # mLayerInc
}
FONT_NAME_SLOTS = (0xe1a44, 0xe1a48)
UNUSED_CACHE_FILENAME_SLOT = 0xe6714
# These epilogues dereference the canary address saved in their own frame.
# The address trace drops caller-frame values across calls and aliased stores.
SAVED_CANARY_READS = frozenset((
    0x307c2, 0x30914, 0x4e14a, 0x506d0, 0x511da, 0x52b3e, 0x53b0c,
    0x73936, 0x73df8, 0x74174, 0x744e8, 0x74e5e, 0x761aa, 0x76470, 0x765c0,
    0x771e8, 0x774ac, 0x77d28, 0x78990, 0x78c98, 0x79004, 0x7968e, 0x79b06,
    0x79ef6, 0x98fc2, 0x9997a, 0x9b938, 0xb7490, 0xb9f04, 0xba358, 0xba900,
    0xc44fc, 0xc88c0, 0xc8fe2, 0xca946, 0xcce6c,
))


def original_value(module, offset):
    if (module.name, offset) == STACK_GUARD_SLOT:
        return "swd_stack_canary"
    if offset == 0xe1a48:
        return "swd_game_offset(swd_default_font_name)"
    value = read_word(module.initial, offset, 4)
    if module.base <= value < module.base + module.size:
        target = value - module.base
        names = module.globals.get(target)
        label = f" /* {names[0]} */" if names and re.fullmatch(r"[A-Za-z_]\w*", names[0]) else ""
        return f"(B + {target:#x}u){label}"
    return f"{value:#x}u"


def fold_got_loads(db, module, lifted, check_stack_slots):
    by_file = defaultdict(lambda: defaultdict(list))
    stack_sites = set()
    canary_sites = set()
    for file, line, pc, op, raw, origin, offset in db.execute("""
        SELECT f.file, m.line, m.pc, m.operation, m.raw_address, m.origin, m.offset
        FROM memory m JOIN functions f USING(function)
        ORDER BY f.file, m.line, m.rowid
    """):
        value = None
        if check_stack_slots and pc in STACK_GOT_LOADS:
            operand, offset = STACK_GOT_LOADS[pc]
            if op != "LD32" or raw != operand:
                raise ValueError(f"Changed stack-derived address-table instruction at {pc:#x}")
            stack_sites.add(pc)
            origin = "module"
        if check_stack_slots and pc in SAVED_CANARY_READS:
            if op != "LD32" or not re.fullmatch(r"\(r\d+ \+ 0x0u\)", raw):
                raise ValueError(f"Changed saved-canary access at {pc:#x}")
            canary_sites.add(pc)
            origin, offset = "module", STACK_GUARD_SLOT[1]
        if origin == "module" and (SWD_GOT_START <= offset < SWD_GOT_END or offset in FONT_NAME_SLOTS):
            if op != "LD32" or offset % 4:
                raise ValueError(f"Unexpected access to the read-only address table at {file}:{line}")
            value = original_value(module, offset)
        by_file[file][line].append((op, raw, value))
    if check_stack_slots and stack_sites != STACK_GOT_LOADS.keys():
        raise ValueError("Missing stack-derived address-table instructions")
    if check_stack_slots and canary_sites != SAVED_CANARY_READS:
        raise ValueError("Missing saved-canary instructions")

    rewritten = 0
    for file, lines in by_file.items():
        path = lifted / file
        source = path.read_text(encoding="utf-8").splitlines(keepends=True)
        for number, accesses in lines.items():
            if not any(value is not None for _, _, value in accesses):
                continue
            line = source[number - 1]
            masked = COMMENT.sub(lambda match: " " * len(match[0]), line)
            macros = [m for m in OPERATION.finditer(masked)
                      if m[1] not in ("CALL", "CALLX", "SVC", "EXIT", "UNSUP")]
            for match, (op, operand, value) in reversed(list(zip(macros, accesses, strict=True))):
                if value is None:
                    continue
                address, = split_arguments(masked, match.end())
                if (match[1], address) != (op, operand):
                    raise ValueError(f"Changed address-table instruction at {file}:{number}")
                # The proven operand is pure arithmetic on registers. Do not
                # drop a nested load or any side effect when folding a read.
                if not re.fullmatch(r"[rB0-9a-fx+() <>*u-]+", address):
                    raise ValueError(f"Non-arithmetic address-table operand at {file}:{number}")
                depth = 1
                end = match.end()
                while depth:
                    depth += (masked[end] == "(") - (masked[end] == ")")
                    end += 1
                line = line[:match.start()] + value + line[end:]
                rewritten += 1
            source[number - 1] = line
        updated = "".join(source)
        if ("swd_stack_canary" in updated or "swd_default_font_name" in updated) and '#include "swd_runtime.h"' not in updated:
            updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_runtime.h"\n', 1)
        write_changed(path, updated.encode("utf-8"))
    return rewritten


def omit_converted_data(image_path, lifted, regions):
    source = image_path.read_text(encoding="utf-8")
    sections = {section[1]: section for section in SECTION.finditer(source)}
    contents = sections["swd_contents"]
    symbols = sections.get("swd_exports")
    converted = {byte for start, size in regions for byte in range(start, start + size)}
    references = BYTES.findall(contents[2])
    next_index = 1 + max(int(key.rsplit("_", 1)[1]) for _, key in references)
    declarations = []
    runs = []
    for literal_address, key in references:
        segment = sections[key]
        data = bytes.fromhex(" ".join(re.findall(r"0x([0-9a-f]{2})\b", segment[2])))
        address = int(literal_address, 16)
        if not any(data):
            continue
        removed = sorted(byte - address for byte in converted.intersection(range(address, address + len(data))))
        if not removed:
            declarations.append(segment[0])
            runs.append((address, key))
            continue

        start = 0
        fragment_key = key
        for end in [*removed, len(data)]:
            fragment = data[start:end]
            if any(fragment):
                rows = [", ".join(f"0x{byte:02x}" for byte in fragment[i:i + 24])
                        for i in range(0, len(fragment), 24)]
                declarations.append(f"constexpr std::uint8_t {fragment_key}[] = {{\n" + ",\n".join(rows) + "\n};")
                runs.append((address + start, fragment_key))
                fragment_key = f"swd_data_{next_index}"
                next_index += 1
            start = end + 1

    first = sections[references[0][1]].start()
    new_contents = "constexpr StaticBytes swd_contents[] = {\n"
    new_contents += "\n".join(f"    {{{address:#x}, {key}}}," for address, key in runs) + "\n};"
    tail = source[contents.end():]
    if symbols is not None:
        symbol_marker = "// Symbol metadata for scan_layouts.py.\n[[maybe_unused]] "
        symbol_start = symbols.start() - len(symbol_marker)
        if source[symbol_start:symbols.start()] != symbol_marker:
            raise ValueError("Unexpected static symbol metadata")
        tail = source[contents.end():symbol_start] + source[symbols.end():].lstrip("\n")
        write_changed(lifted / "swd_static_symbols.txt", (symbols[2] + "\n").encode("utf-8"))
    updated = source[:first] + "\n\n".join(declarations) + "\n\n" + new_contents + tail
    write_changed(image_path, updated.encode("utf-8"))


def legacy_rtti_regions(module):
    def retired_target(offset):
        entry = offset & ~1
        return offset in LEGACY_RTTI_DATA or (entry in LEGACY_EXCEPTION_CODE and entry not in NATIVE_EXCEPTIONS)

    slots = {offset for offset in module.initial if offset % 4 == 0 and
             offset not in LEGACY_RTTI_DATA and offset not in LEGACY_EXCEPTION_CODE and
             retired_target(read_word(module.initial, offset, 4) - module.base)}
    if slots != set(LEGACY_RTTI_SLOTS):
        raise ValueError(f"Unexpected external references to old RTTI: {sorted(map(hex, slots))}")
    return {
        (LEGACY_RTTI_DATA.start, len(LEGACY_RTTI_DATA)),
        (LEGACY_EXCEPTION_CODE.start, LEGACY_EXCEPTION_CODE.stop - LEGACY_EXCEPTION_CODE.start),
        *((slot, 4) for slot in slots),
    }


def port_static_references(lifted, image_path, got):
    with sqlite3.connect(":memory:") as db:
        db.executescript(SCHEMA)
        module = catalog(db, image_path, lifted)["swd"]
    jump_tables = port_static_branches(lifted, module.initial)
    regions = jump_tables | legacy_rtti_regions(module)
    regions.update(retired_cursor_regions(module, got))
    regions.update(retired_back_pressed_regions(module, got))
    regions.update(retired_apk_exit_stream_regions(lifted, module, got))
    regions.update(retired_lzo_copyright_regions(module, got))
    regions.update(retired_iap_timer_regions(module, got))
    ghost_text = got[GHOST_STATE_TEXT_SLOT]
    if (ghost_text.symbol != "ghost_state_text" or ghost_text.size != 14 * 4
            or read_word(module.initial, ghost_text.target, ghost_text.size)
            or read_word(module.initial, 0x9cda0, 4) != GHOST_STATE_TEXT_SLOT - 0x9cd18):
        raise ValueError("Unexpected ghost state text storage")
    regions.update(((GHOST_STATE_TEXT_SLOT, 4), (ghost_text.target, ghost_text.size), (0x9cda0, 4)))
    regions.update((slot, 4) for slot in (*FONT_NAME_SLOTS, UNUSED_CACHE_FILENAME_SLOT,
                                         *CALLBACK_SLOTS, STACK_GUARD_SLOT[1],
                                         *EXCEPTION_SECTION_SLOTS, *EXCEPTION_SECTION_POOLS))
    for _, address, slot, _, _, data_format in TABLES:
        regions.update(((address, struct.calcsize("<" + data_format)), (slot, 4)))
    for pool, value in LOOKUP_RETIRED_POOLS.items():
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Changed lookup table displacement at {pool:#x}")
        regions.add((pool, 4))
    timestamp = (TIMESTAMP_TEMPLATE_ADDRESS, len(TIMESTAMP_TEMPLATE))
    if read_word(module.initial, *timestamp) != int.from_bytes(TIMESTAMP_TEMPLATE, "little"):
        raise ValueError("Unexpected save timestamp template")
    regions.add(timestamp)
    port_pixel_callbacks(lifted)
    folded = 0
    while True:
        with sqlite3.connect(":memory:") as db:
            db.executescript(SCHEMA)
            scan(db, image_path, lifted, trace_got_frames=True)
            rewritten = fold_got_loads(db, module, lifted, check_stack_slots=folded == 0)
            if not rewritten:
                got_regions = unused_got_regions(module, lifted)
                regions.update(got_regions)
                native_slots = {*BLIT_GLOBALS, FX_TABLE_SLOT, *FX_CALLBACK_SLOTS}
                verify_retired_regions(db, regions | {(slot, 4) for slot in native_slots})
                regions.update(port_blit_globals(db, module, lifted))
                regions.update(port_fx_callbacks(db, module, lifted, got))
                regions.update(port_menu_callbacks(db, module, lifted, got))
                port_mod_path_prefix(module, lifted, got[MOD_PATH_SLOT].target)
                retired_callbacks = retired_callback_regions(module, lifted, got)
                verify_retired_regions(db, retired_callbacks)
                regions.update(retired_callbacks)
        if not rewritten:
            break
        folded += rewritten
    regions.update(port_font_name_slots(lifted, module, got))
    regions.update(port_font_text_buffer(lifted, module, got))
    regions.update(port_unused_fps_timer(lifted, module, got))
    regions.update(port_ghost_timer(lifted, module, got))
    regions.update(port_file_scratch(lifted, module, got))
    regions.update(port_file_receivers(lifted, module, got))
    regions.update(port_tsw_work_buffer(lifted, module, got))
    regions.update(port_tsw_frame_scratch(lifted, module, got))
    regions.update(port_tsw_loading_storage(lifted, module, got))
    regions.update(port_unused_media_objects(lifted, module, got))
    regions.update(port_keeper_item(lifted, module, got))
    regions.update(port_battle_count_bars(lifted, module, got))
    regions.update(port_battle_effect_hit(lifted, module, got))
    regions.update(port_extended_command_ids(lifted, module, got))
    regions.update(port_dialog_buttons(lifted, module, got))
    regions.update(port_count_bar_animation(lifted, module, got))
    regions.update(port_count_bar_flash(lifted, module, got))
    regions.update(port_battle_number_roll(lifted, module, got))
    regions.update(port_battle_menu_bar(lifted, module, got))
    regions.update(port_monster_catalog(lifted, module, got))
    regions.update(port_compendium_race_ids(lifted, module, got))
    regions.update(port_race_names(lifted, module, got))
    regions.update(port_menu_entry_rect(lifted, module, got))
    regions.update(port_menu_members(lifted, module, got))
    regions.update(port_menu_labels(lifted, module, got))
    regions.update(port_battle_command_labels(lifted, module, got))
    regions.update(port_charge_command_labels(lifted, module, got))
    regions.update(port_attribute_command_labels(lifted, module, got))
    regions.update(port_selected_command_labels(lifted, module, got))
    regions.update(port_screen_shake(lifted, module, got))
    regions.update(port_pixel_masks(lifted, module, got))
    regions.update(port_gig_positions(lifted, module, got))
    regions.update(port_scene_animations(lifted, module, got))
    regions.update(port_actor_globals(lifted, module, got))
    regions.update(port_river_animation(lifted, module, got))
    regions.update(port_swimming(lifted, module, got))
    regions.update(port_script_trace(lifted, module, got))
    regions.update(port_script_blocked_messages(lifted, module, got))
    regions.update(port_walk_bounds(lifted, module, got))
    regions.update(port_game_flags(lifted, module, got))
    regions.update(port_game_variables(lifted, module, got))
    regions.update(port_screen_rows(lifted, module, got))
    regions.update(port_x_slope(lifted, module, got))
    regions.update(port_scalar_globals(lifted, image_path, module, got))
    regions.update(port_weather_particles(lifted, module, got))
    regions.update(port_weather_paths(lifted, module, got))
    regions.update(port_fog_strips(lifted, module, got))
    regions.update(port_render_buffers(lifted, module, got))
    regions.update(port_battle_backdrop(lifted, module, got))
    regions.update(port_battle_storage(lifted, module, got))
    regions.update(port_ghost_storage(lifted, module, got))
    regions.update(port_title_image_storage(lifted, module, got))
    regions.update(port_scale_locations(lifted, module, got))
    regions.update(port_font_receivers(lifted, module, got))
    regions.update(port_audio_managers(lifted, module, got))
    regions.update(port_drawing_device(lifted, module, got))
    regions.update(port_input_device(lifted, module, got))
    regions.update(port_key_mapping(lifted, module, got))
    regions.update(port_action_keys(lifted, module, got))
    regions.update(port_overlay_colors(lifted, module, got))
    regions.update(port_frame_buffers(lifted, module, got))
    regions.update(port_act_index(lifted, module, got))
    regions.update(port_act_cache(lifted, module, got))
    regions.update(port_map_objects(lifted, module, got))
    regions.update(port_map_properties(lifted, module, got))
    regions.update(port_map_triggers(lifted, module, got))
    regions.update(port_map_palette(lifted, module, got))
    regions.update(port_map_path(lifted, module, got))
    regions.update(port_map_view_bounds(lifted, module, got))
    regions.update(port_transfer_locations(lifted, module, got))
    regions.update(port_company_members(lifted, module, got))
    regions.update(port_company_paths(lifted, module, got))
    regions.update(port_map_role_paths(lifted, module, got))
    regions.update(port_map_layers(lifted, module, got))
    regions.update(port_map_resources(lifted, module, got))
    regions.update(port_save_state(lifted, module, got))
    regions.update(port_actor_history(lifted, module, got))
    regions.update(port_map_role_rows(lifted, module, got))
    regions.update(port_map_data(lifted, module, got))
    regions.update(port_ghost_walls(lifted, module, got))
    regions.update(port_mechu_animation(lifted, module, got))
    regions.update(port_file_paths(lifted, module, got))
    regions.update(port_mapping_path(lifted, module, got))
    regions.update(port_music_selection(lifted, module, got))
    regions.update(port_battle_drops(lifted, module, got))
    regions.update(port_battle_spells(lifted, module, got))
    regions.update(retire_monster_team_output(lifted, module, got))
    regions.update(retire_reset_only_battle_objects(lifted, module, got))
    port_result_outputs(lifted)
    regions.update(port_battle_damage(lifted, module, got))
    regions.update(port_attack_effects(lifted, module, got))
    regions.update(port_battle_counters(lifted, module, got))
    regions.update(port_explosion_state(lifted, module, got))
    regions.update(port_level_up_counters(lifted, module, got))
    regions.update(port_battle_hud(lifted, module, got))
    regions.update(port_battle_healing(lifted, module, got))
    regions.update(port_battle_display_order(lifted, module, got))
    regions.update(port_current_opponent(lifted, module, got))
    regions.update(port_monster_ai_commands(lifted, module, got))
    regions.update(port_battle_command_queues(lifted, module, got))
    regions.update(port_battle_hit(lifted, module, got))
    regions.update(port_floating_messages(lifted, module, got))
    regions.update(port_monster_command_types(lifted, module, got))
    regions.update(port_party_command_types(lifted, module, got))
    regions.update(port_battle_message_queues(lifted, module, got))
    port_battle_script_outputs(lifted)
    regions.update(retire_unused_mission_cursor(lifted, module, got))
    regions.update(port_menu_scrollbar(lifted, module, got))
    regions.update(port_menu_arrays(lifted, module, got))
    regions.update(port_menu_attribute_values(lifted, module, got))
    regions.update(port_equipment_menu_slide(lifted, module, got))
    regions.update(port_text_palette(lifted, module, got))
    regions.update(port_role_menu_icons(lifted, module, got))
    regions.update(port_selected_menu_role(lifted, module, got))
    regions.update(port_compendium_state(lifted, module, got))
    regions.update(port_store_differences(lifted, module, got))
    regions.update(port_name_inputs(lifted, module, got))
    regions.update(retire_unused_name_and_title_storage(lifted, module, got))
    regions.update(retire_unused_menu_arrays(lifted, module, got))
    regions.update(port_save_wallpapers(lifted, module, got))
    regions.update(port_menu_animations(lifted, module, got))
    regions.update(port_menu_common_images(lifted, module, got))
    regions.update(port_text_buffers(lifted, module, got))
    regions.update(port_skill_names(lifted, module, got))
    regions.update(port_battle_action_names(lifted, module, got))
    regions.update(retire_unused_text_scratch(lifted, module, got))
    regions.update(port_overlay_animations(lifted, module, got))
    regions.update(port_dialogue_button_animations(lifted, module, got))
    regions.update(port_mouse_cursor(lifted, module, got))
    regions.update(port_battle_background_objects(lifted, module, got))
    regions.update(port_battle_animations(lifted, module, got))
    regions.update(port_battle_field_record(lifted, module, got))
    regions.update(port_monster_placements(lifted, module, got))
    regions.update(port_party_placements(lifted, module, got))
    regions.update(port_level_stats(lifted, module, got))
    regions.update(port_dialogue_text_records(lifted, module, got))
    regions.update(port_debug_text(lifted, module, got))
    regions.update(port_sparks(lifted, module, got))
    regions.update(port_battle_curve_points(lifted, module, got))
    regions.update(port_battle_dialogue_speaker(lifted, module, got))
    regions.update(port_dialogue_messages(lifted, module, got))
    regions.update(port_funnel_particles(lifted, module, got))
    regions.update(port_playing_animations(lifted, module, got))
    regions.update(port_map_effects(lifted, module, got))
    regions.update(retire_recall_frame_queue(lifted, module, got))
    regions.update(port_encounter_counts(lifted, module, got))
    regions.update(port_weapon_fame(lifted, module, got))
    regions.update(port_item_fame(lifted, module, got))
    regions.update(port_battle_toggle_buttons(lifted, module, got))
    regions.update(port_root_dialog_buttons(lifted, module, got))
    regions.update(retire_unused_main_menu_buttons(lifted, module, got))
    regions.update(port_battle_command_buttons(lifted, module, got))
    regions.update(port_battle_roll_menu(lifted, module, got))
    regions.update(port_live_stock_cursor(lifted, module, got))
    regions.update(port_equipment_help_item(lifted, module, got))
    regions.update(port_equipment_item_cursor(lifted, module, got))
    regions.update(port_bottle_slots(lifted, module, got))
    regions.update(port_equipment_list(lifted, module, got))
    regions.update(port_live_stock_list(lifted, module, got))
    regions.update(port_equipment_rejections(lifted, module, got))
    regions.update(port_store_inventory(lifted, module, got))
    regions.update(port_store_cursor(lifted, module, got))
    regions.update(port_store_stock(lifted, module, got))
    regions.update(port_ghost_magic(lifted, module, got))
    regions.update(port_ghost_food(lifted, module, got))
    regions.update(port_magic_menu_kinds(lifted, module, got))
    regions.update(port_magic_menu_cursor(lifted, module, got))
    regions.update(port_magic_menu_visible_count(lifted, module, got))
    regions.update(port_inventory_menu_cursor(lifted, module, got))
    regions.update(port_inventory_menu_items(lifted, module, got))
    regions.update(port_magic_menu_items(lifted, module, got))
    regions.update(port_role_magic(lifted, module, got))
    regions.update(port_primary_inventory(lifted, module, got))
    regions.update(port_equipped_items(lifted, module, got))
    regions.update(port_role_battle_progress(lifted, module, got))
    regions.update(port_main_role_fields(lifted, module, got))
    regions.update(port_main_role_storage(lifted, module, got))
    port_display_controls(lifted)
    port_display_banners(lifted)
    port_system_menu_tabs(lifted)
    port_display_dimensions(lifted)
    port_display_configuration(lifted)
    regions.update(port_display_object(lifted, module, got))
    regions.update(port_map_script_actor(lifted, module, got))
    port_map_role_pool(lifted)
    port_map_role_collision(lifted)
    port_role_animation_receiver(lifted)
    port_role_overhead(lifted)
    port_role_draw_nodes(lifted)
    port_role_sound(lifted)
    port_role_identity(lifted)
    port_map_role_position(lifted)
    port_map_role_position_readers(lifted)
    port_map_role_collision_fields(lifted)
    port_map_role_scripts(lifted)
    port_live_role_animation(lifted)
    port_map_role_collision_receivers(lifted)
    port_native_role_lifecycle(lifted)
    port_collision_ring(lifted)
    port_role_movement_indices(lifted)
    port_role_path_references(lifted)
    port_role_company_indices(lifted)
    port_role_map_instances(lifted)
    port_role_script_movement(lifted)
    port_role_paint_indices(lifted)
    port_role_mouse_talk(lifted)
    port_role_interaction(lifted)
    port_talk_role_indices(lifted)
    port_refresh_role_draw_node(lifted)
    retire_role_dispatch_wrappers(lifted)
    regions.update(retire_role_address_data(lifted, module, got))
    omit_converted_data(image_path, lifted, regions)
    symbols = lifted / "swd_static_symbols.txt"
    exports = re.sub(r'^    \{"(?:Role|mainMenuButtons)", [^\n]+\n', "",
                     symbols.read_text(encoding="utf-8"), flags=re.M)
    write_changed(symbols, exports.encode("utf-8"))
    print(f"{len(jump_tables)} jump tables lowered to native cases, {folded} read-only address loads folded")
    print(f"{len(got_regions)} unused address table words omitted")


def verify_retired_regions(db, regions):
    for offset, size in sorted(regions):
        access = db.execute("""
            SELECT function, pc FROM memory
            WHERE origin = 'module' AND offset + width > ? AND offset < ? LIMIT 1
        """, (offset, offset + size)).fetchone()
        if access:
            raise ValueError(f"Retired static data at {offset:#x} still accessed by {access}")
