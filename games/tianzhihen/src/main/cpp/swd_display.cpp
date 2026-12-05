#include "swd_display.h"

#include <cstdint>
#include <cstring>
#include <memory>
#include <new>

namespace {

// The game's SDL thread owns the targets from display initialization to quit.
std::unique_ptr<SwdDisplayTarget[]> targets;
std::size_t target_count;

using PixelConversion = void (*)(void*, std::size_t);

void KeepPixels(void*, std::size_t) {}

template<unsigned ShiftedBits, unsigned RetainedBits, bool Undo = false>
void ConvertPixels(void* pixels, std::size_t count) {
    auto* bytes = static_cast<std::uint8_t*>(pixels);
    for (std::size_t index = 0; index < count; ++index, bytes += sizeof(std::uint16_t)) {
        std::uint16_t pixel;
        std::memcpy(&pixel, bytes, sizeof(pixel));
        const unsigned shifted = Undo ? (pixel >> 1) & ShiftedBits : (pixel & ShiftedBits) << 1;
        pixel = static_cast<std::uint16_t>(shifted | (pixel & RetainedBits));
        std::memcpy(bytes, &pixel, sizeof(pixel));
    }
}

PixelConversion convert_pixels = KeepPixels;
PixelConversion restore_pixels = KeepPixels;

}  // namespace

extern "C" void swd_select_pixel_format(SwdPixelFormat format) {
    switch (format) {
        case SWD_PIXEL_RGB555:
            convert_pixels = KeepPixels;
            restore_pixels = KeepPixels;
            break;
        case SWD_PIXEL_RGB565:
            convert_pixels = ConvertPixels<0xffe0, 0x1f>;
            restore_pixels = ConvertPixels<0xffe0, 0x1f, true>;
            break;
        // The original analyzer only resets the reverse conversion for 555 and 565.
        case SWD_PIXEL_RGB556:
            convert_pixels = ConvertPixels<0xffff, 0>;
            break;
        case SWD_PIXEL_RGB655:
            convert_pixels = ConvertPixels<0x7c00, 0x3ff>;
            break;
    }
}

extern "C" void swd_convert_pixels(void* pixels, std::size_t count) {
    convert_pixels(pixels, count);
}

extern "C" void swd_restore_pixels(void* pixels, std::size_t count) {
    restore_pixels(pixels, count);
}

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
    swd_clear_display_banners();
    swd_clear_title_images();
    while (target_count > 0) {
        auto& target = targets[--target_count];
        for (auto* icon : target.icons) {
            SDL_FreeSurface(icon);
        }
        SDL_FreeSurface(target.back_surface);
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

extern "C" SDL_Surface* swd_display_icon(unsigned index) {
    return targets && index < SWD_DISPLAY_ICON_COUNT ? targets[0].icons[index] : nullptr;
}

extern "C" SDL_Surface* swd_display_banner(unsigned index) {
    return targets && index < SWD_DISPLAY_BANNER_COUNT ? targets[0].banners[index] : nullptr;
}

extern "C" void swd_clear_display_banners() {
    if (targets) {
        for (auto& banner : targets[0].banners) {
            SDL_FreeSurface(banner);
            banner = nullptr;
        }
    }
}

extern "C" SDL_Surface* swd_title_image(unsigned index) {
    return targets && index < SWD_TITLE_IMAGE_COUNT ? targets[0].title_images[index] : nullptr;
}

extern "C" void swd_clear_title_images() {
    if (targets) {
        for (auto& image : targets[0].title_images) {
            SDL_FreeSurface(image);
            image = nullptr;
        }
    }
}
