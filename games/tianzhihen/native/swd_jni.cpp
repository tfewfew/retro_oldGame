#include <jni.h>

#include <array>
#include <exception>
#include <mutex>
#include <string>

#include "armbat/guest_container.h"
#include "armbat/jni_bridge.h"
#include "armbat/log.h"
#include "armbat/swd_aot.h"

namespace {
constexpr std::array libraries{"SDL2", "SDL2_image", "smpeg2", "SDL2_mixer", "SDL2_ttf", "SWD3E"};
constexpr std::size_t kNativeMethods = 28;
std::mutex initialization;

std::string FromJava(JNIEnv* env, jstring input) {
    const char* chars = env->GetStringUTFChars(input, nullptr);
    if (!chars) {
        return {};
    }
    const std::string result(chars);
    env->ReleaseStringUTFChars(input, chars);
    return result;
}

std::string Start(JNIEnv* env, jobject loader, const std::string& archive, const std::string& cache,
                  const std::string& files, const std::string& obb, const std::string& shared) {
    // Bionic worker threads live until the dedicated game process exits.
    // SDL shuts down before the activity ends that process.
    static auto* guest = new armbat::GuestContainer();
    guest->SetGuestStorage(files, obb, "com.softstar.swd3e", shared);
    std::string error;
    if (!guest->Start(&error)) {
        return error;
    }
    const std::string report = guest->LoadApk(archive, cache, 21, &error);
    ARMBAT_LOG_TEXT(armbat::LogLevel::Info, "SwdAot", report);
    if (!error.empty()) {
        return error;
    }
    if (!armbat::AotAuditImports(guest->Arena()) || guest->BionicExports().size() != kNativeMethods) {
        return "Game native library verification failed";
    }
    const auto registrations = guest->Jni().RegisterExports(env, loader);
    ARMBAT_LOG_TEXT(armbat::LogLevel::Info, "SwdAot", registrations);
    guest->Jni().DropGuestException("registering SWD3E native methods");
    if (registrations.find("natives: 28 registered, 0 skipped") == std::string::npos) {
        return "Game native methods could not be registered";
    }
    for (const char* library : libraries) {
        std::uint32_t version = 0;
        if (!guest->CallOnLoad(library, &version) || version != JNI_VERSION_1_4) {
            return std::string("JNI_OnLoad failed: ") + library;
        }
        ARMBAT_LOG_INFO("SwdAot", "JNI_OnLoad %s: %08x", library, version);
    }
    return {};
}
}  // namespace

extern "C" JNIEXPORT jstring JNICALL Java_com_softstar_swd3e_GameRuntime_initialize(
    JNIEnv* env, jclass, jobject loader, jstring archive, jstring cache, jstring files, jstring obb,
    jstring shared) {
    const std::lock_guard held(initialization);
    static bool started;
    static std::string error;
    if (!started) {
        started = true;
        try {
            error = Start(env, loader, FromJava(env, archive), FromJava(env, cache),
                          FromJava(env, files), FromJava(env, obb), FromJava(env, shared));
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
