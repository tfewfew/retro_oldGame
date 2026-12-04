#include "swd_android.h"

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
    if (!InitializeAndroid(env, callbacks)) {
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
T Read(Address address) {
    T value{};
    if (const auto* bytes = Mapped(address, sizeof(value))) {
        std::memcpy(&value, bytes, sizeof(value));
    }
    return value;
}

template <typename T>
void Write(Address address, T value) {
    if (auto* bytes = Mapped(address, sizeof(value), true)) {
        std::memcpy(bytes, &value, sizeof(value));
    }
}

enum class SdlEntry : Address {
    FlushEvents = 0x2ef01,
    AppEvent = 0x2f349,
    CommitText = 0x3070d,
    ComposeText = 0x3077d,
    SendQuit = 0x318a1,
    WindowEvent = 0x31e91,
    RemoveJoystick = 0x34f75,
    AddJoystick = 0x3509d,
    Joy = 0x35251,
    PadDown = 0x352a9,
    PadUp = 0x352f1,
    Hat = 0x35339,
    SemValue = 0x50e01,
    SemPost = 0x50e25,
    EGLMakeCurrent = 0x72c71,
    EGLCreateSurface = 0x72e2d,
    EGLDestroySurface = 0x72e75,
    VideoDevice = 0x76f69,
    SwapWindow = 0x79ba9,
    StopTextInput = 0x79d39,
    KeyDown = 0x7a595,
    KeyUp = 0x7a5dd,
    Touch = 0x7a6a1,
    Resize = 0x7aac1,
};

enum AppEvent : std::uint32_t {
    Terminating = 0x101,
    LowMemory = 0x102,
    WillEnterBackground = 0x103,
    DidEnterBackground = 0x104,
    WillEnterForeground = 0x105,
    DidEnterForeground = 0x106,
};

enum WindowEvent : std::uint32_t {
    Minimized = 7,
    Restored = 9,
    FocusGained = 12,
    FocusLost = 13,
};

constexpr Address kWindow = 0xbbca0;
constexpr Address kResumeSemaphore = 0xbbca4;
constexpr Address kPauseSemaphore = 0xbbca8;
constexpr Address kWindowDriverData = 0x88;
constexpr Address kEglSurface = 0;
constexpr Address kNativeWindow = 8;

std::uint32_t Sdl(SdlEntry entry, std::initializer_list<std::uint32_t> words = {}) {
    return Invoke(sdl_base + static_cast<Address>(entry), words);
}

Address Window() {
    return Read<Address>(sdl_base + kWindow);
}

Address WindowDriverData() {
    const auto window = Window();
    return window ? Read<Address>(window + kWindowDriverData) : 0;
}

void WakeSurfaceThread(Address semaphore_offset) {
    const auto semaphore = Read<Address>(sdl_base + semaphore_offset);
    if (semaphore && Sdl(SdlEntry::SemValue, {semaphore}) == 0) {
        Sdl(SdlEntry::SemPost, {semaphore});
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

void SendText(JNIEnv* env, jstring text, bool composing) {
    if (!text) {
        return;
    }
    const auto utf = JavaString(env, text);
    GameAllocation buffer(utf.size() + 1);
    if (env->ExceptionCheck() || !buffer.Get()) {
        return;
    }
    std::memcpy(buffer.Data(), utf.c_str(), utf.size() + 1);
    if (composing) {
        Sdl(SdlEntry::ComposeText, {buffer.Get(), 0, 0});
    } else {
        Sdl(SdlEntry::CommitText, {buffer.Get()});
    }
}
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
    constexpr Address kSetMainReady = 0xf945;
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
    Invoke(sdl_base + kSetMainReady, {});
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

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_nativePause(JNIEnv*, jclass) {
    if (const auto window = Window()) {
        Sdl(SdlEntry::WindowEvent, {window, FocusLost, 0, 0});
        Sdl(SdlEntry::WindowEvent, {Window(), Minimized, 0, 0});
        Sdl(SdlEntry::AppEvent, {WillEnterBackground});
        Sdl(SdlEntry::AppEvent, {DidEnterBackground});
        WakeSurfaceThread(kPauseSemaphore);
    }
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_nativeResume(JNIEnv*, jclass) {
    if (Window()) {
        Sdl(SdlEntry::AppEvent, {WillEnterForeground});
        Sdl(SdlEntry::AppEvent, {DidEnterForeground});
        Sdl(SdlEntry::WindowEvent, {Window(), FocusGained, 0, 0});
        Sdl(SdlEntry::WindowEvent, {Window(), Restored, 0, 0});
        WakeSurfaceThread(kResumeSemaphore);
    }
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_nativeQuit(JNIEnv*, jclass) {
    Sdl(SdlEntry::FlushEvents, {0, 0xffff});
    Sdl(SdlEntry::SendQuit);
    Sdl(SdlEntry::AppEvent, {Terminating});
    WakeSurfaceThread(kResumeSemaphore);
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_nativeLowMemory(JNIEnv*, jclass) {
    Sdl(SdlEntry::AppEvent, {LowMemory});
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_nativeFlipBuffers(JNIEnv*, jclass) {
    Sdl(SdlEntry::SwapWindow, {Window()});
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeSurfaceChanged(JNIEnv*, jclass) {
    const auto data = WindowDriverData();
    if (data && !Read<Address>(data + kEglSurface)) {
        const auto video = Sdl(SdlEntry::VideoDevice);
        if (const auto previous = Read<Address>(data + kNativeWindow)) {
            Invoke(sdl_base + 0xf3bc, {previous}); // ANativeWindow_release
        }
        const auto window = NativeWindow();
        Write(data + kNativeWindow, window);
        Write(data + kEglSurface, Sdl(SdlEntry::EGLCreateSurface, {video, window}));
    }
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeSurfaceDestroyed(JNIEnv*, jclass) {
    const auto data = WindowDriverData();
    if (data) {
        const auto surface = Read<Address>(data + kEglSurface);
        if (surface) {
            const auto video = Sdl(SdlEntry::VideoDevice);
            Sdl(SdlEntry::EGLMakeCurrent, {video, 0, 0});
            Sdl(SdlEntry::EGLDestroySurface, {video, surface});
            Write(data + kEglSurface, Address{0});
        }
    }
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeResize(
        JNIEnv*, jclass, jint width, jint height, jint format, jfloat rate) {
    Sdl(SdlEntry::Resize, {Address(width), Address(height), Address(format), std::bit_cast<Address>(rate)});
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeTouch(
        JNIEnv*, jclass, jint device, jint finger, jint action, jfloat x, jfloat y, jfloat pressure) {
    Sdl(SdlEntry::Touch, {Address(device), Address(finger), Address(action),
                          std::bit_cast<Address>(x), std::bit_cast<Address>(y), std::bit_cast<Address>(pressure)});
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeKeyDown(
        JNIEnv*, jclass, jint key) {
    Sdl(SdlEntry::KeyDown, {Address(key)});
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeKeyUp(
        JNIEnv*, jclass, jint key) {
    Sdl(SdlEntry::KeyUp, {Address(key)});
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeKeyboardFocusLost(
        JNIEnv*, jclass) {
    Sdl(SdlEntry::StopTextInput);
}

extern "C" JNIEXPORT jint JNICALL Java_com_softstar_swd3e_SDLActivity_onNativePadDown(
        JNIEnv*, jclass, jint device, jint key) {
    return std::bit_cast<jint>(Sdl(SdlEntry::PadDown, {Address(device), Address(key)}));
}

extern "C" JNIEXPORT jint JNICALL Java_com_softstar_swd3e_SDLActivity_onNativePadUp(
        JNIEnv*, jclass, jint device, jint key) {
    return std::bit_cast<jint>(Sdl(SdlEntry::PadUp, {Address(device), Address(key)}));
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeJoy(
        JNIEnv*, jclass, jint device, jint axis, jfloat value) {
    Sdl(SdlEntry::Joy, {Address(device), Address(axis), std::bit_cast<Address>(value)});
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLActivity_onNativeHat(
        JNIEnv*, jclass, jint device, jint hat, jint x, jint y) {
    Sdl(SdlEntry::Hat, {Address(device), Address(hat), Address(x), Address(y)});
}

extern "C" JNIEXPORT jint JNICALL Java_com_softstar_swd3e_SDLActivity_nativeAddJoystick(
        JNIEnv* env, jclass, jint device, jstring name, jint accel, jint buttons, jint axes, jint hats, jint balls) {
    if (!name) {
        return -1;
    }
    const auto utf = JavaString(env, name);
    GameAllocation buffer(utf.size() + 1);
    if (env->ExceptionCheck() || !buffer.Get()) {
        return -1;
    }
    std::memcpy(buffer.Data(), utf.c_str(), utf.size() + 1);
    return std::bit_cast<jint>(Sdl(SdlEntry::AddJoystick, {Address(device), buffer.Get(), Address(accel),
                                                           Address(buttons), Address(axes), Address(hats), Address(balls)}));
}

extern "C" JNIEXPORT jint JNICALL Java_com_softstar_swd3e_SDLActivity_nativeRemoveJoystick(
        JNIEnv*, jclass, jint device) {
    return std::bit_cast<jint>(Sdl(SdlEntry::RemoveJoystick, {Address(device)}));
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLInputConnection_nativeCommitText(
        JNIEnv* env, jobject, jstring text, jint) {
    SendText(env, text, false);
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_SDLInputConnection_nativeSetComposingText(
        JNIEnv* env, jobject, jstring text, jint) {
    SendText(env, text, true);
}
