#include "swd_android.h"

#include <android/native_window_jni.h>
#include <unistd.h>

#include <algorithm>
#include <array>
#include <bit>
#include <cerrno>
#include <climits>
#include <cstdio>
#include <cstring>
#include <limits>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <vector>

#include "armbat/guest_container.h"
#include "armbat/guest_heap.h"
#include "armbat/handles.h"
#include "armbat/log.h"
#include "rc_runtime.h"

extern "C" void swd_enable_game_state();

namespace swd {
namespace {
JavaVM* vm = nullptr;
jclass platform_class = nullptr, activity_class = nullptr, string_class = nullptr;

struct Methods {
    jmethodID surface, game_path, install, language, resource, external_state, power;
    jmethodID clipboard_set, clipboard_get, clipboard_has, message_box;
    jmethodID flip, title, audio_init, audio_short, audio_byte, audio_quit;
    jmethodID touch_ids, poll_devices, send_message, show_text;
} methods{};

struct AttachedThread {
    bool attached = false;
    ~AttachedThread() {
        if (attached) {
            vm->DetachCurrentThread();
        }
    }
};
thread_local AttachedThread attachment;

class LocalFrame {
public:
    explicit LocalFrame(jint capacity = 8) : env_(Environment()) {
        if (env_ && env_->PushLocalFrame(capacity) < 0) {
            env_->ExceptionClear();
            env_ = nullptr;
        }
    }
    ~LocalFrame() {
        if (env_) {
            if (env_->ExceptionCheck()) {
                env_->ExceptionClear();
                ARMBAT_LOG_ERROR("SwdAndroid", "Android platform callback failed");
            }
            env_->PopLocalFrame(nullptr);
        }
    }
    explicit operator bool() const { return env_; }
    JNIEnv* operator->() const { return env_; }
    JNIEnv* Get() const { return env_; }

private:
    JNIEnv* env_;
};

jclass GlobalClass(JNIEnv* env, const char* name) {
    auto local = env->FindClass(name);
    if (!local) {
        return nullptr;
    }
    auto global = static_cast<jclass>(env->NewGlobalRef(local));
    env->DeleteLocalRef(local);
    return global;
}

enum class Path : jint { Internal, External, Saves, Target, Obb, Shared };

std::optional<std::string> PlatformPath(Path path) {
    LocalFrame frame;
    if (!frame) {
        return std::nullopt;
    }
    const auto result = static_cast<jstring>(
        frame->CallStaticObjectMethod(platform_class, methods.game_path, static_cast<jint>(path)));
    if (!result || frame->ExceptionCheck()) {
        return std::nullopt;
    }
    return JavaString(frame.Get(), result);
}

void CopyPath(Address output, Path path) {
    const auto text = PlatformPath(path).value_or("");
    if (auto* buffer = Mapped(output, text.size() + 1, true)) {
        std::memcpy(buffer, text.c_str(), text.size() + 1);
    }
}

Address AllocateString(std::string_view value) {
    auto& heap = Game()->Heap();
    const auto address = heap.Allocate(value.size() + 1);
    auto* target = Mapped(address, value.size() + 1, true);
    if (!target) {
        if (address) {
            heap.Release(address);
        }
        return 0;
    }
    std::memcpy(target, value.data(), value.size());
    target[value.size()] = std::byte{0};
    return address;
}

Address PersistentPath(Path path, std::once_flag& once, Address& address) {
    const auto value = PlatformPath(path);
    if (!value || value->empty()) {
        return 0;
    }
    std::call_once(once, [&] { address = AllocateString(*value); });
    return address;
}

template <typename T>
T Read(Address address) {
    T result{};
    if (const auto* bytes = Mapped(address, sizeof(result))) {
        std::memcpy(&result, bytes, sizeof(result));
    }
    return result;
}

template <typename T>
void Write(Address address, T value) {
    if (auto* bytes = Mapped(address, sizeof(value), true)) {
        std::memcpy(bytes, &value, sizeof(value));
    }
}

void Return(rc_state* state, std::uint32_t value = 0) {
    state->r[0] = value;
    rc_set_pc(state, state->r[14]);
}

void Return64(rc_state* state, std::int64_t value) {
    state->r[1] = static_cast<std::uint64_t>(value) >> 32;
    Return(state, static_cast<std::uint32_t>(value));
}

struct Resource {
    explicit Resource(int fd, std::int64_t start, std::int64_t size)
        : descriptor(fd), offset(start), length(size) {}
    ~Resource() { close(descriptor); }

