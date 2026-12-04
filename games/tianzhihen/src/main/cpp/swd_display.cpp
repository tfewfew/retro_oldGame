#include "swd_display.h"

#include "swd_runtime.h"
#include "swd_sdl_abi.h"

#include <memory>

namespace {
using swd::Address;
using swd::sdl::Memory;
using swd::sdl::Read;

// The rest of SDLTest_CommonState still lives in the game's address space.
// Its window-array slot now points to an array of complete native targets.
constexpr Address kWindowCount = 0x58;
constexpr Address kTargets = 0x5c;

}  // namespace

extern "C" int swd_create_display_targets(Uint32 configuration) {
    auto* slot = configuration ? Memory<Address>(configuration + kTargets) : nullptr;
    std::int32_t count;
    if (!slot || !Read(configuration + kWindowCount, count) || count <= 0) {
        return 0;
    }
    if (*slot) {
        return swd_display_targets(configuration) != nullptr;
    }
    const auto size = static_cast<std::size_t>(count);
    if (size > UINT32_MAX / sizeof(SwdDisplayTarget)) {
        return 0;
    }
    const auto address = swd_heap_allocate(size * sizeof(SwdDisplayTarget));
    auto* targets = Memory<SwdDisplayTarget>(address, size);
    if (!targets) {
        swd_heap_release(address);
        return 0;
    }
    std::uninitialized_value_construct_n(targets, size);
    *slot = address;
    return 1;
}

extern "C" void swd_destroy_display_targets(Uint32 configuration) {
    auto* slot = configuration ? Memory<Address>(configuration + kTargets) : nullptr;
    if (!slot || !*slot) {
        return;
    }
    auto* targets = swd_display_targets(configuration);
    const auto address = *slot;
    *slot = 0;
    if (targets) {
        std::int32_t count;
        if (Read(configuration + kWindowCount, count)) {
            for (std::int32_t index = count; index > 0;) {
                auto& target = targets[--index];
                SDL_FreeSurface(target.upload_surface);
                if (target.frame_texture) {
                    SDL_DestroyTexture(target.frame_texture);
                }
                if (target.renderer) {
                    SDL_DestroyRenderer(target.renderer);
                }
                if (target.window) {
                    SDL_DestroyWindow(target.window);
                }
            }
        }
    }
    swd_heap_release(address);
}

extern "C" SwdDisplayTarget* swd_display_targets(Uint32 configuration) {
    Address targets;
    std::int32_t count;
    if (!configuration || !Read(configuration + kTargets, targets) ||
        !Read(configuration + kWindowCount, count) || count <= 0) {
        return nullptr;
    }
    return Memory<SwdDisplayTarget>(targets, static_cast<std::size_t>(count));
}

extern "C" SwdDisplayTarget* swd_primary_display_target(Uint32 display) {
    Address configuration;
    return Read(display, configuration) ? swd_display_targets(configuration) : nullptr;
}
