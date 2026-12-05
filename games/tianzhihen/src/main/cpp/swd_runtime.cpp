#include "swd_runtime.h"

#include <algorithm>
#include <cstdarg>
#include <csignal>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <exception>
#include <new>
#include <optional>
#include <string_view>
#include <typeinfo>
#include <vector>

#include <android/log.h>
#include <strings.h>
#include <unistd.h>

#include "armbat/guest_arena.h"
#include "swd_allocator.h"
#include "swd_aot.h"

namespace {
using swd::Address;

struct SystemTime {
    std::uint16_t year;
    std::uint16_t month;
    std::uint16_t weekday;
    std::uint16_t day;
    std::uint16_t hour;
    std::uint16_t minute;
    std::uint16_t second;
    std::uint16_t milliseconds;
};
static_assert(sizeof(SystemTime) == 16);

void Return(rc_state* state, Address value) {
    state->r[0] = value;
    rc_set_pc(state, state->r[14]);
}

void ReportMemoryFault(const char* operation, const void* first, const void* second, std::size_t size) {
    __android_log_print(ANDROID_LOG_ERROR, "SwdRuntime", "%s: unmapped memory (%p, %p, %zu)",
                        operation, first, second, size);
}

constexpr std::size_t kTextLimit = 1u << 20;

std::optional<std::string_view> Text(const char* text, std::size_t limit = kTextLimit,
                                     bool require_terminator = true) {
    if (limit == 0) {
        return std::string_view{};
    }
    if (!text) {
        return std::nullopt;
    }
    const auto address = swd::ToGameOffset(text);
    if (!address && text != reinterpret_cast<const char*>(g_mem)) {
        const auto size = strnlen(text, limit);
        if (!require_terminator || size < limit) {
            return std::string_view(text, size);
        }
        return std::nullopt;
    }
    const auto& arena = swd::GameArena();
    const auto* start = text;
    static const auto page_size = static_cast<std::size_t>(getpagesize());
    std::size_t size = 0;
    for (std::uint64_t cursor = address; size < limit && cursor < arena.Size();) {
        if (!arena.IsMapped(static_cast<Address>(cursor))) {
            break;
        }
        const auto page_offset = static_cast<std::size_t>(cursor % page_size);
        const auto count = std::min(limit - size, page_size - page_offset);
        const auto* terminator = static_cast<const char*>(std::memchr(start + size, 0, count));
        if (terminator) {
            return std::string_view(start, terminator - start);
        }
        size += count;
        cursor += count;
    }
    if (!require_terminator && size == limit) {
        return std::string_view(start, size);
    }
    return std::nullopt;
}

int CompareText(const char* operation, const char* first, const char* second, std::size_t count,
                bool require_terminator) {
    const auto left = Text(first, count, require_terminator);
    const auto right = Text(second, count, require_terminator);
    if (!left || !right) {
        ReportMemoryFault(operation, first, second, require_terminator ? 0 : count);
        return 0;
    }
    const int result = left->compare(*right);
    return (result > 0) - (result < 0);
}

const char* TextPosition(const char* text, std::size_t position) {
    return position == std::string_view::npos ? nullptr : text + position;
}

void CopyText(char* destination, std::string_view source, std::size_t capacity) {
    if (capacity) {
        auto* output = swd::MappedBuffer(destination, capacity, true);
        if (!output) {
            return;
        }
        if (!source.empty()) {
            std::memmove(output, source.data(), source.size());
        }
        if (source.size() < capacity) {
            std::memset(output + source.size(), 0, capacity - source.size());
        }
    }
}

}  // namespace

extern "C" void* swd_heap_allocate(std::size_t size) {
    return swd::GameHeap().Allocate(size);
}

extern "C" void* swd_heap_zero_allocate(std::size_t count, std::size_t size) {
    std::size_t bytes;
    if (__builtin_mul_overflow(count, size, &bytes)) {
        return 0;
    }
    const auto address = swd_heap_allocate(bytes);
    if (address && bytes != 0) {
        std::memset(address, 0, bytes);
    }
    return address;
}

extern "C" void* swd_heap_resize(void* address, std::size_t size) {
    return swd::GameHeap().Reallocate(static_cast<std::byte*>(address), size);
}

extern "C" void swd_heap_release(void* address) {
    if (address && !swd::GameHeap().Release(static_cast<std::byte*>(address))) {
        __android_log_print(ANDROID_LOG_ERROR, "SwdRuntime", "Invalid game allocation: %p", address);
    }
}

extern "C" void* swd_allocate_or_throw(std::size_t size) {
    size = std::max<std::size_t>(size, 1);
    for (;;) {
        if (const auto address = swd_heap_allocate(size)) {
            return address;
        }
        const auto handler = std::get_new_handler();
        if (!handler) {
            throw std::bad_alloc{};
        }
        handler();
    }
}

