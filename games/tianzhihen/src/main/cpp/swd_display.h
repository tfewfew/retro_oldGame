#pragma once

#include <SDL_render.h>
#include <SDL_video.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    SDL_Window* window;
    SDL_Renderer* renderer;
    SDL_Texture* frame_texture;
    SDL_Surface* upload_surface;
} SwdDisplayTarget;

int swd_create_display_targets(Uint32 configuration);
void swd_destroy_display_targets(Uint32 configuration);
SwdDisplayTarget* swd_display_targets(Uint32 configuration);
SwdDisplayTarget* swd_primary_display_target(Uint32 display);
void swd_log_renderer(const SDL_RendererInfo* info);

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
