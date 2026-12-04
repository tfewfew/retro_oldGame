#pragma once

#include <stdint.h>
#include <string.h>

#include <SDL_mixer.h>

#ifdef __cplusplus
extern "C" {
#endif

Mix_Chunk* swd_load_sound_memory(uint32_t buffer, uint32_t length);
void swd_load_menu_sound(unsigned index, uint32_t path);
void swd_play_menu_sound(unsigned index);
void swd_free_menu_sounds(void);
Mix_Music* swd_load_music_path(uint32_t path);
void swd_sound_finished(int channel);
void swd_music_finished(void);
int swd_halt_music(void);
void swd_log_audio_drivers(void);
uint32_t swd_video_size(void);
int swd_video_open(uint32_t video, uint32_t path, int volume);
int swd_video_is_open(uint32_t video);
void swd_set_video_volume(uint32_t video, int volume);

#ifdef __cplusplus
}
#endif

typedef struct {
    uint32_t id;
    int32_t channel;
    uint32_t reserved;
    int32_t plays_remaining;
    int32_t volume;
    Uint8 left, right;
    int32_t base_volume;
    uint32_t next;
    Mix_Chunk* chunk;
} SwdSoundPlayback;

SDL_COMPILE_TIME_ASSERT(swd_sound_playback_size, sizeof(SwdSoundPlayback) == 40);

static inline SwdSoundPlayback* swd_sound_playback(uint8_t* storage) {
    return (SwdSoundPlayback*)storage;
}

static inline void swd_free_sound_playback(SwdSoundPlayback* record) {
    Mix_Chunk* chunk = record->chunk;
    record->chunk = NULL;
    Mix_FreeChunk(chunk);
}

// Playlist entries can be embedded at a four-byte boundary.
typedef struct {
    uint32_t filename;
    int32_t preference;
    uint8_t music[sizeof(Mix_Music*)];
    uint32_t playing;
    uint32_t unused[2];
} SwdMusicEntry;

SDL_COMPILE_TIME_ASSERT(swd_music_entry_size, sizeof(SwdMusicEntry) == 28);

static inline Mix_Music* swd_entry_music(const SwdMusicEntry* entry) {
    Mix_Music* music;
    memcpy(&music, entry->music, sizeof(music));
    return music;
}

static inline void swd_set_entry_music(SwdMusicEntry* entry, Mix_Music* music) {
    memcpy(entry->music, &music, sizeof(music));
}

static inline SwdMusicEntry* swd_music_entry(uint8_t* storage) {
    return (SwdMusicEntry*)storage;
}