extern "C" void* swd_try_allocate(std::size_t size) {
    try {
        return swd_allocate_or_throw(size);
    } catch (...) {
        return 0;
    }
}

namespace {

void* AllocateZeroedBuffer(std::int32_t size, bool retry) {
    if (size <= 0) {
        return 0;
    }
    // The game's byte buffers have room for the trailing word accesses.
    const auto padded = (static_cast<std::size_t>(size) + 15) & ~std::size_t{3};
    const auto address = retry ? swd_allocate_or_throw(padded) : swd_heap_allocate(padded);
    if (address) {
        std::memset(address, 0, padded);
    }
    return address;
}

}  // namespace

extern "C" void* swd_allocate_zeroed_buffer(std::int32_t size) {
    return AllocateZeroedBuffer(size, true);
}

extern "C" void* swd_try_zeroed_buffer(std::int32_t size) {
    return AllocateZeroedBuffer(size, false);
}

namespace {

struct GameChecksum {
    std::uint16_t rolling, multiplier, increment, reserved;
    std::uint32_t sum;
};
static_assert(sizeof(GameChecksum) == 12 && offsetof(GameChecksum, sum) == 8);

template<class T>
void AddChecksumInteger(std::uint8_t* state, T value) {
    for (unsigned shift = 0; shift < sizeof(T) * 8; shift += 8) {
        swd_checksum_add_byte(state, static_cast<std::uint8_t>(value >> shift));
    }
}

}  // namespace

extern "C" void swd_checksum_add_byte(std::uint8_t* state, std::uint8_t byte) {
    GameChecksum checksum;
    std::memcpy(&checksum, state, sizeof(checksum));
    const auto value = byte ^ (checksum.rolling >> 8);
    const auto next = static_cast<std::uint16_t>(
        (static_cast<std::uint32_t>(checksum.rolling) + value) * checksum.multiplier + checksum.increment);
    const auto sum = checksum.sum + static_cast<std::uint32_t>(value);
    std::memcpy(state + offsetof(GameChecksum, sum), &sum, sizeof(sum));
    std::memcpy(state + offsetof(GameChecksum, rolling), &next, sizeof(next));
}

extern "C" void swd_checksum_add_halfword(std::uint8_t* state, std::uint16_t value) {
    AddChecksumInteger(state, value);
}

extern "C" void swd_checksum_add_word(std::uint8_t* state, std::uint32_t value) {
    AddChecksumInteger(state, value);
}

extern "C" void swd_checksum_add_buffer(std::uint8_t* state, const void* buffer, std::size_t size) {
    if (const auto* bytes = swd::MappedBuffer(buffer, size)) {
        for (std::size_t index = 0; index < size; ++index) {
            swd_checksum_add_byte(state, std::to_integer<std::uint8_t>(bytes[index]));
        }
    }
}

extern "C" void* swd_memory_move(void* destination, const void* source, std::size_t size) {
    if (size) {
        auto* output = swd::MappedBuffer(destination, size, true);
        const auto* input = swd::MappedBuffer(source, size);
        if (output && input) {
            std::memmove(output, input, size);
        } else {
            ReportMemoryFault("memmove", destination, source, size);
        }
    }
    return destination;
}

extern "C" void* swd_memory_fill(void* destination, int value, std::size_t size) {
    if (size) {
        if (auto* output = swd::MappedBuffer(destination, size, true)) {
            std::memset(output, value, size);
        } else {
            ReportMemoryFault("memset", destination, 0, size);
        }
    }
    return destination;
}

extern "C" int swd_memory_compare(const void* left, const void* right, std::size_t size) {
    if (!size) {
        return 0;
    }
    const auto* first = swd::MappedBuffer(left, size);
    const auto* second = swd::MappedBuffer(right, size);
    if (!first || !second) {
        ReportMemoryFault("memcmp", left, right, size);
        return 0;
    }
    return std::memcmp(first, second, size);
}

extern "C" const void* swd_memory_find(const void* address, int value, std::size_t size) {
    const auto* input = size ? swd::MappedBuffer(address, size) : nullptr;
    return input ? std::memchr(input, value, size) : nullptr;
}

extern "C" std::size_t swd_text_length(const char* address) {
    if (const auto text = Text(address, UINT32_MAX)) {
        return text->size();
    }
    ReportMemoryFault("strlen", address, 0, 0);
    return 0;
}

extern "C" int swd_text_compare(const char* left, const char* right) {
    return CompareText("strcmp", left, right, kTextLimit, true);
}

extern "C" int swd_text_compare_count(const char* left, const char* right, std::size_t count) {
    return count ? CompareText("strncmp", left, right, count, false) : 0;
}

extern "C" int swd_text_compare_case(const char* left, const char* right, std::size_t count) {
    if (!count) {
        return 0;
    }
    const auto first = Text(left, count, false);
    const auto second = Text(right, count, false);
    return first && second ? ::strncasecmp(first->data(), second->data(), count) : 0;
}

