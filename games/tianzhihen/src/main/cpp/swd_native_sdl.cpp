#include "swd_native_sdl.h"

#include "armbat/src/hle/hle_format.h"
#include "swd_android.h"
#include "swd_display.h"
#include "swd_runtime.h"

#include <algorithm>
#include <iterator>
#include <string>

#include <SDL_log.h>

#include "swd_aot.h"

extern "C" void SDL_Android_Init(JNIEnv*, jclass);

#define SDL_ACTIVITY(name, ...) \
    extern "C" void TianzhihenSDL_SDLActivity_##name(JNIEnv*, jclass __VA_OPT__(,) __VA_ARGS__)
#define SDL_ACTIVITY_INT(name, ...) \
    extern "C" jint TianzhihenSDL_SDLActivity_##name(JNIEnv*, jclass, __VA_ARGS__)
SDL_ACTIVITY(nativeLowMemory);
SDL_ACTIVITY(nativePause);
SDL_ACTIVITY(nativeQuit);
SDL_ACTIVITY(nativeResume);
SDL_ACTIVITY(onNativeHat, jint, jint, jint, jint);
SDL_ACTIVITY(onNativeJoy, jint, jint, jfloat);
SDL_ACTIVITY(onNativeKeyDown, jint);
SDL_ACTIVITY(onNativeKeyUp, jint);
SDL_ACTIVITY(onNativeKeyboardFocusLost);
SDL_ACTIVITY(onNativeMouse, jint, jint, jfloat, jfloat);
SDL_ACTIVITY(onNativeResize, jint, jint, jint, jfloat);
SDL_ACTIVITY(onNativeSurfaceChanged);
SDL_ACTIVITY(onNativeSurfaceDestroyed);
SDL_ACTIVITY(onNativeTouch, jint, jint, jint, jfloat, jfloat, jfloat);
SDL_ACTIVITY_INT(nativeAddJoystick, jint, jstring, jint, jint, jint, jint, jint);
SDL_ACTIVITY_INT(nativeRemoveJoystick, jint);
SDL_ACTIVITY_INT(onNativePadDown, jint, jint);
SDL_ACTIVITY_INT(onNativePadUp, jint, jint);
#undef SDL_ACTIVITY_INT
#undef SDL_ACTIVITY
extern "C" void TianzhihenSDL_SDLInputConnection_nativeCommitText(JNIEnv*, jobject, jstring, jint);
extern "C" void TianzhihenSDL_SDLInputConnection_nativeSetComposingText(JNIEnv*, jobject, jstring, jint);

extern "C" void swd_log_popup(const char* format_address, const void* arguments) {
    // PopUpText spills its variadic arguments into the original AAPCS frame.
    const auto& arena = swd::GameArena();
    std::string format;
    if (armbat::detail::ReadArenaString(arena, swd::ToGameOffset(format_address), 1u << 16, true, format)) {
        const auto reader = armbat::detail::MakeVaListReader(arena, static_cast<const std::byte*>(arguments));
        const auto message = armbat::detail::RenderFormat(reader, format);
        SDL_Log("%s", message.c_str());
    }
}

extern "C" void swd_log_renderer(const SDL_RendererInfo* info) {
    SDL_Log("Renderer %s, flags %#x, maximum texture size %dx%d", info->name,
            info->flags, info->max_texture_width, info->max_texture_height);
    const auto formats = std::min<std::size_t>(info->num_texture_formats, std::size(info->texture_formats));
    for (std::size_t index = 0; index < formats; ++index) {
        SDL_Log("Renderer texture format %s", SDL_GetPixelFormatName(info->texture_formats[index]));
    }
}

namespace swd {
bool InitializeNativeSdl(JNIEnv* env) {
    const auto activity = env->FindClass("com/softstar/swd3e/SDLActivity");
    if (!activity) {
        return false;
    }
    const auto input = env->FindClass("com/softstar/swd3e/SDLInputConnection");
    if (!input) {
        return false;
    }
#define BIND(cls, name, signature) {#name, signature, reinterpret_cast<void*>(TianzhihenSDL_##cls##_##name)}
#define ACTIVITY(name, signature) BIND(SDLActivity, name, signature)
    const JNINativeMethod lifecycle[] = {
        ACTIVITY(nativeLowMemory, "()V"),
        ACTIVITY(nativePause, "()V"),
        ACTIVITY(nativeQuit, "()V"),
        ACTIVITY(nativeResume, "()V"),
        ACTIVITY(nativeAddJoystick, "(ILjava/lang/String;IIIII)I"),
        ACTIVITY(nativeRemoveJoystick, "(I)I"),
        ACTIVITY(onNativeHat, "(IIII)V"),
        ACTIVITY(onNativeJoy, "(IIF)V"),
        ACTIVITY(onNativeKeyDown, "(I)V"),
        ACTIVITY(onNativeKeyUp, "(I)V"),
        ACTIVITY(onNativeKeyboardFocusLost, "()V"),
        ACTIVITY(onNativeMouse, "(IIFF)V"),
        ACTIVITY(onNativePadDown, "(II)I"),
        ACTIVITY(onNativePadUp, "(II)I"),
        ACTIVITY(onNativeResize, "(IIIF)V"),
        ACTIVITY(onNativeSurfaceChanged, "()V"),
        ACTIVITY(onNativeSurfaceDestroyed, "()V"),
        ACTIVITY(onNativeTouch, "(IIIFFF)V"),
    };
    const JNINativeMethod keyboard[] = {
        BIND(SDLInputConnection, nativeCommitText, "(Ljava/lang/String;I)V"),
        BIND(SDLInputConnection, nativeSetComposingText, "(Ljava/lang/String;I)V"),
    };
#undef ACTIVITY
#undef BIND
    if (env->RegisterNatives(activity, lifecycle, std::size(lifecycle)) != JNI_OK ||
        env->RegisterNatives(input, keyboard, std::size(keyboard)) != JNI_OK) {
        return false;
    }
    SDL_Android_Init(env, activity);
    return !env->ExceptionCheck();
}
}  // namespace swd
