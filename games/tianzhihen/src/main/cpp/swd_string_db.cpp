#include <map>

#include <android/log.h>

#include "swd_aot.h"
#include "swd_game_objects.h"
#include "swd_runtime.h"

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