extern "C" const char* swd_text_find(const char* address, int value) {
    const auto text = Text(address);
    return text ? TextPosition(address, text->find(static_cast<char>(value))) : nullptr;
}

extern "C" const char* swd_text_find_last(const char* address, int value) {
    const auto text = Text(address);
    return text ? TextPosition(address, text->rfind(static_cast<char>(value))) : nullptr;
}

extern "C" const char* swd_text_find_string(const char* address, const char* needle) {
    const auto text = Text(address);
    const auto match = Text(needle);
    return text && match ? TextPosition(address, text->find(*match)) : nullptr;
}

extern "C" char* swd_text_copy(char* destination, const char* source) {
    if (const auto text = Text(source)) {
        CopyText(destination, *text, text->size() + 1);
    }
    return destination;
}

extern "C" char* swd_text_copy_count(char* destination, const char* source, std::size_t count) {
    if (const auto text = Text(source, count, false)) {
        CopyText(destination, *text, count);
    }
    return destination;
}

extern "C" std::size_t swd_text_copy_bounded(char* destination, const char* source, std::size_t capacity) {
    if (const auto text = Text(source)) {
        if (capacity) {
            CopyText(destination, text->substr(0, capacity - 1), capacity);
        }
        return text->size();
    }
    return 0;
}

extern "C" char* swd_text_append(char* destination, const char* source) {
    const auto prefix = Text(destination);
    const auto suffix = Text(source);
    if (prefix && suffix && swd::MappedBuffer(destination, prefix->size() + suffix->size() + 1, true)) {
        CopyText(destination + prefix->size(), *suffix, suffix->size() + 1);
    }
    return destination;
}

extern "C" char* swd_text_duplicate(const char* address) {
    if (const auto text = Text(address, UINT32_MAX)) {
        const auto size = text->size() + 1;
        auto* copy = static_cast<char*>(swd_heap_allocate(size));
        if (copy) {
            std::memcpy(copy, text->data(), size);
        }
        return copy;
    }
    return 0;
}

extern "C" Address swd_text_atoi(const char* address) {
    const auto text = Text(address, 64);
    return text ? static_cast<Address>(std::strtol(text->data(), nullptr, 10)) : 0;
}

extern "C" Address swd_text_atol(const char* address) {
    const auto text = Text(address, 4096);
    if (!text) {
        return swd::ToGameOffset(address);
    }
    const long result = std::strtol(text->data(), nullptr, 10);
    return static_cast<Address>(std::clamp(result, long(INT32_MIN), long(INT32_MAX)));
}

extern "C" Address swd_text_strtol(const char* address, int base) {
    const auto text = Text(address, 4096);
    return text ? static_cast<Address>(std::strtol(text->data(), nullptr, base)) : 0;
}

extern "C" double swd_text_strtod(const char* address) {
    const auto text = Text(address, 4096);
    return text ? std::strtod(text->data(), nullptr) : 0.0;
}

extern "C" double swd_math_frexp(double value, void* exponent_address) {
    int exponent;
    const double result = std::frexp(value, &exponent);
    if (auto* output = swd::MappedBuffer(exponent_address, sizeof(exponent), true)) {
        std::memcpy(output, &exponent, sizeof(exponent));
    }
    return result;
}

extern "C" double swd_math_modf(double value, void* integer_address) {
    double integer;
    const double result = std::modf(value, &integer);
    if (auto* output = swd::MappedBuffer(integer_address, sizeof(integer), true)) {
        std::memcpy(output, &integer, sizeof(integer));
    }
    return result;
}

extern "C" Address swd_time_now(void* address) {
    const auto now = static_cast<std::int32_t>(std::time(nullptr));
    if (auto* output = swd::MappedBuffer(address, sizeof(now), true)) {
        std::memcpy(output, &now, sizeof(now));
    }
    return static_cast<Address>(now);
}

extern "C" const char* swd_format_string(const char* address) {
    return Text(address).value_or("(null)").data();
}

extern "C" int swd_format_into(char* address, std::size_t capacity, const char* format, ...) {
    auto* buffer = reinterpret_cast<char*>(swd::MappedBuffer(address, capacity, true));
    if (!buffer || capacity == 0) {
        return -1;
    }
    va_list arguments;
    va_start(arguments, format);
    const int written = std::vsnprintf(buffer, capacity, format, arguments);
    va_end(arguments);
    if (written < 0) {
        buffer[0] = '\0';
    }
    return written;
}

extern "C" void swd_unsigned_divmod(uint32_t* dividend, uint32_t* divisor) {
    const auto numerator = *dividend;
    const auto denominator = *divisor;
    *dividend = denominator ? numerator / denominator : static_cast<uint32_t>(std::raise(SIGFPE));
    *divisor = denominator ? numerator % denominator : 0;
}

