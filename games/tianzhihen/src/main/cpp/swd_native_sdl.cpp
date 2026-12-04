#include "swd_native_sdl.h"

#include "swd_sdl_abi.h"
#include "armbat/a32_machine.h"
#include "armbat/handles.h"
#include "armbat/src/hle/hle_format.h"
#include "swd_files.h"
#include "swd_imports.h"

#include <array>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <vector>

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
constexpr std::uint32_t kSdlBase = 0x06000000;
constexpr std::uint32_t kSdlLimit = 0x06100000;
struct Import {
    std::uint32_t address;
    const char* name;
    std::uint32_t target = 0;
};
Import imports[] = {
#include "swd_sdl_imports.inc"
};
}

extern "C" std::uint32_t swd_native_sdl_target(std::uint32_t address) {
    const auto found = std::lower_bound(std::begin(imports), std::end(imports), address,
        [](const Import& entry, std::uint32_t key) { return entry.address < key; });
    return found != std::end(imports) && found->address == address ? found->target : 0;
}

namespace swd {
bool IsNativeSdlAddress(std::uint32_t address) {
    return address >= kSdlBase && address < kSdlLimit;
}

bool BindNativeSdl(const armbat::HleRegistry& registry, std::string* error) {
    for (auto& entry : imports) {
        entry.target = registry.Resolve(entry.name);
        if (!entry.target) {
            *error = std::string("missing ARM64 SDL2 adapter for ") + entry.name;
            return false;
        }
    }
    return true;
}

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
}

