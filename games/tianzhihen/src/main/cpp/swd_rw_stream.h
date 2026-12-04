#pragma once

#include <SDL_rwops.h>

#include <memory>

namespace swd {
struct CloseRwStream {
    void operator()(SDL_RWops* stream) const { SDL_RWclose(stream); }
};
using RwStream = std::unique_ptr<SDL_RWops, CloseRwStream>;

RwStream OpenArchiveStream(const char* entry, SDL_RWops* (*allocate)() = SDL_AllocRW,
                           void (*release)(SDL_RWops*) = SDL_FreeRW);
}
