#include "swd_map_scale.h"

#include <array>
#include <bit>
#include <cstring>
#include <optional>
#include <span>
#include <vector>

namespace {

constexpr std::int32_t kDefaultScale = 1024;
constexpr std::size_t kDepthLevels = 256;

struct MapScale {
    std::uint32_t mode = 0;
    std::array<std::int16_t, kDepthLevels> depth_scales;
    std::vector<std::int32_t> level_scales;
    std::vector<std::byte> depth_image;
};

MapScale map_scale;

template<class T>
T Read(std::span<const std::byte> bytes, std::size_t offset) {
    static_assert(std::endian::native == std::endian::little);
    T value;
    std::memcpy(&value, bytes.data() + offset, sizeof(value));
    return value;
}

// The depth image starts with an ARLE header. Each row starts with its
// encoded byte size, followed by literal runs, skips, or run markers.
std::optional<std::uint32_t> DepthAt(std::span<const std::byte> image, int x, int y) {
    if (image.size() < 8 || x < 0 || y < 0 || Read<std::uint16_t>(image, 0) != 0xffff ||
        y >= Read<std::uint16_t>(image, 4)) {
        return std::nullopt;
    }
    const std::size_t pixel_size = Read<std::uint16_t>(image, 6) == 16 ? 2 : 1;
    image = image.subspan(8);
    for (int i = 0; i <= y; ++i) {
        if (image.size() < 2) {
            return std::nullopt;
        }
        const auto length = Read<std::uint16_t>(image, 0) & 0x3fffu;
        if (length < 2 || length > image.size()) {
            return std::nullopt;
        }
        image = i == y ? image.subspan(2, length - 2) : image.subspan(length);
    }
    for (std::size_t run = 0; run + 2 <= image.size();) {
        const auto encoded = Read<std::uint16_t>(image, run);
        run += 2;
        if (!encoded) {
            break;
        }
        const auto kind = encoded & 0xc000u;
        const auto length = static_cast<int>(encoded & 0x3fffu);
        if (kind == 0x4000u) {
            continue;
        }
        if (!kind) {
            const auto bytes = static_cast<std::size_t>(length) * pixel_size;
            if (bytes > image.size() - run) {
                break;
            }
            if (x < length) {
                const auto offset = run + static_cast<std::size_t>(x) * pixel_size;
                return pixel_size == 2 ? Read<std::uint16_t>(image, offset)
                                       : Read<std::uint8_t>(image, offset);
            }
            run += bytes;
        } else if (x < length) {
            break;
        }
        x -= length;
    }
    return std::nullopt;
}

}  // namespace

extern "C" void swd_reset_map_scale() {
    map_scale = {};
    map_scale.depth_scales.fill(kDefaultScale);
}

extern "C" void swd_import_map_scale(const void* data, std::size_t size) {
    constexpr std::size_t header_size = 16;
    map_scale.mode = 0;
    if (!data || size < header_size) {
        return;
    }
    const auto bytes = std::span(static_cast<const std::byte*>(data), size);
    const auto payload = bytes.subspan(header_size);
    const auto mode = Read<std::uint32_t>(bytes, 0);
    if (mode == 1 && payload.size() >= kDepthLevels * sizeof(std::uint32_t)) {
        // Mode 1 gets its active scale table from the depth image resource.
        map_scale.mode = mode;
    } else if (mode == 2) {
        const auto count = Read<std::uint32_t>(bytes, 4);
        if (count > payload.size() / sizeof(std::int32_t)) {
            return;
        }
        map_scale.level_scales.resize(count);
        if (count) {
            std::memcpy(map_scale.level_scales.data(), payload.data(), count * sizeof(std::int32_t));
        }
        map_scale.mode = mode;
    }
}

extern "C" int swd_import_map_depth(const void* data, std::size_t size) {
    constexpr auto table_size = sizeof(map_scale.depth_scales);
    if (!data || size < table_size) {
        return 0;
    }
    const auto* bytes = static_cast<const std::byte*>(data);
    map_scale.depth_image.assign(bytes + table_size, bytes + size);
    std::memcpy(map_scale.depth_scales.data(), bytes, table_size);
    return 1;
}

extern "C" std::uint32_t swd_map_scale_mode() {
    return map_scale.mode;
}

extern "C" std::int32_t swd_map_scale_level(std::int32_t x, std::int32_t y) {
    if (map_scale.mode == 1) {
        const auto depth = DepthAt(map_scale.depth_image, x, y);
        if (depth && *depth < map_scale.depth_scales.size()) {
            return map_scale.depth_scales[*depth];
        }
    } else if (map_scale.mode == 2) {
        return y / 16;
    }
    return kDefaultScale;
}

extern "C" std::int32_t swd_map_scale_value(std::uint32_t level) {
    if (map_scale.mode == 1 && level < map_scale.depth_scales.size()) {
        return map_scale.depth_scales[level];
    }
    if (map_scale.mode == 2 && level < map_scale.level_scales.size()) {
        return map_scale.level_scales[level];
    }
    return kDefaultScale;
}
