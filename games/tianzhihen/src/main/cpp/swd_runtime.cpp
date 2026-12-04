#include "swd_runtime.h"

#include <algorithm>
#include <cstdarg>
#include <csignal>
#include <cmath>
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
#include "armbat/guest_container.h"
#include "armbat/guest_heap.h"
#include "rc_runtime.h"
#include "swd_android.h"

extern "C" {
pthread_mutex_t swd_allocator_chunks_mutex = PTHREAD_MUTEX_INITIALIZER;
pthread_mutex_t swd_allocator_pools_mutex = PTHREAD_MUTEX_INITIALIZER;
pthread_mutex_t swd_malloc_handler_mutex = PTHREAD_MUTEX_INITIALIZER;
}

namespace {
using swd::Address;

static_assert(offsetof(SwdThreadPool, bins) == 0);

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

pthread_key_t allocator_key;
pthread_once_t allocator_key_once = PTHREAD_ONCE_INIT;
SwdThreadPool* available_thread_pools;

Address Offset(const void* value) {
    return value ? static_cast<Address>(static_cast<const uint8_t*>(value) - g_mem) : 0;
}

void RecycleThreadPool(void* value) {
    auto* pool = static_cast<SwdThreadPool*>(value);
    pthread_mutex_lock(&swd_allocator_pools_mutex);
    pool->next = available_thread_pools;
    available_thread_pools = pool;
    pthread_mutex_unlock(&swd_allocator_pools_mutex);
}

void CreateAllocatorKey() {
    if (pthread_key_create(&allocator_key, RecycleThreadPool) != 0) {
        std::abort();
    }
}

SwdThreadPool* ThreadPool() {
    pthread_once(&allocator_key_once, CreateAllocatorKey);
    auto* pool = static_cast<SwdThreadPool*>(pthread_getspecific(allocator_key));
    if (pool) {
        return pool;
    }
    pthread_mutex_lock(&swd_allocator_pools_mutex);
    pool = available_thread_pools;
    if (pool) {
        available_thread_pools = pool->next;
        pool->next = nullptr;
    }
    pthread_mutex_unlock(&swd_allocator_pools_mutex);
    if (!pool) {
        const auto offset = swd::Game()->Heap().AllocateAligned(alignof(SwdThreadPool),
                                                                sizeof(SwdThreadPool));
        if (!offset) {
            throw std::bad_alloc{};
        }
        pool = ::new (g_mem + offset) SwdThreadPool{};
        if (pthread_mutex_init(&pool->mutex, nullptr) != 0) {
            swd_heap_release(offset);
            std::abort();
        }
    }
    if (pthread_setspecific(allocator_key, pool) != 0) {
        RecycleThreadPool(pool);
        std::abort();
    }
    return pool;
}

void Return(rc_state* state, Address value) {
    state->r[0] = value;
    rc_set_pc(state, state->r[14]);
}

Address AllocateCpp(std::size_t bytes) {
    bytes = std::max<std::size_t>(bytes, 1);
    for (;;) {
        if (const auto result = swd_heap_allocate(bytes)) {
            return result;
        }
        const auto handler = std::get_new_handler();
        if (!handler) {
            throw std::bad_alloc{};
        }
        handler();
    }
}

// The node allocator still shares these offsets with its translated free path.
// The caller holds the chunk mutex for the entire refill, including recovery.
Address RefillNodePool(Address size, Address count_word) {
    constexpr Address kFreeLists = 0x198624;
    constexpr Address kPoolStart = 0x198620;
    constexpr Address kPoolEnd = 0x19867c;
    constexpr Address kGrowth = 0x198668;
    constexpr Address kAlignment = 8;
    constexpr Address kMaxNodeSize = 128;
    const auto slot = [](Address size) {
        return swd_base + kFreeLists + ((size - 1) / kAlignment) * sizeof(Address);
    };
    const auto start_word = swd_base + kPoolStart;
    const auto end_word = swd_base + kPoolEnd;
    const auto growth_word = swd_base + kGrowth;
    const auto requested = rc_ld32(g_mem, count_word);

    for (;;) {
        const auto start = rc_ld32(g_mem, start_word);
        const auto available = rc_ld32(g_mem, end_word) - start;
        const auto count = std::min(requested, available / size);
        if (count) {
            rc_st32(g_mem, count_word, count);
            rc_st32(g_mem, start_word, start + count * size);
            return start;
        }
        if (available) {
            const auto free_list = slot(available);
            rc_st32(g_mem, start, rc_ld32(g_mem, free_list));
            rc_st32(g_mem, free_list, start);
        }
        rc_st32(g_mem, start_word, 0);
        rc_st32(g_mem, end_word, 0);

        const auto growth = rc_ld32(g_mem, growth_word);
        const auto bytes = 2 * requested * size + ((growth + kAlignment - 1) & ~(kAlignment - 1));
        Address chunk;
        try {
            chunk = AllocateCpp(bytes);
        } catch (const std::bad_alloc&) {
            for (Address candidate = size; candidate <= kMaxNodeSize; candidate += kAlignment) {
                const auto free_list = slot(candidate);
                if (const auto block = rc_ld32(g_mem, free_list)) {
                    rc_st32(g_mem, free_list, rc_ld32(g_mem, block));
                    rc_st32(g_mem, start_word, block);
                    rc_st32(g_mem, end_word, block + candidate);
                    break;
                }
            }
            if (rc_ld32(g_mem, start_word)) {
                continue;
            }
            chunk = AllocateCpp(bytes);
        }
        rc_st32(g_mem, start_word, chunk);
        rc_st32(g_mem, end_word, chunk + bytes);
        rc_st32(g_mem, growth_word, growth + (bytes >> 4));
    }
}

void ReportMemoryFault(const char* operation, Address first, Address second, std::size_t size) {
    __android_log_print(ANDROID_LOG_ERROR, "SwdRuntime", "%s: unmapped memory (%08x, %08x, %zu)",
                        operation, first, second, size);
}

constexpr std::size_t kTextLimit = 1u << 20;

std::optional<std::string_view> Text(Address address, std::size_t limit = kTextLimit,
                                     bool require_terminator = true) {
    if (limit == 0) {
        return std::string_view{};
    }
    if (!address) {
        return std::nullopt;
    }
    const auto& arena = swd::Game()->Arena();
    const auto* start = reinterpret_cast<const char*>(arena.Ptr(address));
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

int CompareText(const char* operation, Address first, Address second, std::size_t count,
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

Address TextOffset(Address address, std::size_t position) {
    return position == std::string_view::npos ? 0 : address + static_cast<Address>(position);
}

void CopyText(Address destination, std::string_view source, std::size_t capacity) {
    if (capacity) {
        auto* output = swd::Mapped(destination, capacity, true);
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

extern "C" Address swd_heap_allocate(std::size_t size) {
    return size <= UINT32_MAX ? swd::Game()->Heap().Allocate(static_cast<Address>(size)) : 0;
}

extern "C" Address swd_heap_zero_allocate(std::size_t count, std::size_t size) {
    std::size_t bytes;
    if (__builtin_mul_overflow(count, size, &bytes)) {
        return 0;
    }
    const auto address = swd_heap_allocate(bytes);
    if (address && bytes != 0) {
        std::memset(g_mem + address, 0, bytes);
    }
    return address;
}

extern "C" Address swd_heap_resize(Address address, std::size_t size) {
    return size <= UINT32_MAX ? swd::Game()->Heap().Reallocate(address, static_cast<Address>(size)) : 0;
}

extern "C" void swd_heap_release(Address address) {
    if (address && !swd::Game()->Heap().Release(address)) {
        __android_log_print(ANDROID_LOG_ERROR, "SwdRuntime", "Invalid game allocation: %08x", address);
    }
}

extern "C" Address swd_memory_move(Address destination, Address source, std::size_t size) {
    if (size) {
        auto* output = swd::Mapped(destination, size, true);
        const auto* input = swd::Mapped(source, size);
        if (output && input) {
            std::memmove(output, input, size);
        } else {
            ReportMemoryFault("memmove", destination, source, size);
        }
    }
    return destination;
}

extern "C" Address swd_memory_fill(Address destination, int value, std::size_t size) {
    if (size) {
        if (auto* output = swd::Mapped(destination, size, true)) {
            std::memset(output, value, size);
        } else {
            ReportMemoryFault("memset", destination, 0, size);
        }
    }
    return destination;
}

extern "C" int swd_memory_compare(Address left, Address right, std::size_t size) {
    if (!size) {
        return 0;
    }
    const auto* first = swd::Mapped(left, size);
    const auto* second = swd::Mapped(right, size);
    if (!first || !second) {
        ReportMemoryFault("memcmp", left, right, size);
        return 0;
    }
    return std::memcmp(first, second, size);
}

extern "C" Address swd_memory_find(Address address, int value, std::size_t size) {
    const auto* input = size ? swd::Mapped(address, size) : nullptr;
    return input ? Offset(std::memchr(input, value, size)) : 0;
}

extern "C" std::size_t swd_text_length(Address address) {
    if (const auto text = Text(address, UINT32_MAX)) {
        return text->size();
    }
    ReportMemoryFault("strlen", address, 0, 0);
    return 0;
}

extern "C" int swd_text_compare(Address left, Address right) {
    return CompareText("strcmp", left, right, kTextLimit, true);
}

extern "C" int swd_text_compare_count(Address left, Address right, std::size_t count) {
    return count ? CompareText("strncmp", left, right, count, false) : 0;
}

extern "C" int swd_text_compare_case(Address left, Address right, std::size_t count) {
    if (!count) {
        return 0;
    }
    const auto first = Text(left, count, false);
    const auto second = Text(right, count, false);
    return first && second ? ::strncasecmp(first->data(), second->data(), count) : 0;
}

extern "C" Address swd_text_find(Address address, int value) {
    const auto text = Text(address);
    return text ? TextOffset(address, text->find(static_cast<char>(value))) : 0;
}

extern "C" Address swd_text_find_last(Address address, int value) {
    const auto text = Text(address);
    return text ? TextOffset(address, text->rfind(static_cast<char>(value))) : 0;
}

extern "C" Address swd_text_find_string(Address address, Address needle) {
    const auto text = Text(address);
    const auto match = Text(needle);
    return text && match ? TextOffset(address, text->find(*match)) : 0;
}

extern "C" Address swd_text_copy(Address destination, Address source) {
    if (const auto text = Text(source)) {
        CopyText(destination, *text, text->size() + 1);
    }
    return destination;
}

extern "C" Address swd_text_copy_count(Address destination, Address source, std::size_t count) {
    if (const auto text = Text(source, count, false)) {
        CopyText(destination, *text, count);
    }
    return destination;
}

extern "C" std::size_t swd_text_copy_bounded(Address destination, Address source, std::size_t capacity) {
    if (const auto text = Text(source)) {
        if (capacity) {
            CopyText(destination, text->substr(0, capacity - 1), capacity);
        }
        return text->size();
    }
    return 0;
}

extern "C" Address swd_text_append(Address destination, Address source) {
    const auto prefix = Text(destination);
    const auto suffix = Text(source);
    if (prefix && suffix && swd::Mapped(destination, prefix->size() + suffix->size() + 1, true)) {
        CopyText(destination + static_cast<Address>(prefix->size()), *suffix, suffix->size() + 1);
    }
    return destination;
}

extern "C" Address swd_text_duplicate(Address address) {
    if (const auto text = Text(address, UINT32_MAX)) {
        const auto size = text->size() + 1;
        const auto copy = swd_heap_allocate(size);
        if (copy) {
            std::memcpy(g_mem + copy, text->data(), size);
        }
        return copy;
    }
    return 0;
}

extern "C" Address swd_text_atoi(Address address) {
    const auto text = Text(address, 64);
    return text ? static_cast<Address>(std::strtol(text->data(), nullptr, 10)) : 0;
}

extern "C" Address swd_text_atol(Address address) {
    const auto text = Text(address, 4096);
    if (!text) {
        return address;
    }
    const long result = std::strtol(text->data(), nullptr, 10);
    return static_cast<Address>(std::clamp(result, long(INT32_MIN), long(INT32_MAX)));
}

extern "C" Address swd_text_strtol(Address address, int base) {
    const auto text = Text(address, 4096);
    return text ? static_cast<Address>(std::strtol(text->data(), nullptr, base)) : 0;
}

extern "C" double swd_text_strtod(Address address) {
    const auto text = Text(address, 4096);
    return text ? std::strtod(text->data(), nullptr) : 0.0;
}

extern "C" double swd_math_frexp(double value, Address exponent_address) {
    int exponent;
    const double result = std::frexp(value, &exponent);
    if (auto* output = swd::Mapped(exponent_address, sizeof(exponent), true)) {
        std::memcpy(output, &exponent, sizeof(exponent));
    }
    return result;
}

extern "C" double swd_math_modf(double value, Address integer_address) {
    double integer;
    const double result = std::modf(value, &integer);
    if (auto* output = swd::Mapped(integer_address, sizeof(integer), true)) {
        std::memcpy(output, &integer, sizeof(integer));
    }
    return result;
}

extern "C" Address swd_time_now(Address address) {
    const auto now = static_cast<std::int32_t>(std::time(nullptr));
    if (auto* output = swd::Mapped(address, sizeof(now), true)) {
        std::memcpy(output, &now, sizeof(now));
    }
    return static_cast<Address>(now);
}

extern "C" const char* swd_format_string(Address address) {
    return Text(address).value_or("(null)").data();
}

extern "C" int swd_format_into(Address address, std::size_t capacity, const char* format, ...) {
    auto* buffer = reinterpret_cast<char*>(swd::Mapped(address, capacity, true));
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

extern "C" int swd_format_output(Address address, const char* format, ...) {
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
    auto* output = swd::Mapped(address, capacity, true);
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
    const auto text = Text(state->r[1]).value_or("");
    const auto title = Text(state->r[2]).value_or("");
    __android_log_print(ANDROID_LOG_DEBUG, "SWD3E MessageBox", "Title:%s - %s\r\n",
                        title.data(), text.data());
    Return(state, 1);
}

extern "C" void swd_f_0002baec(rc_state* state) {
    const auto title = Text(state->r[0]).value_or("");
    const auto text = Text(state->r[1]).value_or("");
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

extern "C" void swd_throw_bad_alloc() {
    throw std::bad_alloc{};
}

extern "C" void swd_f_000d1b18(rc_state* state) {
    Return(state, AllocateCpp(state->r[0]));
}

extern "C" void swd_f_000d1b60(rc_state* state) {
    try {
        Return(state, AllocateCpp(state->r[0]));
    } catch (...) {
        Return(state, 0);
    }
}

extern "C" void swd_f_000d1b84(rc_state* state) {
    Return(state, AllocateCpp(state->r[0]));
}

extern "C" void swd_f_000d1b98(rc_state* state) {
    swd_f_000d1b60(state);
}

extern "C" void swd_f_000d1e54(rc_state* state) {
    Return(state, RefillNodePool(state->r[0], state->r[1]));
}

extern "C" void swd_f_000d20d0(rc_state* state) {
    Return(state, Offset(ThreadPool()));
}

extern "C" void swd_f_000d2ee4(rc_state* state) {
    Return(state, std::uncaught_exceptions() != 0);
}

extern "C" void swd_f_000d2ef4(rc_state* state) {
    __android_log_print(ANDROID_LOG_FATAL, "SwdRuntime", "%s", swd_format_string(state->r[0]));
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
