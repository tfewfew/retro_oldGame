#pragma once

#include <stddef.h>

#include <SDL_render.h>
#include <SDL_video.h>

#ifdef __cplusplus
extern "C" {
#endif

enum {
    SWD_DISPLAY_ANIMATION_FRAMES = 10,
    SWD_DISPLAY_ICON_COUNT = 41,
    SWD_DISPLAY_BANNER_COUNT = 7,
    SWD_TITLE_IMAGE_COUNT = 2,
};

typedef struct {
    SDL_Window* window;
    SDL_Renderer* renderer;
    SDL_Texture* frame_texture;
    SDL_Surface* back_surface;
    SDL_Surface* upload_surface;
    SDL_Surface* icons[SWD_DISPLAY_ICON_COUNT];
    SDL_Surface* banners[SWD_DISPLAY_BANNER_COUNT];
    SDL_Surface* title_images[SWD_TITLE_IMAGE_COUNT];
} SwdDisplayTarget;

int swd_create_display_targets(int count);
void swd_destroy_display_targets(void);
SwdDisplayTarget* swd_display_targets(void);
SDL_Surface* swd_display_icon(unsigned index);
void swd_load_display_icon(unsigned index, const char* path);
SDL_Surface* swd_display_banner(unsigned index);
void swd_load_display_banner(unsigned index, const char* path);
void swd_clear_display_banners(void);
SDL_Surface* swd_title_image(unsigned index);
void swd_load_title_image(unsigned index, const char* path);
void swd_clear_title_images(void);
void swd_log_renderer(const SDL_RendererInfo* info);

enum SwdPixelFormat {
    SWD_PIXEL_RGB555,
    SWD_PIXEL_RGB565,
    SWD_PIXEL_RGB556,
    SWD_PIXEL_RGB655,
};

void swd_select_pixel_format(enum SwdPixelFormat format);
void swd_convert_pixels(void* pixels, size_t count);
void swd_restore_pixels(void* pixels, size_t count);

#ifdef __cplusplus
}
#endif

typedef struct {
    SDL_DisplayMode requested;
    SDL_DisplayMode detected;
    SDL_RendererInfo renderer;
} SwdDisplayInfo;

enum {
    SWD_DISPLAY_INFO_OFFSET = 0x510,
    SWD_DISPLAY_FRAME = SWD_DISPLAY_INFO_OFFSET + sizeof(SwdDisplayInfo) + 4u,
};

// The original prologue pushes nine words before reserving the frame.
SDL_COMPILE_TIME_ASSERT(swd_display_stack_alignment, (36u + SWD_DISPLAY_FRAME) % 8u == 0);

static inline SwdDisplayInfo* swd_display_info(Uint8* stack) {
    return (SwdDisplayInfo*)(stack + SWD_DISPLAY_INFO_OFFSET);
}

static inline const char* swd_display_text(const char* text) {
    return text ? text : "(null)";
}
