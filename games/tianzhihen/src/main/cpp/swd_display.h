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

typedef enum {
    SWD_SAVE_MENU_WALLPAPER,
    SWD_LOAD_MENU_WALLPAPER,
    SWD_SAVE_WALLPAPER_COUNT,
} SwdSaveWallpaper;

typedef struct {
    SDL_Window* window;
    SDL_Renderer* renderer;
    SDL_Texture* frame_texture;
    SDL_Surface* back_surface;
    SDL_Surface* upload_surface;
    SDL_Surface* icons[SWD_DISPLAY_ICON_COUNT];
    SDL_Surface* banners[SWD_DISPLAY_BANNER_COUNT];
    SDL_Surface* title_images[SWD_TITLE_IMAGE_COUNT];
    SDL_Surface* save_wallpapers[SWD_SAVE_WALLPAPER_COUNT];
} SwdDisplayTarget;

typedef struct {
    SDL_Point back, accept, automatic, retreat, plus, minus;
    SDL_Point buy, sell, yes, no;
    SDL_Point item_shortcuts[3];
    SDL_Point hint_web, more_apps;
    Uint32 event_star_start, event_star_frame, main_menu_start;
    Uint8 accept_or_retreat_pressed, automatic_pressed, plus_pressed, minus_pressed;
    Uint8 buy_pressed, sell_pressed, yes_pressed, no_pressed;
    Uint8 item_shortcut_pressed[3];
    Uint8 hint_web_pressed, more_apps_pressed;
} SwdDisplayControls;

typedef struct {
    int width, height, x, y;
    Uint32 image_count, current_image, last_cycle, visibility_start;
    Uint8 visible;
} SwdDisplayBanner;

typedef struct {
    int red_bits, green_bits, blue_bits, alpha_bits;
    int buffer_bits, depth_bits, stencil_bits;
    int accumulation_red_bits, accumulation_green_bits, accumulation_blue_bits, accumulation_alpha_bits;
    int double_buffered, stereo, multisample_buffers, multisample_samples;
    int accelerated_visual, retained_backing, context_major, context_minor, context_flags;
} SwdOpenGLConfiguration;

typedef struct {
    SDL_Rect window;
    SDL_Point minimum_size, maximum_size, logical_size;
    Uint32 window_flags;
    int window_count, refresh_rate, display_depth, surface_depth;
    float render_scale;
    Uint32 red_mask, green_mask, blue_mask, alpha_mask;
    Uint32 diagnostic_flags, renderer_flags;
    int renderer_index;
    const char* video_driver;
    const char* renderer_driver;
    const char* audio_driver;
    int audio_frequency;
    Uint16 audio_format;
    Uint8 audio_channels;
    Uint16 audio_buffer_size;
    SwdOpenGLConfiguration gl;
} SwdDisplayConfiguration;

extern SwdDisplayControls swd_display_controls;
extern SwdDisplayBanner swd_display_banner_state;
extern const SwdDisplayConfiguration swd_display_configuration;
extern const char* swd_display_window_title;
extern Uint8* swd_display_frame_storage;
extern Uint32 swd_display_subsystems;
extern Uint8 swd_display_ready;
extern Uint8 swd_frame_pending;
void swd_reset_display_controls(void);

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
enum { SWD_MENU_COMMON_IMAGE_COUNT = 6 };
extern SDL_Surface* swd_menu_common_images[SWD_MENU_COMMON_IMAGE_COUNT];
void swd_load_menu_common_image(unsigned index, const char* path);
void swd_clear_menu_common_images(void);
SDL_Surface* swd_save_wallpaper(SwdSaveWallpaper wallpaper);
void swd_load_save_wallpaper(SwdSaveWallpaper wallpaper, const char* path);
void swd_clear_save_wallpapers(void);
void swd_log_renderer(const SDL_RendererInfo* info);

enum SwdPixelFormat {
    SWD_PIXEL_RGB555,
    SWD_PIXEL_RGB565,
    SWD_PIXEL_RGB556,
    SWD_PIXEL_RGB655,
};

enum { SWD_SCREEN_ROW_COUNT = 4096 };
extern Uint32 swd_screen_rows[SWD_SCREEN_ROW_COUNT];
enum { SWD_SCALE_AXIS_SIZE = 1280 };
extern Uint32 swd_x_slope[SWD_SCALE_AXIS_SIZE];
extern Uint32 swd_x_positions[SWD_SCALE_AXIS_SIZE];
extern Uint32 swd_y_positions[SWD_SCALE_AXIS_SIZE];

typedef struct {
    Uint16 red, green, blue;
} SwdOverlayColors;

extern SwdOverlayColors swd_overlay_colors;

typedef struct {
    Uint16 x_subpixel, y;
    Uint16 horizontal_step, fall_step;
    Uint16 streak_length, lifetime, phase, active;
} SwdRainParticle;

typedef struct {
    Uint16 x_subpixel, y;
    Uint16 horizontal_step, fall_step;
    Uint16 motion_mode, distance_remaining, phase, active;
} SwdSnowParticle;

enum {
    SWD_RAIN_PARTICLE_COUNT = 64,
    SWD_SNOW_PARTICLE_COUNT = 96,
    SWD_FOG_STRIP_COUNT = 64,
};

typedef struct {
    uint32_t screen_position;
    uint16_t width_bytes;
    int16_t height;
} SwdFogStrip;

extern SwdRainParticle swd_rain_particles[SWD_RAIN_PARTICLE_COUNT];
extern SwdSnowParticle swd_snow_particles[SWD_SNOW_PARTICLE_COUNT];
extern SwdFogStrip swd_fog_strips[SWD_FOG_STRIP_COUNT];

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
