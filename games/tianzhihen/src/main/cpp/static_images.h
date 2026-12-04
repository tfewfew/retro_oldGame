#pragma once

#include <cstdint>
#include <span>
#include <string_view>

namespace armbat {

struct StaticBytes {
    std::uint32_t offset;
    std::span<const std::uint8_t> data;
};

struct StaticImport {
    std::uint32_t offset, addend;
    const char* name;
    bool weak;
};

struct StaticExport {
    const char* name;
    std::uint32_t address;
    bool function;
};

struct StaticImage {
    const char* soname;
    std::uint32_t base, size, init, init_array, init_array_size, exidx, exidx_count;
    std::span<const StaticBytes> contents;
    std::span<const StaticImport> imports;
    std::span<const StaticExport> exports;
    std::span<const char* const> dependencies;

    std::uint32_t Symbol(std::string_view name) const;
};

std::span<const StaticImage> SwdStaticImages();

}  // namespace armbat
