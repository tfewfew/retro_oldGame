#include <map>
#include <iterator>

#include <android/log.h>

#include "swd_aot.h"
#include "swd_game_objects.h"
#include "swd_runtime.h"

const char* swd_ghost_state_text[14]{};
const char* swd_magic_type_names[3]{};
const char* swd_item_type_names[4]{};
const char* swd_battle_command_names[5]{};
const char* swd_magic_item_names[21]{};
const char* swd_selected_command_names[4]{};
const char* swd_character_attribute_names[5]{};
const char* swd_extended_command_names[8]{};
const char* swd_opponent_attribute_names[5]{};
const char* swd_obsolete_command_names[2]{};
const char* swd_charge_command_names[2]{};
const char* swd_attribute_command_names[5]{};
const char* swd_race_names[SWD_RACE_NAME_COUNT]{};

namespace {

std::map<std::int32_t, char*> strings;

const char* StaticText(swd::Address offset) {
    return reinterpret_cast<const char*>(swd::ToNativePointer(swd_base + offset));
}

void GetString(rc_state* state, bool utf8) {
    const auto found = strings.find(static_cast<std::int32_t>(state->r[0]));
    if (found != strings.end()) {
        state->r[0] = swd::ToGameOffset(found->second);
        if (utf8) {
            // Continue in the existing AnsiToUTF8 routine with the caller's link.
            rc_jump_offset(state, swd_base + 0x2f7b5);
        } else {
            rc_return(state);
        }
        return;
    }
    __android_log_print(ANDROID_LOG_DEBUG, "SWD3E DebugLog", "%s - %s\r\n",
                        StaticText(0xd92f8), StaticText(strings.empty() ? 0xd9304 : 0xd9318));
    state->r[0] = swd_base + 0xd8d1c;
    rc_return(state);
}

}  // namespace

extern "C" const char* swd_equipment_command_name(std::uint32_t index) {
    // The equipment IDs span three consecutive label tables in the original layout.
    if (index < std::size(swd_magic_item_names)) {
        return swd_magic_item_names[index];
    }
    index -= std::size(swd_magic_item_names);
    if (index < std::size(swd_item_type_names)) {
        return swd_item_type_names[index];
    }
    index -= std::size(swd_item_type_names);
    return index < std::size(swd_magic_type_names) ? swd_magic_type_names[index] : nullptr;
}

extern "C" const char* swd_extended_command_name(std::uint32_t index) {
    if (index < 8) {
        return swd_extended_command_names[index];
    }
    if (index < 13) {
        return swd_opponent_attribute_names[index - 8];
    }
    return index == UINT32_MAX ? swd_obsolete_command_names[1] : nullptr;
}

extern "C" int swd_insert_string(std::int32_t index, char* text) {
    return strings.try_emplace(index, text).second;
}

extern "C" void swd_set_string(std::int32_t index, char* text) {
    strings.insert_or_assign(index, text);
}

extern "C" void swd_f_0002fecc(rc_state* state) {
    for (auto& [index, text] : strings) {
        if (text && *text) {
            swd_heap_release(text);
        }
    }
    strings.clear();
    rc_return(state);
}

extern "C" void swd_f_000303c8(rc_state* state) {
    const auto found = strings.find(static_cast<std::int32_t>(state->r[0]));
    const auto* text = found != strings.end() ? found->second : nullptr;
    state->r[0] = text ? static_cast<std::int8_t>(*text) : 0;
    rc_return(state);
}

extern "C" void swd_f_00030438(rc_state* state) {
    swd_set_string(static_cast<std::int32_t>(state->r[0]),
                   reinterpret_cast<char*>(swd::ToNativePointer(state->r[1])));
    rc_return(state);
}

extern "C" void swd_f_00030488(rc_state* state) {
    GetString(state, false);
}

extern "C" void swd_f_00030538(rc_state* state) {
    GetString(state, true);
}
