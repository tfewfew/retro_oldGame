#include "swd_native_sdl.h"

#include "swd_runtime.h"

#include <algorithm>
#include <cstdarg>
#include <iterator>
#include <string_view>

#include <SDL_log.h>
#include <SDL_render.h>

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

namespace {

bool PopupFormatMatches(std::string_view format, std::string_view conversions) {
    // The supported StringDB messages use bare %d, %x and %s, plus %%.
    for (auto next = format.find('%'); next != format.npos; next = format.find('%')) {
        format.remove_prefix(next + 1);
        if (format.empty()) {
            return false;
        }
        const char conversion = format.front();
        format.remove_prefix(1);
        if (conversion != '%') {
            if (conversions.empty() || conversions.front() != conversion) {
                return false;
            }
            conversions.remove_prefix(1);
        }
    }
    return conversions.empty();
}

}  // namespace

extern "C" void swd_log_popup(const char* format, const char* conversions, ...) {
    format = swd_format_string(format);
    if (!PopupFormatMatches(format, conversions)) {
        SDL_Log("%s", format);
        return;
    }
    va_list arguments;
    va_start(arguments, conversions);
    SDL_LogMessageV(SDL_LOG_CATEGORY_APPLICATION, SDL_LOG_PRIORITY_INFO, format, arguments);
    va_end(arguments);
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