namespace swd::sdl {
std::uint64_t InvokeCallback(Address entry, std::initializer_list<Address> words) {
    if (!entry) {
        return 0;
    }
    const std::vector<Address> args(words);
    Address low = 0, high = 0;
    if (auto* machine = armbat::CurrentGuestMachine(); machine && machine->Executing()) {
        low = machine->CallNestedPreservingRegisters(entry, args, &high);
    } else if (!Game()->RunOnGuestThread(entry, args, &low, &high)) {
        return 0;
    }
    return (std::uint64_t{high} << 32) | low;
}

Address CopyStaticString(const char* text) {
    if (!text) {
        return 0;
    }
    static std::mutex mutex;
    static std::unordered_map<std::string, Address> strings;
    const std::lock_guard lock(mutex);
    if (const auto found = strings.find(text); found != strings.end()) {
        return found->second;
    }
    const auto bytes = std::strlen(text) + 1;
    Allocation data;
    if (!data.Resize(bytes)) {
        return 0;
    }
    std::memcpy(Mapped(data.Get(), bytes, true), text, bytes);
    return strings.emplace(text, data.Take()).first->second;
}

namespace {
template<class T>
inline constexpr bool IsHandle = std::is_same_v<T, SDL_Window*> ||
    std::is_same_v<T, SDL_Renderer*> || std::is_same_v<T, SDL_Texture*> ||
    std::is_same_v<T, SDL_Thread*> || std::is_same_v<T, SDL_mutex*> ||
    std::is_same_v<T, SDL_sem*>;

template<class T>
T Argument(HleCall& call, std::size_t i) {
    const auto word = call.Arg(i);
    if constexpr (IsHandle<T>) {
        return static_cast<T>(armbat::LookupHostHandle(word));
    } else if constexpr (std::is_same_v<T, const char*>) {
        const auto text = ReadGameString(word);
        return text ? text->data() : nullptr;
    } else if constexpr (std::is_pointer_v<T>) {
        return Memory<std::remove_pointer_t<T>>(word);
    } else if constexpr (std::is_same_v<T, float>) {
        return std::bit_cast<float>(word);
    } else {
        static_assert(sizeof(T) <= sizeof(word));
        return static_cast<T>(word);
    }
}

template<class Result, class... Args, std::size_t... I>
void Forward(HleCall& call, Result (*function)(Args...), std::index_sequence<I...>) {
    if constexpr (std::is_void_v<Result>) {
        function(Argument<Args>(call, I)...);
        call.Return(0);
    } else {
        const auto result = function(Argument<Args>(call, I)...);
        if constexpr (IsHandle<Result>) {
            call.Return(armbat::RegisterHostHandle(result));
        } else if constexpr (std::is_same_v<Result, const char*>) {
            call.Return(CopyStaticString(result));
        } else {
            static_assert(sizeof(Result) <= sizeof(Address));
            call.Return(static_cast<Address>(result));
        }
    }
}

template<class Result, class... Args>
void Add(HleRegistry& registry, const char* name, Result (*function)(Args...)) {
    registry.Add(name, [function](HleCall& call) {
        Forward(call, function, std::index_sequence_for<Args...>{});
    });
}

template<class T>
void AddDestroy(HleRegistry& registry, const char* name, void (*function)(T*)) {
    registry.Add(name, [function](HleCall& call) {
        auto* handle = Argument<T*>(call, 0);
        armbat::UnregisterHostHandle(call.Arg(0));
        function(handle);
        call.Return(0);
    });
}

struct DisplayMode32 {
    Uint32 format;
    int w, h, refresh_rate;
    Address driverdata;
};
static_assert(sizeof(DisplayMode32) == 20 && offsetof(DisplayMode32, driverdata) == 16);

void ReturnMode(HleCall& call, int result, Address address, const SDL_DisplayMode& mode) {
    if (result == 0) {
        const DisplayMode32 data{mode.format, mode.w, mode.h, mode.refresh_rate,
                                 armbat::RegisterHostHandle(mode.driverdata)};
        result = Write(address, data) ? 0 : -1;
    }
    call.Return(result);
}

struct RendererInfo32 {
    Address name;
    Uint32 flags, num_texture_formats, texture_formats[16];
    int max_texture_width, max_texture_height;
};
static_assert(sizeof(RendererInfo32) == 84 && offsetof(RendererInfo32, texture_formats) == 12);

void ReturnRendererInfo(HleCall& call, int result, const SDL_RendererInfo& info) {
    if (result == 0) {
        RendererInfo32 data{CopyStaticString(info.name), info.flags, info.num_texture_formats,
                            {}, info.max_texture_width, info.max_texture_height};
        std::copy_n(info.texture_formats, std::size(data.texture_formats), data.texture_formats);
        result = Write(call.Arg(1), data) ? 0 : -1;
    }
    call.Return(result);
}

Address keyboard_state = 0;
void UpdateKeyboard() {
    if (keyboard_state) {
        int count = 0;
        const auto* keys = SDL_GetKeyboardState(&count);
        std::memcpy(Mapped(keyboard_state, count, true), keys, count);
    }
}

void PollEvent(HleCall& call) {
    static_assert(sizeof(SDL_Event) == 56 && offsetof(SDL_UserEvent, data1) == 16);
    constexpr std::size_t kEventBytes = 56;
    const auto address = call.Arg(0);
    auto* output = address ? Mapped(address, kEventBytes, true) : nullptr;
    SDL_Event event{};
    const int result = SDL_PollEvent(output ? &event : nullptr);
    UpdateKeyboard();
    if (result && output) {
        std::memcpy(output, &event, kEventBytes);
        if (event.type == SDL_DROPFILE) {
            const auto bytes = std::strlen(event.drop.file) + 1;
            Allocation path;
            if (path.Resize(bytes)) {
                std::memcpy(Mapped(path.Get(), bytes, true), event.drop.file, bytes);
            }
            Write(address + 8, path.Take());
            Write<Address>(address + 12, 0);
            SDL_free(event.drop.file);
        } else if (event.type == SDL_SYSWMEVENT) {
            // The Android backend supplies no native window-manager messages.
            Write<Address>(address + 8, 0);
            Write<Address>(address + 12, 0);
        } else if (event.type >= SDL_USEREVENT) {
            Write(address + 16, armbat::RegisterHostHandle(event.user.data1));
            Write(address + 20, armbat::RegisterHostHandle(event.user.data2));
            Write<std::uint64_t>(address + 24, 0);
        }
    }
    call.Return(result);
}

std::string Format(HleCall& call, unsigned index) {
    std::string format;
    if (!call.ReadCString(call.Arg(index), format, 1u << 16)) {
        return {};
    }
    return armbat::detail::RenderFormat(armbat::detail::MakeCallReader(call, index + 1), format);
}

struct ThreadCallback {
    Address entry, argument;
};

int RunThread(void* opaque) {
    const std::unique_ptr<ThreadCallback> callback(static_cast<ThreadCallback*>(opaque));
    return Int(InvokeCallback(callback->entry, {callback->argument}));
}

}  // namespace
}  // namespace swd::sdl

