#pragma once

#include <jni.h>

#include <cstddef>
#include <cstdint>
#include <initializer_list>
#include <optional>
#include <string>
#include <string_view>

namespace armbat {
class GuestContainer;
}

extern "C" std::uint32_t sdl_base, swd_base;

namespace swd {

using Address = std::uint32_t;

bool InitializeAndroid(JNIEnv* env, jclass callbacks);
JNIEnv* Environment();

armbat::GuestContainer* Game();
std::uint32_t Invoke(Address entry, std::initializer_list<std::uint32_t> words);
std::byte* Mapped(Address address, std::size_t size, bool writable = false);
std::optional<std::string_view> ReadGameString(Address address);
std::string JavaString(JNIEnv* env, jstring text);

Address NativeWindow();

}  // namespace swd
