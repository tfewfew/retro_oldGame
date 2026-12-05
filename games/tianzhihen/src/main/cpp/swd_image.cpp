#include "swd_files.h"

#include <android/log.h>
#include <SDL_image.h>

#include "swd_display.h"
#include "swd_sdl_abi.h"

extern "C" uint32_t swd_image_load(SDL_RWops* stream) {
    return swd::sdl::AdoptSurface(IMG_Load_RW(stream, 1));
}

namespace {
void LoadDisplayImage(SDL_Surface*& slot, const char* path) {
    auto* surface = IMG_Load_RW(swd_open_asset_stream(path), 1);
    if (!surface) {
        __android_log_print(ANDROID_LOG_DEBUG, "DebugLog",
                            "SDL_SS2D_LoadImage : Unable to load image file: %s\r\n%s\r\n",
                            swd_display_text(path), IMG_GetError());
    }
    SDL_FreeSurface(slot);
    slot = surface;
}
}  // namespace

extern "C" void swd_load_display_icon(unsigned index, const char* path) {
    if (auto* target = swd_display_targets(); target && index < SWD_DISPLAY_ICON_COUNT) {
        LoadDisplayImage(target->icons[index], path);
    }
}

extern "C" void swd_load_display_banner(unsigned index, const char* path) {
    if (auto* target = swd_display_targets(); target && index < SWD_DISPLAY_BANNER_COUNT) {
        LoadDisplayImage(target->banners[index], path);
    }
}

extern "C" void swd_load_title_image(unsigned index, const char* path) {
    if (auto* target = swd_display_targets(); target && index < SWD_TITLE_IMAGE_COUNT) {
        LoadDisplayImage(target->title_images[index], path);
    }
}
