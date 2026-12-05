#pragma once

#include <stdint.h>
#include <string.h>

#include <SDL_mixer.h>

#ifdef __cplusplus
extern "C" {
#endif

Mix_Chunk* swd_load_sound_memory(const void* buffer, size_t length);
void swd_load_menu_sound(unsigned index, const char* path);
void swd_play_menu_sound(unsigned index);
void swd_free_menu_sounds(void);
Mix_Music* swd_load_music_path(const char* path);
void swd_sound_finished(int channel);
void swd_music_finished(void);
int swd_halt_music(void);
void swd_log_audio_drivers(void);
uint32_t swd_video_size(void);
int swd_video_open(void* video, const char* path, int volume);
int swd_video_is_open(void* video);
void swd_set_video_volume(void* video, int volume);
void* swd_current_video(void);
void swd_set_current_video(void* video);

typedef struct SwdSoundPlayback {
    uint32_t id;
    int32_t channel;
    uint32_t reserved;
    int32_t plays_remaining;
    int32_t volume;
    Uint8 left, right;
    int32_t base_volume;
    uint8_t next[sizeof(struct SwdSoundPlayback*)];
    Mix_Chunk* chunk;
} SwdSoundPlayback;

typedef struct {
    uint32_t offset, encoded_size, references;
    void* buffer;
} SwdSoundSample;

enum { SWD_SOUND_SAMPLES = 3000 };

SDL_COMPILE_TIME_ASSERT(swd_playback_link, offsetof(SwdSoundPlayback, next) == 0x1c);
SDL_COMPILE_TIME_ASSERT(swd_sample_layout, offsetof(SwdSoundSample, buffer) == 16);

void swd_reset_sound_channels(void);
void swd_clear_sound_channel(int channel);
int swd_sound_channel_matches(int channel, const SwdSoundPlayback* record);
void swd_set_sound_channel(int channel, SwdSoundPlayback* record);
void swd_initialize_sound_pool(size_t count);
SwdSoundPlayback* swd_sound_pool(size_t index);
void swd_store_sound_pool(size_t index, SwdSoundPlayback* record);

#ifdef __cplusplus
}
#endif

static inline SwdSoundPlayback* swd_sound_list(const uint8_t* slot) {
    SwdSoundPlayback* record;
    memcpy(&record, slot, sizeof(record));
    return record;
}

static inline void swd_store_sound_list(uint8_t* slot, SwdSoundPlayback* record) {
    memcpy(slot, &record, sizeof(record));
}

static inline SwdSoundSample* swd_sound_bank(const uint8_t* slot) {
    SwdSoundSample* samples;
    memcpy(&samples, slot, sizeof(samples));
    return samples;
}

static inline void swd_store_sound_bank(uint8_t* slot, SwdSoundSample* samples) {
    memcpy(slot, &samples, sizeof(samples));
}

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
    uint32_t reserved;
    int32_t preference;
    uint8_t music[sizeof(Mix_Music*)];
    uint32_t playing;
    uint8_t filename[sizeof(char*)];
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

static inline char* swd_entry_filename(const SwdMusicEntry* entry) {
    char* filename;
    memcpy(&filename, entry->filename, sizeof(filename));
    return filename;
}

static inline void swd_set_entry_filename(SwdMusicEntry* entry, char* filename) {
    memcpy(entry->filename, &filename, sizeof(filename));
}

static inline SwdMusicEntry* swd_music_entry(uint8_t* storage) {
    return (SwdMusicEntry*)storage;
}
