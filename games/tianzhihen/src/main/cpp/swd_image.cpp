#include "swd_files.h"

#include <SDL_image.h>

#include "swd_sdl_abi.h"

extern "C" uint32_t swd_image_load(SDL_RWops* stream) {
    return swd::sdl::AdoptSurface(IMG_Load_RW(stream, 1));
}
