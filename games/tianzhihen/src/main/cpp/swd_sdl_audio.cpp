#include "swd_sdl_abi.h"

#include <atomic>

#include "rc_runtime.h"
#include "swd_files.h"
#include "swd_media.h"

namespace {
using swd::Address;
constexpr Address kMusicManager = 0x1137bc;
constexpr Address kCurrentVideo = 0x1137b4;
constexpr Address kMusicOptions = 0x10939c;
constexpr Address kSoundOptions = 0x1093a0;
constexpr std::int64_t kNoPendingVolume = INT64_MIN;
std::atomic<std::int64_t> pending_volume{kNoPendingVolume};
thread_local bool suppress_music_finished;
Mix_Chunk* menu_sounds[2];

struct Playlist {
    SwdMusicEntry entries[2];
};

struct MusicManager {
    std::uint32_t settings[3];
    int mode, next_mode;
    int title_index, title_order;
    int area_index, area_order;
    int battle_index, battle_order;
    std::byte reserved[0x400];
    SwdMusicEntry current;
    Playlist title, area, battle;
};
static_assert(offsetof(MusicManager, current) == 0x42c && offsetof(MusicManager, title) == 0x448);

int HaltMusic() {
    const bool previous = suppress_music_finished;
    suppress_music_finished = true;
    const int result = Mix_HaltMusic();
    suppress_music_finished = previous;
    return result;
}

void SetVideoVolume(int volume) {
    Address video = 0;
    if (swd::sdl::Read(swd_base + kCurrentVideo, video) && video) {
        swd_set_video_volume(video, volume);
    }
}

void SetMusicVolume(int volume) {
    Mix_VolumeMusic(volume);
    SetVideoVolume(volume);
}

void PlayNextMusic(MusicManager& manager) {
    HaltMusic();
    manager.current = {};
    switch (manager.next_mode) {
        case 2:
            manager.mode = 2;
            manager.next_mode = 0;
            manager.battle_index = 0;
            break;
        case 3:
            manager.mode = 3;
            manager.next_mode = 0;
            manager.area_index = 0;
            break;
        case 4:
            manager.mode = 4;
            manager.next_mode = 0;
            manager.title_index = 0;
            break;
        case 5:
            manager.mode = manager.next_mode = 0;
            return;
    }

    Playlist* playlist;
    int* index;
    int order;
    switch (manager.mode) {
        case 2:
            playlist = &manager.battle;
            index = &manager.battle_index;
            order = manager.battle_order;
            break;
        case 3:
            playlist = &manager.area;
            index = &manager.area_index;
            order = manager.area_order;
            break;
        case 4:
            playlist = &manager.title;
            index = &manager.title_index;
            order = manager.title_order;
            break;
        default:
            return;
    }
    if (*index < 0 || *index >= 2) {
        return;
    }
    if (manager.mode == 4 && !swd_entry_music(&playlist->entries[*index])) {
        *index = 0;
    }
    auto& entry = playlist->entries[*index];
    auto* music = swd_entry_music(&entry);
    if (!music && entry.filename) {
        music = swd_load_music_path(entry.filename);
        swd_set_entry_music(&entry, music);
    }
    manager.current = entry;
    manager.current.playing = music && Mix_PlayMusic(music, 0) == 0;
    ++*index;
    if (order == 2 && *index >= 2) {
        *index = 0;
    }
}

}  // namespace

void swd::InitializeMusicManager() {
    auto* manager = sdl::Memory<MusicManager>(swd_base + kMusicManager);
    manager->settings[0] = 30;
    manager->settings[1] = manager->settings[2] = 0;
    manager->mode = manager->next_mode = 4;
    manager->current = {};
    manager->title = {};
    manager->area = {};
    manager->battle = {};
    Mix_HookMusicFinished(swd_music_finished);
}

void swd::QueueVolume(int volume) {
    pending_volume.store(volume, std::memory_order_relaxed);
}

