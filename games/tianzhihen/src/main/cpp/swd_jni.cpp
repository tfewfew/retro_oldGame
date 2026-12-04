#include "swd_android.h"
#include "swd_native_sdl.h"

#define SDL_MAIN_HANDLED
#include <SDL.h>

#include <algorithm>
#include <atomic>
#include <bit>
#include <climits>
#include <cstring>
#include <exception>
#include <limits>
#include <mutex>
#include <vector>

#include "armbat/a32_machine.h"
#include "armbat/guest_arena.h"
#include "armbat/guest_container.h"
#include "armbat/guest_heap.h"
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

class GameAllocation {
public:
    explicit GameAllocation(std::size_t size) {
        if (auto* owner = Game(); owner && size <= std::numeric_limits<Address>::max()) {
            address_ = owner->Heap().Allocate(size);
        }
    }
    ~GameAllocation() {
        if (address_) {
            Game()->Heap().Release(address_);
        }
    }
    GameAllocation(const GameAllocation&) = delete;
    GameAllocation& operator=(const GameAllocation&) = delete;

    Address Get() const { return address_; }
    std::byte* Data() const { return Game()->Arena().Ptr(address_); }

private:
    Address address_ = 0;
};

}  // namespace

armbat::GuestContainer* Game() {
    return game.load(std::memory_order_acquire);
}

std::uint32_t Invoke(Address entry, std::initializer_list<std::uint32_t> words) {
    if (!ready.load(std::memory_order_acquire)) {
        return 0;
    }
    const std::vector<std::uint32_t> args(words);
    if (auto* machine = armbat::CurrentGuestMachine(); machine && machine->Executing()) {
        return machine->CallNestedPreservingRegisters(entry, args);
    }
    std::uint32_t low = 0, high = 0;
    if (!Game()->RunOnGuestThread(entry, args, &low, &high)) {
        ARMBAT_LOG_ERROR("SwdAot", "Native platform call failed at %08x", entry);
        return 0;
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
        JNIEnv* env, jclass, jobjectArray arguments) {
    constexpr Address kMain = 0xd1169;
    std::vector<std::string> argv{"app_process"};
    const jsize count = arguments ? env->GetArrayLength(arguments) : 0;
    std::size_t bytes = argv.front().size() + 1;
    for (jsize i = 0; i < count; ++i) {
        auto string = static_cast<jstring>(env->GetObjectArrayElement(arguments, i));
        if (env->ExceptionCheck()) {
            return -1;
        }
        argv.push_back(JavaString(env, string));
        env->DeleteLocalRef(string);
        if (env->ExceptionCheck()) {
            return -1;
        }
        bytes += argv.back().size() + 1;
    }

    const std::size_t header = (argv.size() + 1) * sizeof(Address);
    GameAllocation block(header + bytes);
    if (!block.Get()) {
        return -1;
    }
    auto* words = reinterpret_cast<Address*>(block.Data());
    auto* text = reinterpret_cast<char*>(block.Data() + header);
    Address next = block.Get() + header;
    for (std::size_t i = 0; i < argv.size(); ++i) {
        const auto length = argv[i].size() + 1;
        words[i] = next;
        std::memcpy(text, argv[i].c_str(), length);
        next += length;
        text += length;
    }
    words[argv.size()] = 0;
    SDL_SetMainReady();
    return std::bit_cast<jint>(Invoke(swd_base + kMain,
                                    {static_cast<Address>(argv.size()), block.Get()}));
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_SetSoundVolume(
        JNIEnv*, jclass, jint volume) {
    const auto scaled = static_cast<std::int64_t>(volume) * 127 / 13;
    const auto options = static_cast<std::int32_t>(std::max<std::int64_t>(0, std::int64_t{volume} - 3));
    Write(swd_base + 0x10939c, options); // gMusicVol
    Write(swd_base + 0x1093a0, options); // gSfxVol
    Invoke(swd_base + 0x49f41, {swd_base + 0x1137bc, static_cast<Address>(scaled)}); // MUSIC.SetVolume
}
