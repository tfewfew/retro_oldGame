#include "swd_display.h"

#include <cstdint>
#include <cstring>
#include <memory>
#include <new>

#include <SDL_audio.h>

#include "swd_runtime.h"

Uint32 swd_screen_rows[SWD_SCREEN_ROW_COUNT]{};
Uint32 swd_x_slope[SWD_SCALE_AXIS_SIZE]{};
Uint32 swd_x_positions[SWD_SCALE_AXIS_SIZE]{};
Uint32 swd_y_positions[SWD_SCALE_AXIS_SIZE]{};
SwdOverlayColors swd_overlay_colors{0x7c00, 0x03e0, 0x001f};
SwdDisplayControls swd_display_controls{};
SwdDisplayBanner swd_display_banner_state{.width = 300, .height = 40, .x = 165};
const SwdDisplayConfiguration swd_display_configuration{
    .window = {SDL_WINDOWPOS_UNDEFINED, SDL_WINDOWPOS_UNDEFINED, 640, 480},
    .minimum_size = {640, 480},
    .window_flags = SDL_WINDOW_SHOWN | SDL_WINDOW_RESIZABLE,
    .window_count = 1,
    .display_depth = 16,
    .surface_depth = 16,
    .red_mask = 0xf800,
    .green_mask = 0x07e0,
    .blue_mask = 0x001f,
    .diagnostic_flags = 16,
    .audio_frequency = 22050,
    .audio_format = AUDIO_S16SYS,
    .audio_channels = 2,
    .audio_buffer_size = 256,
    .gl = {
        .red_bits = 3,
        .green_bits = 3,
        .blue_bits = 2,
        .depth_bits = 16,
        .double_buffered = 1,
        .accelerated_visual = -1,
        .retained_backing = 1,
    },
};
const char* swd_display_window_title = nullptr;
Uint8* swd_display_frame_storage = nullptr;
Uint32 swd_display_subsystems{};
Uint8 swd_display_ready{};
Uint8 swd_frame_pending{};

void swd_reset_display_controls() {
    swd_display_controls = {};
    constexpr SDL_Point hidden{-1, -1};
    auto& controls = swd_display_controls;
    controls.back = controls.accept = controls.automatic = controls.retreat = hidden;
    controls.plus = controls.minus = controls.buy = controls.sell = hidden;
    controls.yes = controls.no = hidden;
    for (auto& shortcut : controls.item_shortcuts) {
        shortcut = hidden;
    }
}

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
    swd_clear_save_wallpapers();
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
    swd_heap_release(swd_display_frame_storage);
    swd_display_frame_storage = nullptr;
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

extern "C" SDL_Surface* swd_save_wallpaper(SwdSaveWallpaper wallpaper) {
    return targets ? targets[0].save_wallpapers[wallpaper] : nullptr;
}

extern "C" void swd_clear_save_wallpapers() {
    if (targets) {
        for (auto& wallpaper : targets[0].save_wallpapers) {
            SDL_FreeSurface(wallpaper);
            wallpaper = nullptr;
        }
    }
}