    Resource(const Resource&) = delete;
    Resource& operator=(const Resource&) = delete;

    const int descriptor;
    const std::int64_t offset, length;
    std::int64_t position = 0;
    std::mutex mutex;
};

std::mutex resources_mutex;
std::unordered_map<Address, std::shared_ptr<Resource>> resources;

std::shared_ptr<Resource> FindResource(Address rwops) {
    const std::lock_guard lock(resources_mutex);
    const auto found = resources.find(rwops);
    return found == resources.end() ? nullptr : found->second;
}

std::shared_ptr<Resource> OpenResource(std::string_view name) {
    LocalFrame frame;
    if (!frame) {
        return nullptr;
    }
    const auto path = frame->NewStringUTF(name.data());
    if (!path) {
        return nullptr;
    }
    auto region = static_cast<jlongArray>(
        frame->CallStaticObjectMethod(platform_class, methods.resource, path));
    if (frame->ExceptionCheck()) {
        // SDL uses a failed resource lookup to select the next path.
        frame->ExceptionClear();
        return nullptr;
    }
    std::array<jlong, 3> values{};
    if (!region || frame->GetArrayLength(region) != values.size()) {
        return nullptr;
    }
    frame->GetLongArrayRegion(region, 0, values.size(), values.data());
    if (frame->ExceptionCheck() || values[0] < 0 || values[0] > INT_MAX) {
        return nullptr;
    }
    int fd = values[0];
    if (values[1] < 0 || values[2] < 0 || values[1] > INT64_MAX - values[2]) {
        close(fd);
        return nullptr;
    }
    return std::make_shared<Resource>(fd, values[1], values[2]);
}

Address audio_buffer = 0;
jsize audio_samples = 0;
jarray audio_array = nullptr;
bool audio_short_samples = false;

void CloseAudio() {
    LocalFrame frame;
    if (frame) {
        frame->CallStaticVoidMethod(activity_class, methods.audio_quit);
        if (audio_array) {
            frame->DeleteGlobalRef(audio_array);
        }
    }
    if (audio_buffer) {
        Game()->Heap().Release(audio_buffer);
    }
    audio_array = nullptr;
    audio_buffer = 0;
    audio_samples = 0;
}

jstring NewGameString(JNIEnv* env, Address address) {
    const auto text = ReadGameString(address).value_or("");
    return env->NewStringUTF(text.data());
}

struct Dialog {
    std::int32_t flags;
    Address window, title, text;
    std::int32_t count;
    Address buttons, colors;
};
struct DialogButton {
    std::int32_t flags, id;
    Address text;
};
static_assert(sizeof(Dialog) == 28 && sizeof(DialogButton) == 12);

int ShowMessageBox(Address input, Address output) {
    const Dialog dialog = Read<Dialog>(input);
    if (!Mapped(input, sizeof(dialog)) || dialog.count < 0 ||
        (dialog.count && !Mapped(dialog.buttons, sizeof(DialogButton) * dialog.count))) {
        return -1;
    }
    LocalFrame frame(16);
    if (!frame) {
        return -1;
    }
    const auto title = NewGameString(frame.Get(), dialog.title);
    const auto text = NewGameString(frame.Get(), dialog.text);
    const auto flags = frame->NewIntArray(dialog.count);
    const auto ids = frame->NewIntArray(dialog.count);
    const auto buttons = frame->NewObjectArray(dialog.count, string_class, nullptr);
    if (frame->ExceptionCheck() || !title || !text || !flags || !ids || !buttons) {
        return -1;
    }
    for (int i = 0; i < dialog.count; ++i) {
        const auto button = Read<DialogButton>(dialog.buttons + i * sizeof(DialogButton));
        const auto label = NewGameString(frame.Get(), button.text);
        if (!label) {
            return -1;
        }
        frame->SetIntArrayRegion(flags, i, 1, &button.flags);
        frame->SetIntArrayRegion(ids, i, 1, &button.id);
        frame->SetObjectArrayElement(buttons, i, label);
        frame->DeleteLocalRef(label);
        if (frame->ExceptionCheck()) {
            return -1;
        }
    }

    jintArray colors = nullptr;
    if (dialog.colors) {
        const auto* color = Mapped(dialog.colors, 15);
        if (!color) {
            return -1;
        }
        std::array<jint, 5> rgb{};
        for (std::size_t i = 0; i < rgb.size(); ++i) {
            rgb[i] = std::to_integer<jint>(color[i * 3]) << 16 |
                     std::to_integer<jint>(color[i * 3 + 1]) << 8 |
                     std::to_integer<jint>(color[i * 3 + 2]);
        }
        colors = frame->NewIntArray(rgb.size());
        if (!colors) {
            return -1;
        }
        frame->SetIntArrayRegion(colors, 0, rgb.size(), rgb.data());
    }
    const jint selected = frame->CallStaticIntMethod(platform_class, methods.message_box,
            dialog.flags, title, text, flags, ids, buttons, colors);
    if (frame->ExceptionCheck()) {
        return -1;
    }
    Write(output, selected);
    return 0;
}
}  // namespace

JNIEnv* Environment() {
    if (!vm) {
        return nullptr;
    }
    JNIEnv* env = nullptr;
    if (vm->GetEnv(reinterpret_cast<void**>(&env), JNI_VERSION_1_6) == JNI_OK) {
        return env;
    }
    if (vm->AttachCurrentThread(&env, nullptr) != JNI_OK) {
        return nullptr;
    }
    attachment.attached = true;
    return env;
}

bool InitializeAndroid(JNIEnv* env, jclass callbacks) {
    if (!callbacks || env->GetJavaVM(&vm) != JNI_OK) {
        return false;
    }
    platform_class = static_cast<jclass>(env->NewGlobalRef(callbacks));
    activity_class = GlobalClass(env, "com/softstar/swd3e/SDLActivity");
    string_class = GlobalClass(env, "java/lang/String");
    if (!platform_class || !activity_class || !string_class || env->ExceptionCheck()) {
        return false;
    }
    const auto bind = [&](jclass owner, jmethodID& field, const char* name, const char* signature) {
        if (!env->ExceptionCheck()) {
            field = env->GetStaticMethodID(owner, name, signature);
        }
    };
    bind(platform_class, methods.surface, "surface", "()Landroid/view/Surface;");
    bind(platform_class, methods.game_path, "gamePath", "(I)Ljava/lang/String;");
    bind(platform_class, methods.install, "installGame", "()V");
    bind(platform_class, methods.language, "gameLanguage", "()I");
    bind(platform_class, methods.resource, "openResource", "(Ljava/lang/String;)[J");
    bind(platform_class, methods.external_state, "externalStorageState", "()I");
    bind(platform_class, methods.power, "batteryInfo", "()[I");
    bind(platform_class, methods.clipboard_set, "setClipboard", "(Ljava/lang/String;)V");
    bind(platform_class, methods.clipboard_get, "getClipboard", "()Ljava/lang/String;");
    bind(platform_class, methods.clipboard_has, "hasClipboard", "()Z");
    bind(platform_class, methods.message_box, "messageBox", "(ILjava/lang/String;Ljava/lang/String;[I[I[Ljava/lang/String;[I)I");
    bind(activity_class, methods.flip, "flipBuffers", "()V");
    bind(activity_class, methods.title, "setActivityTitle", "(Ljava/lang/String;)Z");
    bind(activity_class, methods.audio_init, "audioInit", "(IZZI)I");
    bind(activity_class, methods.audio_short, "audioWriteShortBuffer", "([S)V");
    bind(activity_class, methods.audio_byte, "audioWriteByteBuffer", "([B)V");
    bind(activity_class, methods.audio_quit, "audioQuit", "()V");
    bind(activity_class, methods.touch_ids, "inputGetInputDeviceIds", "(I)[I");
    bind(activity_class, methods.poll_devices, "pollInputDevices", "()V");
    bind(activity_class, methods.send_message, "sendMessage", "(II)Z");
    bind(activity_class, methods.show_text, "showTextInput", "(IIII)Z");
    return !env->ExceptionCheck();
}

Address NativeWindow() {
    LocalFrame frame;
    if (!frame) {
        return 0;
    }
    const jobject surface = frame->CallStaticObjectMethod(platform_class, methods.surface);
    if (!surface || frame->ExceptionCheck()) {
        return 0;
    }
    ANativeWindow* const window = ANativeWindow_fromSurface(frame.Get(), surface);
    if (!window) {
        return 0;
    }
    static std::mutex registration;
    const std::lock_guard lock(registration);
    if (const auto existing = armbat::FindHostHandle(window)) {
        ANativeWindow_release(window);
        return existing;
    }
    return armbat::RegisterHostHandle(window);
}

}  // namespace swd

