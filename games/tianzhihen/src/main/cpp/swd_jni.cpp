#include <jni.h>

#include <atomic>
#include <bit>
#include <exception>
#include <mutex>
#include <string>
#include <type_traits>

#include "armbat/guest_container.h"
#include "armbat/jni_bridge.h"
#include "armbat/log.h"
#include "armbat/swd_aot.h"
#include "static_images.h"

extern "C" std::uint32_t sdl_base, swd_base;

namespace {
std::mutex initialization;
std::atomic<armbat::JniBridge*> active_bridge{nullptr};

struct Entry {
    const std::uint32_t& base;
    std::uint32_t offset;
    const char* name;

    std::uint32_t Address() const { return base + offset; }
};

constexpr Entry entries[] = {
#define SWD_JNI(type, method, module, offset, result, receiver, params, args) \
    {module##_base, offset, "Java_com_softstar_swd3e_" #type "_" #method},
#include "swd_jni_entries.inc"
#undef SWD_JNI
};

std::uint32_t Word(jint value) { return static_cast<std::uint32_t>(value); }
std::uint32_t Word(jfloat value) { return std::bit_cast<std::uint32_t>(value); }

template <typename Result>
Result Call(JNIEnv* env, jobject receiver, const Entry& entry,
            std::initializer_list<armbat::JniBridge::NativeArgument> arguments) {
    auto* bridge = active_bridge.load(std::memory_order_acquire);
    if constexpr (std::is_void_v<Result>) {
        if (bridge) {
            bridge->CallTranslated(env, receiver, entry.Address(), armbat::JniBridge::NativeReturn::Void,
                                   entry.name, arguments);
        }
    } else {
        if (!bridge) {
            return {};
        }
        constexpr auto type = std::is_same_v<Result, jstring> ? armbat::JniBridge::NativeReturn::Object
                                                            : armbat::JniBridge::NativeReturn::Integer;
        const auto value = bridge->CallTranslated(env, receiver, entry.Address(), type, entry.name, arguments);
        if constexpr (std::is_same_v<Result, jstring>) {
            return reinterpret_cast<jstring>(value);
        } else {
            static_assert(std::is_same_v<Result, jint>);
            return std::bit_cast<jint>(static_cast<std::uint32_t>(value));
        }
    }
}

std::string FromJava(JNIEnv* env, jstring input) {
    const char* chars = env->GetStringUTFChars(input, nullptr);
    if (!chars) {
        return {};
    }
    const std::string result(chars);
    env->ReleaseStringUTFChars(input, chars);
    return result;
}

std::string Start(JNIEnv* env, jobject loader, const std::string& files, const std::string& obb, const std::string& shared) {
    // Native state belongs to the dedicated Tianzhihen process.
    // SDL shuts down before the activity ends that process.
    static auto* guest = new armbat::GuestContainer();
    guest->SetGuestStorage(files, obb, "com.softstar.swd3e", shared);
    std::string error;
    if (!guest->Start(&error)) {
        return error;
    }
    if (!guest->Jni().SetClassLoader(env, loader)) {
        return "Game class loader could not be initialized";
    }
    const std::string report = guest->LoadStatic(&error);
    ARMBAT_LOG_TEXT(armbat::LogLevel::Info, "SwdAot", report);
    if (!error.empty()) {
        return error;
    }
    if (!armbat::AotAuditImports(guest->Arena())) {
        return "Game native library verification failed";
    }
    for (const auto& entry : entries) {
        bool found = false;
        for (const auto& image : armbat::SwdStaticImages()) {
            if (image.base == entry.base && image.Symbol(entry.name) == entry.Address()) {
                found = true;
                break;
            }
        }
        if (!found || !armbat::AotLookup(guest->Arena(), entry.Address())) {
            return std::string("Missing translated JNI entry: ") + entry.name;
        }
    }
    active_bridge.store(&guest->Jni(), std::memory_order_release);
    ARMBAT_LOG_INFO("SwdAot", "natives: %zu compiled JNI exports", std::size(entries));
    return {};
}
}  // namespace

extern "C" JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void*) {
    void* env = nullptr;
    return vm->GetEnv(&env, JNI_VERSION_1_4) == JNI_OK ? JNI_VERSION_1_4 : JNI_ERR;
}

extern "C" std::uint32_t swd_android_jni_env() {
    auto* bridge = armbat::CurrentJniBridge();
    return bridge && bridge->HostEnvironment() ? bridge->GuestEnv() : 0;
}

#define SWD_JNI_PARAMS(...) __VA_OPT__(,) __VA_ARGS__
#define SWD_JNI_ARGS(...) {__VA_ARGS__}
#define SWD_JNI(type, method, module, offset, result, receiver, params, args) \
    extern "C" JNIEXPORT result JNICALL Java_com_softstar_swd3e_##type##_##method( \
            JNIEnv* env, receiver self SWD_JNI_PARAMS params) { \
        return Call<result>(env, self, Entry{module##_base, offset, #type "." #method}, SWD_JNI_ARGS args); \
    }
#include "swd_jni_entries.inc"
#undef SWD_JNI
#undef SWD_JNI_ARGS
#undef SWD_JNI_PARAMS

extern "C" JNIEXPORT jstring JNICALL Java_com_softstar_swd3e_GameRuntime_initialize(
    JNIEnv* env, jclass, jobject loader, jstring files, jstring obb,
    jstring shared) {
    const std::lock_guard held(initialization);
    static bool started;
    static std::string error;
    if (!started) {
        started = true;
        try {
            error = Start(env, loader, FromJava(env, files), FromJava(env, obb), FromJava(env, shared));
        } catch (const std::exception& failure) {
            error = failure.what();
        }
    }
    if (env->ExceptionCheck() || error.empty()) {
        return nullptr;
    }
    return env->NewStringUTF(error.c_str());
}

extern "C" JNIEXPORT jint JNICALL Java_com_softstar_swd3e_GameRuntime_playerScreenPosition(
    JNIEnv*, jclass) {
    return armbat::AotPlayerScreenPosition();
}