void swd::ApplyPendingVolume() {
    const auto volume = pending_volume.exchange(kNoPendingVolume, std::memory_order_relaxed);
    if (volume == kNoPendingVolume) {
        return;
    }
    const auto options = static_cast<std::int32_t>(std::max<std::int64_t>(0, volume - 3));
    sdl::Write(swd_base + kMusicOptions, options);
    sdl::Write(swd_base + kSoundOptions, options);
    const auto scaled = static_cast<Address>(volume * 127 / 13);
    SetMusicVolume(sdl::Int(scaled));
}

extern "C" void swd_f_00049d94(rc_state* state) {
    state->r[1] = state->r[0];
    SetVideoVolume(swd::sdl::Int(state->r[1]));
    state->r[0] = 0;
    rc_set_pc(state, state->r[14]);
}

extern "C" void swd_f_00049f40(rc_state* state) {
    SetMusicVolume(swd::sdl::Int(state->r[1]));
    state->r[0] = 0;
    rc_set_pc(state, state->r[14]);
}

extern "C" void swd_load_menu_sound(unsigned index, Address path) {
    auto*& sound = menu_sounds[index];
    Mix_FreeChunk(sound);
    auto* source = swd_open_file(path, 0x80000000u, 3);
    sound = source ? Mix_LoadWAV_RW(source, 1) : nullptr;
}

extern "C" void swd_play_menu_sound(unsigned index) {
    if (auto* sound = menu_sounds[index]) {
        Mix_PlayChannelTimed(-1, sound, 0, -1);
    }
}

extern "C" void swd_free_menu_sounds() {
    for (auto*& sound : menu_sounds) {
        Mix_FreeChunk(sound);
        sound = nullptr;
    }
}

extern "C" Mix_Chunk* swd_load_sound_memory(Address buffer, std::uint32_t length) {
    if (length > INT32_MAX) {
        return nullptr;
    }
    const auto* bytes = swd::Mapped(buffer, length);
    auto* source = bytes ? SDL_RWFromConstMem(bytes, static_cast<int>(length)) : nullptr;
    return source ? Mix_LoadWAV_RW(source, 1) : nullptr;
}

extern "C" Mix_Music* swd_load_music_path(Address path) {
    auto* stream = swd_open_file(path, 0x80000000u, 3);
    return stream ? Mix_LoadMUS_RW(stream, 1) : nullptr;
}

extern "C" void swd_sound_finished(int channel) {
    constexpr Address kSoundManager = 0x113cbc;
    constexpr Address kReady = 0x7c;
    constexpr Address kPlaying = 0x6a0;
    int ready;
    Address playing, record_address;
    const auto manager = swd_base + kSoundManager;
    if (channel < 0 || channel >= 16 ||
        !swd::sdl::Read(manager + kReady, ready) || ready != 1 ||
        !swd::sdl::Read(manager + kPlaying, playing) || !playing ||
        !swd::sdl::Read(playing + sizeof(Address) * channel, record_address)) {
        return;
    }
    auto* record = swd::sdl::Memory<SwdSoundPlayback>(record_address);
    if (!record || record->plays_remaining <= 0 || --record->plays_remaining == 0) {
        return;
    }
    record->channel = Mix_PlayChannelTimed(-1, record->chunk, 0, -1);
    if (record->channel >= 0) {
        Mix_Volume(record->channel, record->volume);
        Mix_SetPanning(record->channel, record->left, record->right);
    }
}

extern "C" void swd_music_finished() {
    if (!suppress_music_finished) {
        if (auto* manager = swd::sdl::Memory<MusicManager>(swd_base + kMusicManager)) {
            PlayNextMusic(*manager);
        }
    }
}

extern "C" int swd_halt_music() {
    return HaltMusic();
}

extern "C" void swd_f_00049f8c(rc_state* state) {
    if (auto* manager = swd::sdl::Memory<MusicManager>(state->r[0])) {
        SDL_LockAudio();
        PlayNextMusic(*manager);
        SDL_UnlockAudio();
    }
    rc_set_pc(state, state->r[14]);
}

extern "C" void swd_log_audio_drivers() {
    const auto count = SDL_GetNumAudioDrivers();
    for (int i = 0; i < count; ++i) {
        if (const char* name = SDL_GetAudioDriver(i)) {
            SDL_Log("Available audio driver: %s", name);
        }
    }
}
