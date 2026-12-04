#include "swd_font.h"

#include <cstring>
#include <memory>
#include <mutex>
#include <new>

#include <SDL_ttf.h>

#include "swd_sdl_abi.h"

namespace {

constexpr std::size_t kFontSlot = 0x34;
std::mutex library_lock;

int InitializeLibrary() {
    const std::lock_guard guard(library_lock);
    return TTF_Init();
}

void QuitLibrary() {
    const std::lock_guard guard(library_lock);
    TTF_Quit();
}

struct FontLibraryRef {
    FontLibraryRef() : initialized(InitializeLibrary() == 0) {}
    ~FontLibraryRef() {
        if (initialized) {
            QuitLibrary();
        }
    }
    bool initialized;
};

struct CloseFont {
    void operator()(TTF_Font* font) const { TTF_CloseFont(font); }
};
using Font = std::unique_ptr<TTF_Font, CloseFont>;

struct Fonts {
    FontLibraryRef library;
    Font faces[2];
};

Fonts* Get(const uint8_t* owner) {
    Fonts* fonts;
    std::memcpy(&fonts, owner + kFontSlot, sizeof(fonts));
    return fonts;
}

void Set(uint8_t* owner, Fonts* fonts) {
    std::memcpy(owner + kFontSlot, &fonts, sizeof(fonts));
}

SDL_Color Color(uint32_t packed) {
    return {static_cast<Uint8>(packed), static_cast<Uint8>(packed >> 8),
            static_cast<Uint8>(packed >> 16), static_cast<Uint8>(packed >> 24)};
}

}  // namespace

int swd_font_initialize() {
    return InitializeLibrary();
}

void swd_font_quit() {
    QuitLibrary();
}

void swd_font_initialize_owner(uint8_t* owner) {
    Set(owner, nullptr);
}

void swd_font_release_owner(uint8_t* owner) {
    std::unique_ptr<Fonts> fonts(Get(owner));
    Set(owner, nullptr);
}

int swd_font_has_face(const uint8_t* owner, int alternate) {
    auto* fonts = Get(owner);
    return fonts && fonts->faces[alternate != 0];
}

void swd_font_close_face(uint8_t* owner, int alternate) {
    if (auto* fonts = Get(owner)) {
        fonts->faces[alternate != 0].reset();
    }
}

int swd_font_open(uint8_t* owner, int alternate, uint32_t rw, int freesrc, int size) {
    swd::sdl::RwBorrow stream(rw);
    if (!stream.Get()) {
        SDL_SetError("Unable to open the font stream");
        return 0;
    }
    auto* fonts = Get(owner);
    if (!fonts) {
        auto storage = std::unique_ptr<Fonts>(new (std::nothrow) Fonts);
        if (!storage || !storage->library.initialized) {
            if (freesrc) {
                SDL_RWclose(stream.Get());
            }
            return 0;
        }
        fonts = storage.release();
        Set(owner, fonts);
    }
    auto& face = fonts->faces[alternate != 0];
    face.reset(TTF_OpenFontRW(stream.Get(), freesrc, size));
    return face != nullptr;
}

uint32_t swd_font_render(const uint8_t* owner, int alternate, enum SwdFontQuality quality,
                         uint32_t text, uint32_t foreground, uint32_t background) {
    auto* fonts = Get(owner);
    TTF_Font* face = fonts ? fonts->faces[alternate != 0].get() : nullptr;
    const auto content = swd::ReadGameString(text);
    if (!face || !content) {
        return 0;
    }
    SDL_Surface* surface = nullptr;
    switch (quality) {
        case SWD_FONT_SOLID:
            surface = TTF_RenderUTF8_Solid(face, content->data(), Color(foreground));
            break;
        case SWD_FONT_SHADED:
            surface = TTF_RenderUTF8_Shaded(face, content->data(), Color(foreground), Color(background));
            break;
        case SWD_FONT_BLENDED:
            surface = TTF_RenderUTF8_Blended(face, content->data(), Color(foreground));
            break;
    }
    return swd::sdl::AdoptSurface(surface);
}
