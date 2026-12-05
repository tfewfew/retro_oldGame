// Formatting helpers adapted from Armbat.
#include "hle_format.h"

#include <algorithm>
#include <cctype>
#include <cstdio>
#include <cstring>
#include <memory>

#include "armbat/guest_arena.h"

namespace armbat::detail {

// Guest wchar_t is 4 bytes on ARM32. %ls and %lc hand over UTF-32.
void AppendUtf8(std::string& out, std::uint32_t code) {
    if (code < 0x80) {
        out.push_back(static_cast<char>(code));
    } else if (code < 0x800) {
        out.push_back(static_cast<char>(0xC0 | (code >> 6)));
        out.push_back(static_cast<char>(0x80 | (code & 0x3F)));
    } else if (code < 0x10000) {
        out.push_back(static_cast<char>(0xE0 | (code >> 12)));
        out.push_back(static_cast<char>(0x80 | ((code >> 6) & 0x3F)));
        out.push_back(static_cast<char>(0x80 | (code & 0x3F)));
    } else {
        out.push_back(static_cast<char>(0xF0 | (code >> 18)));
        out.push_back(static_cast<char>(0x80 | ((code >> 12) & 0x3F)));
        out.push_back(static_cast<char>(0x80 | ((code >> 6) & 0x3F)));
        out.push_back(static_cast<char>(0x80 | (code & 0x3F)));
    }
}

bool ReadArenaString(const GuestArena& arena, std::uint32_t address, std::size_t max_length,
                             bool require_terminator, std::string& out) {
    out.clear();
    out.reserve(std::min<std::size_t>(max_length, 256));

    // Ask about one contiguous mapping at a time and let memchr scan inside it.
    // Checking every byte separately took a shared lock and a range lookup per
    // character, which made strlen the most expensive import in the runtime.
    std::uint64_t cursor = address;
    std::size_t left = max_length;
    while (left != 0) {
        if (cursor > std::numeric_limits<std::uint32_t>::max()) {
            return false;
        }
        const std::uint64_t run_end = arena.MappedEnd(static_cast<std::uint32_t>(cursor));
        if (run_end == 0 || run_end <= cursor) {
            return false;
        }
        const std::size_t take =
            static_cast<std::size_t>(std::min<std::uint64_t>(run_end - cursor, left));
        const char* chunk = reinterpret_cast<const char*>(arena.Ptr(static_cast<std::uint32_t>(cursor)));
        if (const void* terminator = std::memchr(chunk, '\0', take)) {
            out.append(chunk, static_cast<const char*>(terminator) - chunk);
            return true;
        }
        out.append(chunk, take);
        cursor += take;
        left -= take;
    }
    return !require_terminator;
}

// Renders a guest printf-style format. Arguments arrive in r0-r3 and then on the
// stack, so they are read as words instead of a host va_list. Each conversion is
// handed to the host snprintf with the value already extracted, which keeps
// width, precision and flags correct without reimplementing padding.
std::string RenderFormat(const ArgumentReader& arguments, const std::string& format) {
    std::string out;

    const auto next32 = [&]() { return arguments.next32(); };
    const auto next64 = [&]() -> std::uint64_t { return arguments.next64(); };
    const auto is_digit = [](char value) {
        return std::isdigit(static_cast<unsigned char>(value)) != 0;
    };

    for (std::size_t i = 0; i < format.size(); ++i) {
        if (format[i] != '%') {
            out.push_back(format[i]);
            continue;
        }
        if (i + 1 >= format.size()) {
            out.push_back('%');
            break;
        }
        if (format[i + 1] == '%') {
            out.push_back('%');
            ++i;
            continue;
        }

        const std::size_t start = i;
        ++i;

        std::string spec = "%";
        bool left_aligned = false;
        while (i < format.size() && std::strchr("-+ #0", format[i]) != nullptr) {
            left_aligned = left_aligned || format[i] == '-';
            spec.push_back(format[i]);
            ++i;
        }

        // Width and precision written as '*' are arguments. They have to be
        // folded into the spec text: the host snprintf has no vararg for the star
        // and would take the next conversion's value instead.
        long long width = 0;
        if (i < format.size() && format[i] == '*') {
            width = static_cast<std::int32_t>(next32());
            ++i;
        } else {
            while (i < format.size() && is_digit(format[i])) {
                width = std::min<long long>(width * 10 + (format[i] - '0'), 1 << 20);
                ++i;
            }
        }
        if (width < 0) {
            if (!left_aligned) {
                spec.insert(1, "-");  // a negative width is a '-' flag plus a width
            }
            width = -width;
        }
        if (width != 0) {
            spec += std::to_string(width);
        }

        bool has_precision = false;
        long long precision = 0;
        if (i < format.size() && format[i] == '.') {
            ++i;
            has_precision = true;
            if (i < format.size() && format[i] == '*') {
                precision = static_cast<std::int32_t>(next32());
                if (precision < 0) {
                    has_precision = false;  // a negative precision counts as absent
                }
                ++i;
            } else {
                precision = 0;
                while (i < format.size() && is_digit(format[i])) {
                    precision = std::min<long long>(precision * 10 + (format[i] - '0'), 1 << 20);
                    ++i;
                }
            }
        }
        if (has_precision) {
            spec.push_back('.');
            spec += std::to_string(precision);
        }

        int longs = 0;
        bool intmax = false;
        while (i < format.size()) {
            const char modifier = format[i];
            if (modifier == 'l') {
                ++longs;
                ++i;
                continue;
            }
            if (modifier == 'j' || modifier == 'q') {
                intmax = true;  // ARM32 intmax_t is 64-bit, unlike the host's long
                ++i;
                continue;
            }
            if (modifier == 'z' || modifier == 't') {
                ++i;  // 32-bit in the guest ABI: the host sees a plain int
                continue;
            }
            if (modifier == 'h') {
                ++i;
                continue;
            }
            if (modifier == 'L') {
                ++i;  // guest long double is 8 bytes, so it is rendered as a double
                continue;
            }
            break;
        }
        if (i >= format.size()) {
            out.append(format, start, std::string::npos);
            break;
        }

        const char conversion = format[i];
        const bool wide = longs >= 1;  // %ls and %lc
        const bool sixty_four = intmax || longs >= 2;
        if (sixty_four && conversion != 's' && conversion != 'c') {
            spec += "ll";
        }
        spec += conversion;

        // Render this one conversion into a buffer sized from snprintf's own
        // answer. The fixed 1024-byte buffer used to clip a long %s silently and
        // report the clipped length as the result.
        const auto emit = [&out](const char* spec_text, auto... values) {
            char stack[256];
            const int needed = std::snprintf(stack, sizeof(stack), spec_text, values...);
            if (needed <= 0) {
                return;
            }
            if (static_cast<std::size_t>(needed) < sizeof(stack)) {
                out.append(stack, static_cast<std::size_t>(needed));
                return;
            }
            std::string heap(static_cast<std::size_t>(needed) + 1, '\0');
            std::snprintf(heap.data(), heap.size(), spec_text, values...);
            out.append(heap.data(), static_cast<std::size_t>(needed));
        };

        switch (conversion) {
        case 'd':
        case 'i':
            if (sixty_four) {
                emit(spec.c_str(), static_cast<long long>(static_cast<std::int64_t>(next64())));
            } else {
                emit(spec.c_str(), static_cast<int>(static_cast<std::int32_t>(next32())));
            }
            break;
        case 'u':
        case 'o':
        case 'x':
        case 'X':
            if (sixty_four) {
                emit(spec.c_str(), static_cast<unsigned long long>(next64()));
            } else {
                emit(spec.c_str(), static_cast<unsigned>(next32()));
            }
            break;
        case 'c':
            if (wide) {
                std::string utf8;
                AppendUtf8(utf8, next32());
                spec.back() = 's';
                emit(spec.c_str(), utf8.c_str());
            } else {
                emit(spec.c_str(), static_cast<int>(static_cast<std::int32_t>(next32())));
            }
            break;
        case 's': {
            std::string text;
            const std::uint32_t address = next32();
            const bool ok = wide ? arguments.read_wide(address, text)
                                 : arguments.read_string(address, text);
            if (!ok) {
                text = "<fault>";
            }
            emit(spec.c_str(), text.c_str());
            break;
        }
        case 'p':
            emit(spec.c_str(),
                 reinterpret_cast<void*>(static_cast<std::uintptr_t>(next32())));
            break;
        case 'f':
        case 'F':
        case 'e':
        case 'E':
        case 'g':
        case 'G': {
            const std::uint64_t bits = next64();
            double value = 0.0;
            std::memcpy(&value, &bits, sizeof(value));
            emit(spec.c_str(), value);
            break;
        }
        case 'n':
            next32();  // %n is not implemented; still consume its pointer
            break;
        default:
            out.append(format, start, i - start + 1);
            continue;
        }
    }

    return out;
}

// Arguments of a guest va_list. In the ARM AAPCS a va_list is passed by value as
// the address of the argument block: the prologue spilled r0-r3 there and the
// caller's stack arguments follow, so reading words in order and aligning 64-bit
// values is the whole algorithm.
ArgumentReader MakeVaListReader(const GuestArena& arena, std::uint32_t va_list) {
    return MakeVaListReader(arena, arena.Ptr(va_list));
}

ArgumentReader MakeVaListReader(const GuestArena& arena, const std::byte* va_list) {
    auto cursor = std::make_shared<std::uintptr_t>(reinterpret_cast<std::uintptr_t>(va_list));
    const auto read_word = [&arena, cursor](auto initial) {
        auto value = initial;
        const auto offset = *cursor - reinterpret_cast<std::uintptr_t>(arena.Base());
        if (offset <= UINT32_MAX && arena.IsMapped(static_cast<std::uint32_t>(offset), sizeof(value))) {
            std::memcpy(&value, reinterpret_cast<const void*>(*cursor), sizeof(value));
        }
        *cursor += sizeof(value);
        return value;
    };

    ArgumentReader reader;
    reader.next32 = [read_word]() {
        return read_word(std::uint32_t{0});
    };
    reader.next64 = [read_word, cursor]() {
        *cursor = (*cursor + 7u) & ~std::uintptr_t{7};  // AAPCS aligns doubles to 8 bytes
        return read_word(std::uint64_t{0});
    };
    reader.read_string = [&arena](std::uint32_t address, std::string& out) {
        return ReadArenaString(arena, address, 1u << 20, true, out);
    };
    reader.read_wide = [&arena](std::uint32_t address, std::string& out) {
        out.clear();
        for (std::size_t i = 0; i < (1u << 18); ++i) {
            const std::uint64_t at = static_cast<std::uint64_t>(address) + i * 4;
            if (at + sizeof(std::uint32_t) > (1ull << 32)) {
                return false;
            }
            std::uint32_t code = 0;
            const auto word = static_cast<std::uint32_t>(at);
            if (!arena.IsMapped(word, sizeof(code))) {
                return false;
            }
            std::memcpy(&code, arena.Ptr(word), sizeof(code));
            if (code == 0) {
                return true;
            }
            AppendUtf8(out, code);
        }
        return false;
    };
    return reader;
}

}  // namespace armbat::detail
