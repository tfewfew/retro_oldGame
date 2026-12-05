#include "swd_display.h"

#include <memory>
#include <new>

namespace {

// The game's SDL thread owns the targets from display initialization to quit.
std::unique_ptr<SwdDisplayTarget[]> targets;
std::size_t target_count;

}  // namespace

extern "C" int swd_create_display_targets(int count) {
    if (count <= 0) {
        return 0;
    }
    const auto size = static_cast<std::size_t>(count);
    if (targets) {
        return size == target_count;
    }
    try {
        targets = std::make_unique<SwdDisplayTarget[]>(size);
    } catch (const std::bad_alloc&) {
        return 0;
    }
    target_count = size;
    return 1;
}

extern "C" void swd_destroy_display_targets() {
    while (target_count > 0) {
        auto& target = targets[--target_count];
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
    targets.reset();
}

extern "C" SwdDisplayTarget* swd_display_targets() {
    return targets.get();
}
