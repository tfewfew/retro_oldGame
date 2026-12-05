#include "swd_android.h"
#include "swd_native_sdl.h"

#include <array>
#include <climits>
#include <cstring>
#include <unistd.h>

#include <android/log.h>
#include "rc_runtime.h"

extern "C" void swd_enable_game_state();

namespace swd {
namespace {
JavaVM* vm = nullptr;
jclass platform_class = nullptr;

struct Methods {
    jmethodID game_path, install, language, resource;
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
                __android_log_print(ANDROID_LOG_ERROR, "SwdAndroid", "Android platform callback failed");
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

enum class Path : jint { Internal, External, Saves, Target, Obb };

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
    if (auto* buffer = Mapped(output, text.size() + 1)) {
        std::memcpy(buffer, text.c_str(), text.size() + 1);
    }
}

void Return(rc_state* state, std::uint32_t value = 0) {
    state->r[0] = value;
    rc_return(state);
}

}  // namespace

int OpenAndroidResource(const char* name, std::int64_t* offset, std::int64_t* length) {
    LocalFrame frame;
    if (!frame) {
        return -1;
    }
    const auto path = frame->NewStringUTF(name);
    if (!path) {
        return -1;
    }
    auto region = static_cast<jlongArray>(
        frame->CallStaticObjectMethod(platform_class, methods.resource, path));
    if (frame->ExceptionCheck()) {
        // SDL uses a failed resource lookup to select the next path.
        frame->ExceptionClear();
        return -1;
    }
    std::array<jlong, 3> values{};
    if (!region || frame->GetArrayLength(region) != values.size()) {
        return -1;
    }
    frame->GetLongArrayRegion(region, 0, values.size(), values.data());
    if (frame->ExceptionCheck() || values[0] < 0 || values[0] > INT_MAX) {
        return -1;
    }
    int fd = values[0];
    if (values[1] < 0 || values[2] < 0 || values[1] > INT64_MAX - values[2]) {
        close(fd);
        return -1;
    }
    *offset = values[1];
    *length = values[2];
    return fd;
}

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
    if (!platform_class || env->ExceptionCheck()) {
        return false;
    }
    const auto bind = [&](jmethodID& field, const char* name, const char* signature) {
        if (!env->ExceptionCheck()) {
            field = env->GetStaticMethodID(platform_class, name, signature);
        }
    };
    bind(methods.game_path, "gamePath", "(I)Ljava/lang/String;");
    bind(methods.install, "installGame", "()V");
    bind(methods.language, "gameLanguage", "()I");
    bind(methods.resource, "openResource", "(Ljava/lang/String;)[J");
    return !env->ExceptionCheck();
}

}  // namespace swd

using namespace swd;

// These entry points are called by the lifted game code.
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

}  // extern "C"