namespace swd {
void RegisterNativeSdl(armbat::HleRegistry& registry, armbat::GuestStdio& stdio) {
    using namespace sdl;
#define DIRECT(name) Add(registry, #name, name)
#define DESTROY(name) AddDestroy(registry, #name, name)
    DIRECT(SDL_ClearError);
    DIRECT(SDL_CreateMutex);
    DIRECT(SDL_CreateRenderer);
    DIRECT(SDL_CreateSemaphore);
    DIRECT(SDL_CreateTexture);
    DIRECT(SDL_CreateWindow);
    DIRECT(SDL_Delay);
    DESTROY(SDL_DestroyMutex);
    DESTROY(SDL_DestroyRenderer);
    DESTROY(SDL_DestroySemaphore);
    DESTROY(SDL_DestroyTexture);
    DESTROY(SDL_DestroyWindow);
    DIRECT(SDL_Error);
    DIRECT(SDL_GetCurrentVideoDriver);
    DIRECT(SDL_GetDisplayBounds);
    DIRECT(SDL_GetDisplayName);
    DIRECT(SDL_GetKeyName);
    DIRECT(SDL_GetNumDisplayModes);
    DIRECT(SDL_GetNumRenderDrivers);
    DIRECT(SDL_GetNumVideoDisplays);
    DIRECT(SDL_GetNumVideoDrivers);
    DIRECT(SDL_GetPixelFormatName);
    DIRECT(SDL_GetTicks);
    DIRECT(SDL_GetVideoDriver);
    DIRECT(SDL_GetWindowFlags);
    DIRECT(SDL_GetWindowFromID);
    DIRECT(SDL_GetWindowSize);
    DIRECT(SDL_GL_SetAttribute);
    DIRECT(SDL_IntersectRect);
    DIRECT(SDL_LockMutex);
    DIRECT(SDL_PixelFormatEnumToMasks);
    DIRECT(SDL_Quit);
    DIRECT(SDL_RenderClear);
    DIRECT(SDL_RenderCopy);
    DIRECT(SDL_RenderPresent);
    DIRECT(SDL_RenderSetLogicalSize);
    DIRECT(SDL_RenderSetScale);
    DIRECT(SDL_SemPost);
    DIRECT(SDL_SemValue);
    DIRECT(SDL_SemWait);
    DIRECT(SDL_SetHint);
    DIRECT(SDL_SetMainReady);
    DIRECT(SDL_SetRenderDrawColor);
    DIRECT(SDL_SetWindowFullscreen);
    DIRECT(SDL_SetWindowMaximumSize);
    DIRECT(SDL_SetWindowMinimumSize);
    DIRECT(SDL_ShowWindow);
    DIRECT(SDL_UnlockMutex);
    DIRECT(SDL_VideoInit);
#undef DESTROY
#undef DIRECT

    for (const char* name : {"abs", "calloc", "free", "getenv", "isspace", "malloc", "memcmp",
                             "memcpy", "memset", "realloc", "snprintf", "sscanf", "strcasecmp",
                             "strchr", "strcmp", "strlcpy", "strlen", "strncasecmp", "strncmp"}) {
        registry.AddAlias(std::string("SDL_") + name, name);
    }
    registry.Add("SDL_strdup", [](HleCall& call) {
        std::uint64_t size = 0;
        Allocation data;
        if (call.CStringLength(call.Arg(0), size) && size < UINT32_MAX && data.Resize(size + 1) &&
            call.CopyWithin(data.Get(), call.Arg(0), size + 1)) {
            call.Return(data.Take());
        } else {
            call.Return(0);
        }
    });
    registry.Add("SDL_GetError", [](HleCall& call) {
        thread_local Address address = Game()->Heap().Allocate(1024);
        if (address) {
            SDL_strlcpy(reinterpret_cast<char*>(Mapped(address, 1024, true)), SDL_GetError(), 1024);
        }
        call.Return(address);
    });
    registry.Add("SDL_SetError", [](HleCall& call) {
        call.Return(SDL_SetError("%s", Format(call, 0).c_str()));
    });
    registry.Add("SDL_Log", [](HleCall& call) {
        SDL_Log("%s", Format(call, 0).c_str());
        call.Return(0);
    });
    registry.Add("SDL_LogError", [](HleCall& call) {
        SDL_LogError(Int(call.Arg(0)), "%s", Format(call, 1).c_str());
        call.Return(0);
    });
    registry.Add("SDL_GetDesktopDisplayMode", [](HleCall& call) {
        SDL_DisplayMode mode{};
        ReturnMode(call, SDL_GetDesktopDisplayMode(Int(call.Arg(0)), &mode), call.Arg(1), mode);
    });
    registry.Add("SDL_GetDisplayMode", [](HleCall& call) {
        SDL_DisplayMode mode{};
        ReturnMode(call, SDL_GetDisplayMode(Int(call.Arg(0)), Int(call.Arg(1)), &mode), call.Arg(2), mode);
    });
    registry.Add("SDL_SetWindowDisplayMode", [](HleCall& call) {
        auto* window = Argument<SDL_Window*>(call, 0);
        DisplayMode32 data{};
        if (!call.Arg(1)) {
            call.Return(SDL_SetWindowDisplayMode(window, nullptr));
        } else if (Read(call.Arg(1), data)) {
            SDL_DisplayMode mode{data.format, data.w, data.h, data.refresh_rate,
                                 armbat::LookupHostHandle(data.driverdata)};
            call.Return(SDL_SetWindowDisplayMode(window, &mode));
        } else {
            call.Return(-1);
        }
    });
    registry.Add("SDL_GetRenderDriverInfo", [](HleCall& call) {
        SDL_RendererInfo info{};
        ReturnRendererInfo(call, SDL_GetRenderDriverInfo(Int(call.Arg(0)), &info), info);
    });
    registry.Add("SDL_GetRendererInfo", [](HleCall& call) {
        SDL_RendererInfo info{};
        ReturnRendererInfo(call, SDL_GetRendererInfo(Argument<SDL_Renderer*>(call, 0), &info), info);
    });
    registry.Add("SDL_CreateTextureFromSurface", [](HleCall& call) {
        auto* surface = SurfaceForRead(call.Arg(1));
        auto* renderer = Argument<SDL_Renderer*>(call, 0);
        call.Return(armbat::RegisterHostHandle(surface ? SDL_CreateTextureFromSurface(renderer, surface) : nullptr));
    });
    registry.Add("SDL_UpdateTexture", [](HleCall& call) {
        auto* texture = Argument<SDL_Texture*>(call, 0);
        const auto* rect = Argument<const SDL_Rect*>(call, 1);
        const int pitch = Int(call.Arg(3));
        int height = 0;
        if (rect) {
            height = rect->h;
        } else if (SDL_QueryTexture(texture, nullptr, nullptr, nullptr, &height) < 0) {
            call.Return(-1);
            return;
        }
        const auto* pixels = pitch > 0 && height >= 0
            ? Memory<const Uint8>(call.Arg(2), std::uint64_t{static_cast<unsigned>(pitch)} * height)
            : nullptr;
        call.Return(pixels ? SDL_UpdateTexture(texture, rect, pixels, pitch) : -1);
    });
    registry.Add("SDL_GetKeyboardState", [](HleCall& call) {
        int count = 0;
        SDL_GetKeyboardState(&count);
        if (!keyboard_state) {
            keyboard_state = Game()->Heap().Allocate(count);
        }
        UpdateKeyboard();
        Write(call.Arg(0), count);
        call.Return(keyboard_state);
    });
    registry.Add("SDL_PollEvent", PollEvent);
    registry.Add("SDL_GetNumTouchFingers", [](HleCall& call) {
        const auto id = std::uint64_t{call.Arg(0)} | (std::uint64_t{call.Arg(1)} << 32);
        call.Return(SDL_GetNumTouchFingers(std::bit_cast<Sint64>(id)));
    });
    registry.Add("SDL_GetTouchFinger", [](HleCall& call) {
        const auto id = std::uint64_t{call.Arg(0)} | (std::uint64_t{call.Arg(1)} << 32);
        const auto* finger = SDL_GetTouchFinger(std::bit_cast<Sint64>(id), Int(call.Arg(2)));
        // Both ABIs lay out one int64 followed by three floats.
        static_assert(sizeof(SDL_Finger) == 24 && offsetof(SDL_Finger, x) == 8);
        static std::unordered_map<std::uint64_t, std::unordered_map<SDL_FingerID, Address>> fingers;
        if (!finger) {
            call.Return(0);
            return;
        }
        auto& address = fingers[id][finger->id];
        if (!address) {
            address = Game()->Heap().Allocate(sizeof(*finger));
        }
        call.Return(Write(address, *finger) ? address : 0);
    });
    registry.Add("SDL_CreateThread", [](HleCall& call) {
        if (!call.Arg(0)) {
            call.Return(0);
            return;
        }
        auto callback = std::make_unique<ThreadCallback>(ThreadCallback{call.Arg(0), call.Arg(2)});
        auto* thread = SDL_CreateThread(RunThread, Argument<const char*>(call, 1), callback.get());
        if (thread) {
            callback.release();
        }
        call.Return(armbat::RegisterHostHandle(thread));
    });
    registry.Add("SDL_WaitThread", [](HleCall& call) {
        auto* thread = Argument<SDL_Thread*>(call, 0);
        armbat::UnregisterHostHandle(call.Arg(0));
        SDL_WaitThread(thread, Argument<int*>(call, 1));
        call.Return(0);
    });
    InitializeGameFiles(stdio);
    RegisterRw(registry, stdio);
    RegisterSurfaces(registry);
    RegisterAudio(registry);
}
}  // namespace swd
