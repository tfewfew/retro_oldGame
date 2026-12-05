#pragma once

#include <jni.h>

#include <cstddef>
#include <cstdint>
#include <optional>
#include <string>
#include <string_view>

extern "C" std::uint32_t swd_base;

namespace swd {

using Address = std::uint32_t;

bool InitializeAndroid(JNIEnv* env, jclass callbacks);
JNIEnv* Environment();

std::byte* Mapped(Address address, std::size_t size, bool writable = false);
std::optional<std::string_view> ReadGameString(Address address);
std::optional<std::string_view> ReadGameString(const char* pointer);
std::string JavaString(JNIEnv* env, jstring text);

}  // namespace swd
