#include "swd_input.h"

#include <jni.h>

#include <atomic>
#include <bit>
#include <cstring>
#include <mutex>
#include <optional>

#include "armbat/swd_aot.h"

namespace {

constexpr int kFieldMode = 7;

constexpr std::uint64_t PackInputState(std::int32_t mode, std::int32_t position) {
    return (std::uint64_t{static_cast<std::uint32_t>(mode)} << 32) | static_cast<std::uint32_t>(position);
}

std::mutex game_mode_mutex;
bool game_mode_enabled = false;
std::int32_t last_requested_mode = -1;
std::atomic<std::uint64_t> input_state{PackInputState(0, -1)};
std::atomic<bool> back_requested{false};

struct Acceleration {
    float x;
    float y;
    float z;
};
static_assert(sizeof(Acceleration) == 3 * sizeof(float));
std::mutex acceleration_mutex;
std::optional<Acceleration> acceleration;

}  // namespace

extern "C" void swd_enable_game_state() {
    const std::lock_guard lock(game_mode_mutex);
    game_mode_enabled = true;
}

extern "C" void swd_update_game_mode(std::int32_t mode) {
    const std::lock_guard lock(game_mode_mutex);
    if (!game_mode_enabled || mode == last_requested_mode) {
        return;
    }
    last_requested_mode = mode;
    if (mode != -1) {
        // The engine thread owns the role and viewport while this snapshot is read.
        const auto position = mode == kFieldMode ? armbat::AotPlayerScreenPosition() : -1;
        input_state.store(PackInputState(mode, position), std::memory_order_release);
    }
}

extern "C" void swd_set_back_request(std::uint32_t pressed) {
    back_requested.store(pressed != 0, std::memory_order_relaxed);
}

extern "C" std::uint32_t swd_take_back_request() {
    return back_requested.exchange(false, std::memory_order_relaxed);
}

extern "C" std::uint32_t swd_take_acceleration(void* output) {
    const std::lock_guard lock(acceleration_mutex);
    if (!acceleration) {
        return 0;
    }
    std::memcpy(output, &*acceleration, sizeof(Acceleration));
    acceleration.reset();
    return 1;
}

extern "C" JNIEXPORT jlong JNICALL Java_com_softstar_swd3e_GameRuntime_inputState(JNIEnv*, jclass) {
    return std::bit_cast<jlong>(input_state.load(std::memory_order_acquire));
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_GameRuntime_requestBack(JNIEnv*, jclass) {
    swd_set_back_request(1);
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_GameRuntime_publishAcceleration(
    JNIEnv*, jclass, jfloat x, jfloat y, jfloat z) {
    const std::lock_guard lock(acceleration_mutex);
    acceleration = Acceleration{x, y, z};
}