using namespace swd;

// These entry points are called by the remaining lifted game or SDL code.
// Only plain data crosses their memory boundary. ART references stay native.
extern "C" {

void swd_f_0002bbd4(rc_state* s) {
    swd_enable_game_state();
    LocalFrame frame;
    if (frame) {
        frame->CallStaticVoidMethod(platform_class, methods.install);
    }
    Return(s);
}

void swd_f_0002bfa4(rc_state* s) { CopyPath(s->r[0], Path::Obb); Return(s); }
void swd_f_0002c194(rc_state* s) { CopyPath(s->r[0], Path::External); Return(s); }
void swd_f_0002c1f0(rc_state* s) { CopyPath(s->r[0], Path::Internal); Return(s); }
void swd_f_0002c264(rc_state* s) { CopyPath(s->r[0], Path::Saves); Return(s); }
void swd_f_0002c2c0(rc_state* s) { CopyPath(s->r[0], Path::Target); Return(s); }

void swd_f_0002c24c(rc_state* s) {
    LocalFrame frame;
    const auto language = frame ? frame->CallStaticIntMethod(platform_class, methods.language) : 2;
    Return(s, frame && !frame->ExceptionCheck() ? language : 2);
}

void sdl_f_0002c9cc(rc_state* s) { Return(s, NativeWindow()); }

void sdl_f_0002ca48(rc_state* s) {
    if (LocalFrame frame; frame) {
        frame->CallStaticVoidMethod(activity_class, methods.flip);
    }
    Return(s);
}

void sdl_f_0002ca64(rc_state* s) {
    if (LocalFrame frame; frame) {
        const auto title = NewGameString(frame.Get(), s->r[0]);
        if (title) {
            frame->CallStaticBooleanMethod(activity_class, methods.title, title);
        }
    }
    Return(s);
}

void sdl_f_0002d0b8(rc_state* s) { Return(s, Environment() != nullptr); }

void sdl_f_0002d270(rc_state* s) {
    const jint rate = s->r[0], channels = s->r[2], frames = s->r[3];
    const bool wide = s->r[1] != 0;
    const auto samples = static_cast<std::int64_t>(frames) * channels;
    if (frames <= 0 || channels < 1 || channels > 2 || samples > INT_MAX / 2) {
        Return(s);
        return;
    }
    LocalFrame frame;
    if (!frame || frame->CallStaticIntMethod(activity_class, methods.audio_init,
            rate, wide, channels == 2, frames) != 0 || frame->ExceptionCheck()) {
        Return(s);
        return;
    }

    const auto array = wide ? static_cast<jarray>(frame->NewShortArray(samples)) :
                              static_cast<jarray>(frame->NewByteArray(samples));
    const auto bytes = samples * (wide ? 2 : 1);
    if (array && !frame->ExceptionCheck()) {
        audio_array = static_cast<jarray>(frame->NewGlobalRef(array));
        audio_buffer = Game()->Heap().Allocate(bytes);
    }
    if (!audio_array || !audio_buffer) {
        if (frame->ExceptionCheck()) {
            frame->ExceptionClear();
        }
        CloseAudio();
        Return(s);
        return;
    }
    std::memset(Mapped(audio_buffer, bytes, true), 0, bytes);
    audio_samples = samples;
    audio_short_samples = wide;
    Return(s, frames);
}

void sdl_f_0002d3ac(rc_state* s) { Return(s, audio_buffer); }

void sdl_f_0002d3b8(rc_state* s) {
    const auto* audio = Mapped(audio_buffer, audio_samples * (audio_short_samples ? 2u : 1u));
    if (LocalFrame frame; frame && audio && audio_array) {
        if (audio_short_samples) {
            frame->SetShortArrayRegion(static_cast<jshortArray>(audio_array), 0, audio_samples,
                                      reinterpret_cast<const jshort*>(audio));
        } else {
            frame->SetByteArrayRegion(static_cast<jbyteArray>(audio_array), 0, audio_samples,
                                     reinterpret_cast<const jbyte*>(audio));
        }
        if (!frame->ExceptionCheck()) {
            frame->CallStaticVoidMethod(activity_class,
                audio_short_samples ? methods.audio_short : methods.audio_byte, audio_array);
        }
    }
    Return(s);
}

void sdl_f_0002d40c(rc_state* s) { CloseAudio(); Return(s); }

void sdl_f_0002d43c(rc_state* s) {
    const auto name = ReadGameString(s->r[1]);
    if (!Mapped(s->r[0], 0x3c, true) || !name) {
        Return(s, -1);
        return;
    }
    auto resource = OpenResource(*name);
    if (!resource) {
        Return(s, -1);
        return;
    }
    const std::lock_guard lock(resources_mutex);
    resources.insert_or_assign(s->r[0], std::move(resource));
    Return(s);
}

void sdl_f_0002d4c8(rc_state* s) {
    const auto resource = FindResource(s->r[0]);
    const std::uint32_t item_size = s->r[2];
    if (!resource || !item_size || !s->r[3]) {
        Return(s);
        return;
    }
    const std::lock_guard lock(resource->mutex);
    const auto wanted = std::uint64_t{item_size} * s->r[3];
    const auto remaining = resource->length - resource->position;
    const auto bytes = std::min<std::uint64_t>(wanted, remaining);
    auto* target = bytes <= SIZE_MAX ? Mapped(s->r[1], bytes, true) : nullptr;
    if (!target) {
        Return(s);
        return;
    }
    std::size_t done = 0;
    while (done < bytes) {
        const auto count = pread(resource->descriptor, target + done, bytes - done,
                                 resource->offset + resource->position);
        if (count < 0 && errno == EINTR) {
            continue;
        }
        if (count <= 0) {
            break;
        }
        done += count;
        resource->position += count;
    }
    Return(s, done / item_size);
}

void sdl_f_0002d638(rc_state* s) {
    const auto resource = FindResource(s->r[0]);
    Return64(s, resource ? resource->length : -1);
}

void sdl_f_0002d640(rc_state* s) {
    const auto resource = FindResource(s->r[0]);
    const auto shift = std::bit_cast<std::int64_t>(std::uint64_t{s->r[2]} | (std::uint64_t{s->r[3]} << 32));
    const auto whence = Read<std::uint32_t>(s->r[13]);
    if (!resource || whence > SEEK_END) {
        Return64(s, -1);
        return;
    }
    const std::lock_guard lock(resource->mutex);
    const auto base = whence == SEEK_CUR ? resource->position : whence == SEEK_END ? resource->length : 0;
    std::int64_t position;
    if (__builtin_add_overflow(base, shift, &position)) {
        Return64(s, -1);
        return;
    }
    resource->position = std::clamp(position, std::int64_t{0}, resource->length);
    Return64(s, resource->position);
}

void sdl_f_0002d8dc(rc_state* s) {
    {
        const std::lock_guard lock(resources_mutex);
        if (!resources.erase(s->r[0])) {
            Return(s, -1);
            return;
        }
    }
    Invoke(sdl_base + 0x323fd, {s->r[0]}); // SDL_FreeRW
    Return(s);
}

void sdl_f_0002d9f8(rc_state* s) {
    LocalFrame frame;
    if (!frame) {
        Return(s, -1);
        return;
    }
    const auto text = NewGameString(frame.Get(), s->r[0]);
    if (text) {
        frame->CallStaticVoidMethod(platform_class, methods.clipboard_set, text);
    }
    Return(s, text && !frame->ExceptionCheck() ? 0 : -1);
}

void sdl_f_0002dac0(rc_state* s) {
    LocalFrame frame;
    auto text = frame ? static_cast<jstring>(frame->CallStaticObjectMethod(
        platform_class, methods.clipboard_get)) : nullptr;
    Return(s, text && !frame->ExceptionCheck() ? AllocateString(JavaString(frame.Get(), text)) : 0);
}

void sdl_f_0002dc04(rc_state* s) {
    LocalFrame frame;
    const bool has_text = frame && frame->CallStaticBooleanMethod(platform_class, methods.clipboard_has);
    Return(s, has_text && !frame->ExceptionCheck());
}

void sdl_f_0002dca8(rc_state* s) {
    LocalFrame frame;
    const auto status = frame ? static_cast<jintArray>(frame->CallStaticObjectMethod(
        platform_class, methods.power)) : nullptr;
    if (!status || frame->ExceptionCheck() || frame->GetArrayLength(status) != 5) {
        Return(s, -1);
        return;
    }
    std::array<jint, 5> values{};
    frame->GetIntArrayRegion(status, 0, values.size(), values.data());
    for (std::size_t i = 0; i < 4; ++i) {
        Write(s->r[i], values[i]);
    }
    Write(Read<Address>(s->r[13]), values[4]);
    Return(s);
}

void sdl_f_0002dfe4(rc_state* s) {
    LocalFrame frame;
    const auto array = frame ? static_cast<jintArray>(frame->CallStaticObjectMethod(
        activity_class, methods.touch_ids, 0x1002)) : nullptr;
    if (!array || frame->ExceptionCheck()) {
        Write(s->r[0], Address{0});
        Return(s);
        return;
    }
    const auto count = frame->GetArrayLength(array);
    const auto size = sizeof(jint) * count;
    auto& heap = Game()->Heap();
    const auto address = count ? heap.Allocate(size) : 0;
    if (auto* output = Mapped(address, size, true)) {
        frame->GetIntArrayRegion(array, 0, count, reinterpret_cast<jint*>(output));
    }
    if (frame->ExceptionCheck()) {
        heap.Release(address);
        Write(s->r[0], Address{0});
        Return(s);
        return;
    }
    Write(s->r[0], address);
    Return(s, address ? count : 0);
}

void sdl_f_0002e09c(rc_state* s) {
    if (LocalFrame frame; frame) {
        frame->CallStaticVoidMethod(activity_class, methods.poll_devices);
    }
    Return(s);
}

void sdl_f_0002e0b8(rc_state* s) {
    LocalFrame frame;
    const bool sent = frame && frame->CallStaticBooleanMethod(activity_class, methods.send_message,
            static_cast<jint>(s->r[0]), static_cast<jint>(s->r[1]));
    Return(s, sent && !frame->ExceptionCheck() ? 0 : -1);
}

void sdl_f_0002e128(rc_state* s) {
    LocalFrame frame;
    if (frame && Mapped(s->r[0], sizeof(jint) * 4)) {
        const auto rect = Read<std::array<jint, 4>>(s->r[0]);
        frame->CallStaticBooleanMethod(activity_class, methods.show_text, rect[0], rect[1], rect[2], rect[3]);
    }
    Return(s);
}

void sdl_f_0002e188(rc_state* s) { Return(s, ShowMessageBox(s->r[0], s->r[1])); }

void sdl_f_0002e404(rc_state* s) {
    static std::once_flag once;
    static Address internal = 0;
    Return(s, PersistentPath(Path::Internal, once, internal));
}

void sdl_f_0002e538(rc_state* s) {
    LocalFrame frame;
    const auto state = frame ? frame->CallStaticIntMethod(platform_class, methods.external_state) : 0;
    Return(s, frame && !frame->ExceptionCheck() ? state : 0);
}

void sdl_f_0002e624(rc_state* s) {
    static std::once_flag once;
    static Address shared = 0;
    Return(s, PersistentPath(Path::Shared, once, shared));
}
}  // extern "C"
