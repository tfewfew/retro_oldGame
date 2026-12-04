#include "swd_runtime.h"

#include <SDL_image.h>

#include "swd_sdl_abi.h"

extern "C" uint32_t swd_image_load(uint32_t address, int freesrc) {
    swd::sdl::RwBorrow input(address);
    return swd::sdl::AdoptSurface(IMG_Load_RW(input.Get(), freesrc));
}
