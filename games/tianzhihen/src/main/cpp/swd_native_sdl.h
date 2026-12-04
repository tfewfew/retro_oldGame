#pragma once

#include <cstdint>
#include <jni.h>
#include <string>

namespace armbat {
class HleRegistry;
class GuestStdio;
}

namespace swd {
bool InitializeNativeSdl(JNIEnv* env);
void RegisterNativeSdl(armbat::HleRegistry& registry, armbat::GuestStdio& stdio);
bool BindNativeSdl(const armbat::HleRegistry& registry, std::string* error);
bool IsNativeSdlAddress(std::uint32_t address);
int OpenAndroidResource(const char* name, std::int64_t* offset, std::int64_t* length);
}  // namespace swd
