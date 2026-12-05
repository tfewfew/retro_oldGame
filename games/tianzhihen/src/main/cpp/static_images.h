#pragma once

#include <cstdint>
#include <span>

namespace swd {

struct StaticBytes {
    std::uint32_t offset;
    std::span<const std::uint8_t> data;
};

struct StaticImage {
    const char* soname;
    std::uint32_t base, size, init, init_array, init_array_size;
    std::span<const StaticBytes> contents;
};

std::span<const StaticImage> SwdStaticImages();

}  // namespace swd
