#include "swd_android.h"
#include "swd_native_sdl.h"

#include <algorithm>
#include <atomic>
#include <climits>
#include <cstring>
#include <exception>
#include <mutex>
#include <vector>

#include "armbat/a32_machine.h"
#include "armbat/guest_arena.h"
#include "armbat/guest_container.h"
#include "armbat/log.h"
#include "armbat/swd_aot.h"

namespace swd {
namespace {
std::mutex initialization;
std::atomic<armbat::GuestContainer*> game{nullptr};
std::atomic<bool> ready{false};

std::string Start(JNIEnv* env, jclass callbacks, jstring files, jstring obb, jstring shared) {
    static auto* container = new armbat::GuestContainer();
    container->SetGuestStorage(JavaString(env, files), JavaString(env, obb),
                               "com.softstar.swd3e", JavaString(env, shared));
    std::string error;
    if (!InitializeAndroid(env, callbacks) || !InitializeNativeSdl(env)) {
        return "Android game services could not be initialized";
    }
    if (!container->Start(&error)) {
        return error;
    }
    game.store(container, std::memory_order_release);
    const std::string report = container->LoadStatic(&error);
    ARMBAT_LOG_TEXT(armbat::LogLevel::Info, "SwdAot", report);
    if (error.empty() && !armbat::AotAuditImports(container->Arena())) {
        return "Game native library verification failed";
    }
    if (error.empty()) {
        ready.store(true, std::memory_order_release);
    }
    return error;
}

template <typename T>
void Write(Address address, T value) {
    if (auto* bytes = Mapped(address, sizeof(value), true)) {
        std::memcpy(bytes, &value, sizeof(value));
    }
}

}  // namespace

armbat::GuestContainer* Game() {
    return game.load(std::memory_order_acquire);
}

std::optional<std::uint32_t> Invoke(Address entry, std::initializer_list<std::uint32_t> words) {
    if (!ready.load(std::memory_order_acquire)) {
        return std::nullopt;
    }
    const std::vector<std::uint32_t> args(words);
    if (auto* machine = armbat::CurrentGuestMachine(); machine && machine->Executing()) {
        const auto result = machine->CallNestedPreservingRegisters(entry, args);
        return machine->LastError().empty() ? std::optional{result} : std::nullopt;
    }
    std::uint32_t low = 0, high = 0;
    if (!Game()->RunOnGuestThread(entry, args, &low, &high)) {
        ARMBAT_LOG_ERROR("SwdAot", "Game call failed at %08x", entry);
        return std::nullopt;
    }
    return low;
}

std::byte* Mapped(Address address, std::size_t size, bool writable) {
    auto* owner = Game();
    if (!owner || !address) {
        return nullptr;
    }
    auto& arena = owner->Arena();
    if (!arena.IsMapped(address, size)) {
        return nullptr;
    }
    const std::uint64_t end = std::uint64_t{address} + size;
    if (writable && arena.AccessibleEnd(address, end) < end) {
        return nullptr;
    }
    return arena.Ptr(address);
}

std::optional<std::string_view> ReadGameString(Address address) {
    const auto* bytes = reinterpret_cast<const char*>(Mapped(address, 1));
    if (!bytes) {
        return std::nullopt;
    }
    for (std::uint64_t k = 0; k < PATH_MAX && std::uint64_t{address} + k <= UINT32_MAX; ++k) {
        if (!Mapped(address + k, 1)) {
            break;
        }
        if (!bytes[k]) {
            return std::string_view(bytes, k);
        }
    }
    return std::nullopt;
}

std::string JavaString(JNIEnv* env, jstring text) {
    if (!text) {
        return {};
    }
    const char* data = env->GetStringUTFChars(text, nullptr);
    if (!data) {
        return {};
    }
    const std::string utf(data);
    env->ReleaseStringUTFChars(text, data);
    return utf;
}
}  // namespace swd

using namespace swd;

extern "C" JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void*) {
    void* env = nullptr;
    return vm->GetEnv(&env, JNI_VERSION_1_6) == JNI_OK ? JNI_VERSION_1_6 : JNI_ERR;
}

extern "C" JNIEXPORT jstring JNICALL Java_com_softstar_swd3e_GameRuntime_initialize(
        JNIEnv* env, jclass, jclass callbacks, jstring files, jstring obb, jstring shared) {
    const std::lock_guard held(initialization);
    static bool started;
    static std::string error;
    if (!started) {
        started = true;
        try {
            error = Start(env, callbacks, files, obb, shared);
        } catch (const std::exception& failure) {
            error = failure.what();
        }
    }
    return env->ExceptionCheck() || error.empty() ? nullptr : env->NewStringUTF(error.c_str());
}

extern "C" JNIEXPORT jint JNICALL Java_com_softstar_swd3e_SDLActivity_nativeInit(
        JNIEnv*, jclass) {
    try {
        return RunGame();
    } catch (const std::exception& failure) {
        ARMBAT_LOG_ERROR("SwdAot", "%s", failure.what());
        return -1;
    }
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_SetSoundVolume(
        JNIEnv*, jclass, jint volume) {
    const auto scaled = static_cast<std::int64_t>(volume) * 127 / 13;
    const auto options = static_cast<std::int32_t>(std::max<std::int64_t>(0, std::int64_t{volume} - 3));
    Write(swd_base + 0x10939c, options); // gMusicVol
    Write(swd_base + 0x1093a0, options); // gSfxVol
    Invoke(swd_base + 0x49f41, {swd_base + 0x1137bc, static_cast<Address>(scaled)}); // MUSIC.SetVolume
}
