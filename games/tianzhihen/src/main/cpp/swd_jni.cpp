#include "swd_android.h"
#include "swd_native_sdl.h"

#include <atomic>
#include <exception>
#include <mutex>

#include <android/log.h>
#include "swd_aot.h"

namespace swd {
namespace {
std::mutex initialization;
std::atomic<bool> game_started{false};

}  // namespace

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
        JNIEnv* env, jclass, jclass callbacks) {
    const std::lock_guard held(initialization);
    static bool started;
    static std::string error;
    if (!started) {
        started = true;
        try {
            if (!InitializeAndroid(env, callbacks) || !InitializeNativeSdl(env)) {
                error = "Android game services could not be initialized";
            }
        } catch (const std::exception& failure) {
            error = failure.what();
        }
    }
    return env->ExceptionCheck() || error.empty() ? nullptr : env->NewStringUTF(error.c_str());
}

extern "C" JNIEXPORT jint JNICALL Java_com_softstar_swd3e_SDLActivity_nativeInit(
        JNIEnv*, jclass) {
    if (game_started.exchange(true)) {
        __android_log_print(ANDROID_LOG_ERROR, "SwdAot", "The game has already run in this process");
        return -1;
    }
    try {
        return RunGame();
    } catch (const std::exception& failure) {
        __android_log_print(ANDROID_LOG_ERROR, "SwdAot", "%s", failure.what());
        return -1;
    }
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_SetSoundVolume(
        JNIEnv*, jclass, jint volume) {
    QueueVolume(volume);
}