extern "C" void swd_signed_divmod(uint32_t* dividend, uint32_t* divisor) {
    const auto numerator = static_cast<int64_t>(static_cast<int32_t>(*dividend));
    const auto denominator = static_cast<int32_t>(*divisor);
    *dividend = static_cast<uint32_t>(denominator ? numerator / denominator : std::raise(SIGFPE));
    *divisor = static_cast<uint32_t>(denominator ? numerator % denominator : 0);
}

extern "C" int swd_format_output(char* address, const char* format, ...) {
    va_list arguments;
    va_start(arguments, format);
    va_list measure;
    va_copy(measure, arguments);
    const int length = std::vsnprintf(nullptr, 0, format, measure);
    va_end(measure);
    if (length < 0) {
        va_end(arguments);
        return -1;
    }
    const auto capacity = static_cast<std::size_t>(length) + 1;
    auto* output = swd::MappedBuffer(address, capacity, true);
    if (!output) {
        va_end(arguments);
        return -1;
    }
    // Some calls format a string into a buffer that aliases their input.
    std::vector<char> content(capacity);
    const int written = std::vsnprintf(content.data(), content.size(), format, arguments);
    va_end(arguments);
    if (written != length) {
        return -1;
    }
    std::memcpy(output, content.data(), content.size());
    return written;
}

extern "C" void swd_f_0002bac4(rc_state* state) {
    const auto text = Text(reinterpret_cast<const char*>(swd::ToNativePointer(state->r[1]))).value_or("");
    const auto title = Text(reinterpret_cast<const char*>(swd::ToNativePointer(state->r[2]))).value_or("");
    __android_log_print(ANDROID_LOG_DEBUG, "SWD3E MessageBox", "Title:%s - %s\r\n",
                        title.data(), text.data());
    Return(state, 1);
}

extern "C" void swd_f_0002baec(rc_state* state) {
    const auto title = Text(reinterpret_cast<const char*>(swd::ToNativePointer(state->r[0]))).value_or("");
    const auto text = Text(reinterpret_cast<const char*>(swd::ToNativePointer(state->r[1]))).value_or("");
    __android_log_print(ANDROID_LOG_DEBUG, "SWD3E DebugLog", "%s - %s\r\n",
                        title.data(), text.data());
    Return(state, static_cast<Address>(title.size() + text.size() + 5));
}

extern "C" void swd_f_0002bb4c(rc_state* state) {
    const auto now = std::time(nullptr);
    std::tm local;
    if (!localtime_r(&now, &local)) {
        Return(state, 0);
        return;
    }
    char value[64];
    const auto length = std::snprintf(value, sizeof(value), "%.4d%.2d%2d%.2d%.2d%.2d",
                                      local.tm_year + 1900, local.tm_mon + 1, local.tm_mday,
                                      local.tm_hour, local.tm_min, local.tm_sec);
    if (length >= 0 && static_cast<std::size_t>(length) < sizeof(value)) {
        const auto size = static_cast<std::size_t>(length) + 1;
        if (auto* output = swd::Mapped(state->r[0], size, true)) {
            std::memcpy(output, value, size);
        }
    }
    Return(state, static_cast<Address>(length));
}

extern "C" void swd_f_0002bb90(rc_state* state) {
    const auto now = std::time(nullptr);
    std::tm local;
    if (localtime_r(&now, &local)) {
        const SystemTime result{
            static_cast<std::uint16_t>(local.tm_year + 1900),
            static_cast<std::uint16_t>(local.tm_mon + 1),
            static_cast<std::uint16_t>(local.tm_wday),
            static_cast<std::uint16_t>(local.tm_mday),
            static_cast<std::uint16_t>(local.tm_hour),
            static_cast<std::uint16_t>(local.tm_min),
            static_cast<std::uint16_t>(local.tm_sec),
            0,
        };
        if (auto* output = swd::Mapped(state->r[0], sizeof(result), true)) {
            std::memcpy(output, &result, sizeof(result));
        }
    }
    Return(state, state->r[0]);
}

extern "C" void swd_f_000d2ee4(rc_state* state) {
    Return(state, std::uncaught_exceptions() != 0);
}

extern "C" void swd_f_000d2ef4(rc_state* state) {
    __android_log_print(ANDROID_LOG_FATAL, "SwdRuntime", "%s", swd_format_string(reinterpret_cast<const char*>(swd::ToNativePointer(state->r[0]))));
    std::terminate();
}

extern "C" void swd_f_000d34ac(rc_state*) {
    std::terminate();
}

extern "C" void swd_f_000d3b90(rc_state*) {
    throw std::bad_cast{};
}

extern "C" void swd_f_000d3bb8(rc_state*) {
    throw std::bad_typeid{};
}
