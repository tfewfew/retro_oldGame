#include "swd_media.h"

#include <algorithm>

#include <SDL.h>
#include <smpeg.h>

#include "rc_runtime.h"
#include "swd_display.h"
#include "swd_files.h"
#include "swd_sdl_abi.h"

namespace {
using swd::Address;

struct Video {
    SMPEG* decoder;
    SMPEG_Info info;
    SDL_mutex* frame_mutex;
    SDL_Texture* texture;
    SDL_Renderer* renderer;
    const SMPEG_Frame* frame;
    unsigned frame_sequence;
    unsigned displayed_sequence;
    bool started;
    bool paused;
    bool audio_hooked;
};

Video* current_video;

Video* GetVideo(Address address) {
    return swd::sdl::Memory<Video>(address);
}

SDL_Renderer* GameRenderer() {
    const auto* target = swd_display_targets();
    return target ? target->renderer : nullptr;
}

void ReceiveFrame(void* data, SMPEG_Frame* frame) {
    auto& video = *static_cast<Video*>(data);
    video.frame = frame;
    ++video.frame_sequence;
}

void Close(Video& video) {
    if (video.decoder) {
        SMPEG_stop(video.decoder);
        if (video.audio_hooked) {
            Mix_HookMusic(nullptr, nullptr);
        }
        SMPEG_delete(video.decoder);
    }
    SDL_DestroyTexture(video.texture);
    SDL_DestroyMutex(video.frame_mutex);
    video = {};
}

void Start(Video& video) {
    if (!video.started) {
        video.started = true;
        SMPEG_play(video.decoder);
    }
}

int DrawFrame(Video& video) {
    swd::ApplyPendingVolume();
    if (!video.decoder) {
        return -1;
    }
    if (!video.started && !video.paused) {
        Start(video);
        return 0;
    }

    SDL_LockMutex(video.frame_mutex);
    const bool updated = video.frame && video.frame_sequence != video.displayed_sequence;
    if (updated) {
        SDL_UpdateTexture(video.texture, nullptr, video.frame->image, video.frame->image_width);
        video.displayed_sequence = video.frame_sequence;
    }
    SDL_UnlockMutex(video.frame_mutex);
    if (updated) {
        const SDL_Rect source{0, 0, video.info.width, video.info.height};
        SDL_RenderCopy(video.renderer, video.texture, &source, nullptr);
        SDL_RenderPresent(video.renderer);
    }
    return SMPEG_status(video.decoder) == SMPEG_PLAYING || video.paused
        ? video.info.current_frame + 1 : -1;
}

void Return(rc_state* state, int value = 0) {
    state->r[0] = static_cast<std::uint32_t>(value);
    rc_set_pc(state, state->r[14]);
}
}  // namespace

extern "C" std::uint32_t swd_video_size() {
    return sizeof(Video);
}

extern "C" int swd_video_open(void* address, const char* path, int volume) {
    auto* video = reinterpret_cast<Video*>(swd::MappedBuffer(address, sizeof(Video), true));
    if (!video) {
        return -1;
    }
    if (video->decoder) {
        Close(*video);
    }
    auto* stream = swd_open_file(path, 0x80000000u, 3);
    if (!stream) {
        return -1;
    }
    video->decoder = SMPEG_new_rwops(stream, &video->info, 1, 0);
    if (!video->decoder) {
        SDL_RWclose(stream);
        return -1;
    }
    if (SMPEG_error(video->decoder) || !video->info.has_video) {
        Close(*video);
        return -1;
    }
    SMPEG_enableaudio(video->decoder, 0);
    SMPEG_enablevideo(video->decoder, 1);
    SMPEG_setvolume(video->decoder, std::clamp(volume, 0, 127) * 100 / 127);

    video->renderer = GameRenderer();
    video->frame_mutex = SDL_CreateMutex();
    const auto width = (video->info.width + 15) & ~15;
    const auto height = (video->info.height + 15) & ~15;
    video->texture = video->renderer && video->frame_mutex
        ? SDL_CreateTexture(video->renderer, SDL_PIXELFORMAT_YV12, SDL_TEXTUREACCESS_STREAMING, width, height)
        : nullptr;
    if (!video->texture) {
        Close(*video);
        return -1;
    }

    SDL_AudioSpec format{};
    int channels = 0;
    if (video->info.has_audio && Mix_QuerySpec(&format.freq, &format.format, &channels)) {
        format.channels = static_cast<Uint8>(channels);
        SMPEG_actualSpec(video->decoder, &format);
        Mix_HookMusic(SMPEG_playAudioSDL, video->decoder);
        video->audio_hooked = true;
        SMPEG_enableaudio(video->decoder, 1);
    }
    SMPEG_setdisplay(video->decoder, ReceiveFrame, video, video->frame_mutex);
    return 0;
}

extern "C" int swd_video_is_open(void* address) {
    const auto* video = reinterpret_cast<const Video*>(swd::MappedBuffer(address, sizeof(Video)));
    return video && video->decoder;
}

extern "C" void* swd_current_video() {
    return current_video;
}

extern "C" void swd_set_current_video(void* video) {
    current_video = static_cast<Video*>(video);
}

extern "C" void swd_f_00049828(rc_state* state) {
    if (auto* video = GetVideo(state->r[0])) {
        *video = {};
    }
    rc_set_pc(state, state->r[14]);
}

extern "C" void swd_f_00049984(rc_state* state) {
    if (auto* video = GetVideo(state->r[0])) {
        Close(*video);
    }
    Return(state);
}

extern "C" void swd_f_000499bc(rc_state* state) {
    auto* video = GetVideo(state->r[0]);
    Return(state, video ? DrawFrame(*video) : -1);
}

extern "C" void swd_f_00049a94(rc_state* state) {
    auto* video = GetVideo(state->r[0]);
    Return(state, video && video->decoder
                      ? static_cast<int>(video->displayed_sequence) : -1);
}

extern "C" void swd_f_00049ad4(rc_state* state) {
    auto* video = GetVideo(state->r[0]);
    const bool start = video && video->decoder && !video->started && !video->paused;
    if (start) {
        Start(*video);
    }
    Return(state, start || (video && video->paused));
}

extern "C" void swd_f_00049afc(rc_state* state) {
    if (auto* video = GetVideo(state->r[0]); video && video->decoder) {
        const bool pause = state->r[1] != 0;
        if (video->paused != pause) {
            video->paused = pause;
            if (pause && SMPEG_status(video->decoder) == SMPEG_PLAYING) {
                SMPEG_pause(video->decoder);
            } else if (!pause && video->started && SMPEG_status(video->decoder) != SMPEG_PLAYING) {
                SMPEG_play(video->decoder);
            }
        }
    }
    Return(state);
}

extern "C" void swd_set_video_volume(void* address, int volume) {
    if (const auto* video = reinterpret_cast<const Video*>(swd::MappedBuffer(address, sizeof(Video)));
        video && video->decoder) {
        SMPEG_setvolume(video->decoder, std::clamp(volume, 0, 100));
    }
}

extern "C" void swd_f_00049b50(rc_state* state) {
    swd_set_video_volume(swd::ToNativePointer(state->r[0]), swd::sdl::Int(state->r[1]));
    Return(state);
}
