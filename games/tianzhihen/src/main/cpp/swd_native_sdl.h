#pragma once

#include <cstdint>
#include <jni.h>

namespace swd {
bool InitializeNativeSdl(JNIEnv* env);
int OpenAndroidResource(const char* name, std::int64_t* offset, std::int64_t* length);
}  // namespace swd
