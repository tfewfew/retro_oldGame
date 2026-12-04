#pragma once

#include <cstddef>
#include <cstdint>
#include <optional>

namespace swd {

struct WorldPosition {
    std::int32_t x;
    std::int32_t y;
};

// The global Role table used by PlayConsole. C++ ROLE instances have a different layout.
struct RoleRecordLayout {
    std::byte unknown_00[4];
    WorldPosition position;
    std::byte unknown_0c[4];
    std::uint32_t flags;
    std::byte unknown_14[0xc4];
};

// Only the origin prefix of the global gView is recovered here.
struct Viewport {
    WorldPosition origin;
};

static_assert(sizeof(WorldPosition) == 8);
static_assert(offsetof(WorldPosition, y) == 4);
static_assert(offsetof(RoleRecordLayout, position) == 4);
static_assert(offsetof(RoleRecordLayout, flags) == 0x10);
static_assert(sizeof(RoleRecordLayout) == 0xd8);
static_assert(sizeof(Viewport) == 8);

struct ScreenPosition {
    int x;
    int y;
};

constexpr std::optional<ScreenPosition> ProjectToPlayfield(WorldPosition position, Viewport viewport) {
    const auto x = std::int64_t{position.x} - viewport.origin.x;
    const auto y = std::int64_t{position.y} - viewport.origin.y;
    if (x < 0 || x >= 640 || y < 0 || y >= 480) {
        return std::nullopt;
    }
    return ScreenPosition{static_cast<int>(x), static_cast<int>(y)};
}

}  // namespace swd
