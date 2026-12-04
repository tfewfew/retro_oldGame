"""Connect the game's media calls to the native mixer and MPEG decoder."""
import re

from port_events import replace_instructions


MIXER_CALLS = {
    0x2a918: "r0 = Mix_QuerySpec(r0 ? (int*)(m + r0) : NULL, "
             "r1 ? (Uint16*)(m + r1) : NULL, r2 ? (int*)(m + r2) : NULL);",
    0x2a9f0: "Mix_HookMusicFinished(swd_music_finished); r0 = 0;",
    0x2a9fc: "r0 = (uint32_t)swd_halt_music();",
    0x2aa20: "r0 = (uint32_t)Mix_VolumeMusic((int32_t)r0);",
    0x2aa2c: "Mix_PauseMusic(); r0 = 0;",
    0x2aa38: "Mix_Pause((int32_t)r0); r0 = 0;",
    0x2aa44: "Mix_ResumeMusic(); r0 = 0;",
    0x2aa50: "Mix_Resume((int32_t)r0); r0 = 0;",
    0x2aa80: "r0 = (uint32_t)Mix_Volume((int32_t)r0, (int32_t)r1);",
    0x2aa8c: "r0 = (uint32_t)Mix_SetPanning((int32_t)r0, (Uint8)r1, (Uint8)r2);",
    0x2aa98: "r0 = (uint32_t)Mix_HaltChannel((int32_t)r0);",
    0x2aab0: "r0 = (uint32_t)Mix_AllocateChannels((int32_t)r0);",
    0x2aabc: "Mix_ChannelFinished(swd_sound_finished); r0 = 0;",
    0x2ab28: "Mix_ChannelFinished(NULL); Mix_HookMusicFinished(NULL); "
             "Mix_CloseAudio(); Mix_Quit(); r0 = 0;",
    0x2ab34: "r0 = (uint32_t)Mix_Init((int32_t)r0);",
    0x2ac6c: "r0 = (uint32_t)Mix_OpenAudio((int32_t)r0, (Uint16)r1, (int32_t)r2, (int32_t)r3);",
    0x2ab4c: "SDL_AudioQuit(); r0 = 0;",
    0x2ac60: "r0 = (uint32_t)SDL_AudioInit(r0 ? (const char*)(m + r0) : NULL);",
}

NATIVE_MEDIA = (0x49828, 0x49984, 0x499bc, 0x49a94, 0x49ad4, 0x49afc, 0x49b50, 0x49d94, 0x49f40, 0x49f8c)
REMOVED_MEDIA = (
    *MIXER_CALLS, 0x2a930, 0x2aa08, 0x2aa14, 0x2aa5c, 0x2aa68, 0x2aa74, 0x2aaa4, 0x2aac8, 0x2aad4,
    0x2ad80, 0x2ad8c, 0x2ada4,
    0x2a8dc, 0x2a8e8, 0x2a8f4, 0x2a900, 0x2a90c, 0x2a924, 0x2a948, 0x2a954,
    0x2a960, 0x2a96c, 0x2a978, 0x2a984, 0x2a990, 0x2a99c, 0x2a9b4, 0x2a9d8,
    0x4981c, 0x4a0b4, 0x4a1dc, 0x4d0c0, 0x4d100, 0x4d138,
    0xd4c40, 0xd4c44, 0xd4c50, 0xd4c54, 0xd4c60, 0xd4c64, 0xd4c80,
    0xd4c84, 0xd4c90, 0xd4c94, 0xd4ce0, 0xd4ce4,
)

MEDIA_GLOBALS = (0xdf844, 0xdf85c, 0xdf87c)

MEDIA_IMPORTS = {
    0xdf840: "SMPEG_playAudioSDL",
    0xe0dd4: "SDL_CreateMutex",
    0xe0dd8: "SMPEG_new_rwops",
    0xe0ddc: "SMPEG_enableaudio",
    0xe0de0: "SMPEG_enablevideo",
    0xe0de4: "SMPEG_setvolume",
    0xe0de8: "Mix_QuerySpec",
    0xe0dec: "SMPEG_actualSpec",
    0xe0df0: "Mix_HookMusic",
    0xe0df8: "SMPEG_setdisplay",
    0xe0dfc: "SMPEG_stop",
    0xe0e00: "SMPEG_delete",
    0xe0e04: "SDL_DestroyMutex",
    0xe0e08: "SDL_DestroyTexture",
    0xe0e0c: "SMPEG_status",
    0xe0e10: "SMPEG_play",
    0xe0e14: "SDL_LockMutex",
    0xe0e1c: "SDL_UnlockMutex",
    0xe0e28: "SMPEG_pause",
    0xe0e30: "Mix_HookMusicFinished",
    0xe0e34: "Mix_HaltMusic",
    0xe0e38: "Mix_FreeMusic",
    0xe0e3c: "Mix_LoadMUS_RW",
    0xe0e40: "Mix_VolumeMusic",
    0xe0e44: "Mix_PauseMusic",
    0xe0e48: "Mix_Pause",
    0xe0e4c: "Mix_ResumeMusic",
    0xe0e50: "Mix_Resume",
    0xe0e54: "Mix_PlayMusic",
    0xe0e58: "Mix_LoadMUS",
    0xe0e5c: "Mix_PlayChannelTimed",
    0xe0e60: "Mix_Volume",
    0xe0e64: "Mix_SetPanning",
    0xe0e68: "Mix_HaltChannel",
    0xe0e6c: "Mix_FreeChunk",
    0xe0e70: "Mix_AllocateChannels",
    0xe0e74: "Mix_ChannelFinished",
    0xe0e78: "SDL_RWFromMem",
    0xe0e7c: "Mix_LoadWAV_RW",
    0xe0e98: "Mix_Quit",
    0xe0e9c: "Mix_Init",
    0xe0ea4: "SDL_AudioQuit",
    0xe0f00: "SDL_AudioInit",
    0xe0f04: "Mix_OpenAudio",
    0xe0f60: "SDL_GetNumAudioDrivers",
    0xe0f64: "SDL_GetCurrentAudioDriver",
    0xe0f6c: "SDL_GetAudioDriver",
}


def port_video_open(source, resumes):
    start = source.index("L_49860: RC_BLOCK")
    end = source.index("L_49960: RC_BLOCK", start)
    source = source[:start] + source[end:]
    source = replace_instructions(source, {
        0x49846: "", 0x4984e: "",
        0x4985c: "r0 = (uint32_t)swd_video_open(r4, r0, (int32_t)r6); goto L_49960;",
        0x49964: "", 0x49968: "",
    })
    source = source.replace("L_49964: RC_BLOCK(0x49964u);\n", "")
    stale = [int(address, 16) for address in re.findall(r"case 0x([0-9a-f]+)u:", source)
             if int(address, 16) != 0x4985c]
    resumes.update(address | 1 for address in stale)
    return source


def port_media_source(source, offset, native_resumes):
    resumes = set()
    if offset == 0x49834:
        source = port_video_open(source, resumes)
    changes = {}
    call = r"^  /\*([0-9a-f]+)\*/ r14 = B \+ 0x([0-9a-f]+)u; CALL\(swd_f_([0-9a-f]+),"
    for pc, resume, target in re.findall(call, source, flags=re.M):
        replacement = MIXER_CALLS.get(int(target, 16))
        if replacement:
            changes[int(pc, 16)] = replacement
            resumes.add(int(resume, 16))

    if offset == 0x49b38:
        changes[0x49b38] = "r3 = swd_video_is_open(r0);"
    if offset == 0x49b5c:
        changes[0x49bb6] = "r0 = swd_video_size();"
    if offset == 0x49dac:
        changes.update(dict.fromkeys((0x49df2, 0x49df4, 0x49df6), ""))
    if offset == 0x49e04:
        changes.update({
            0x49e40: "", 0x49e42: "",
            0x49e44: "Mix_FreeMusic(swd_entry_music(swd_music_entry(m + r4)));\n"
                     "swd_set_entry_music(swd_music_entry(m + r4), NULL);",
            0x49e5c: "{ Mix_Music* music = swd_load_music_path(r5); "
                     "swd_set_entry_music(swd_music_entry(m + r4), music); r0 = music != NULL; }",
            0x49e60: "", 0x49e62: "", 0x49e66: "", 0x49e6e: "",
        })
        resumes.update((0x49e49, 0x49e61, 0x49e67))
    if offset == 0x49ec8:
        changes.update({
            0x49ede: "", 0x49ee0: "",
            0x49ee2: "Mix_FreeMusic(swd_entry_music(swd_music_entry(m + r4)));",
            0x49ef2: "", 0x49ef4: "",
            0x49ef6: "Mix_FreeMusic(swd_entry_music(swd_music_entry(m + r4) + 1));",
        })
        resumes.update((0x49ee7, 0x49efb))
    if offset == 0x4a2f8:
        changes.update({
            0x4a3c0: "r0 = swd_sound_playback(m + r4)->chunk != NULL;",
            0x4a3c4: "swd_free_sound_playback(swd_sound_playback(m + r4));",
            0x4a3c8: "",
        })
        resumes.add(0x4a3c9)
    if offset == 0x4a414:
        changes.update({
            0x4a432: "r0 = swd_sound_playback(m + r5)->chunk != NULL;",
            0x4a436: "swd_free_sound_playback(swd_sound_playback(m + r5));",
            0x4a43e: "",
        })
        resumes.add(0x4a43b)
    if offset == 0x4a484:
        changes.update({
            0x4a4d6: "r0 = swd_sound_playback(m + r4)->chunk != NULL;",
            0x4a4da: "swd_free_sound_playback(swd_sound_playback(m + r4));",
            0x4a4de: "",
            0x4a566: "r0 = swd_sound_playback(m + r4)->chunk != NULL;",
            0x4a56a: "swd_free_sound_playback(swd_sound_playback(m + r4));",
            0x4a56e: "",
        })
        resumes.update((0x4a4df, 0x4a56f))
    if offset == 0x4a924:
        changes.update(dict.fromkeys((0x4a97e, 0x4a980, 0x4a982), ""))
        changes.update({
            0x4a9be: "r0 = sizeof(SwdSoundPlayback); NZ(r0);",
            0x4a9c8: "swd_sound_playback(m + r0)->chunk = NULL;",
        })
    if offset == 0x4aa6c:
        changes.update({
            0x4aada: "r0 = swd_sound_playback(m + r6)->chunk != NULL;",
            0x4aae0: "swd_free_sound_playback(swd_sound_playback(m + r6));",
            0x4aae6: "",
        })
        resumes.add(0x4aae5)
    if offset == 0x4ab5c:
        load = ("{ SwdSoundPlayback* record = swd_sound_playback(m + LD32(r13)); "
                "record->chunk = swd_load_sound_memory(r0, r1); r0 = record->chunk != NULL; }")
        changes.update({
            0x4ab6c: "r13 -= 8u; ST32(r13, r2);",
            0x4ac10: load,
            0x4ac14: "", 0x4ac16: "",
            0x4ac8c: load,
            0x4ac90: "", 0x4ac92: "",
        })
        resumes.update((0x4ac15, 0x4ac1b, 0x4ac91, 0x4ac97))
    if offset == 0x49f54:
        changes[0x49f58] = "r0 = (uint32_t)Mix_VolumeMusic(-1); EXIT(r14);"
    if offset == 0x4acac:
        changes.update({
            0x4acb0: "",
            0x4ace2: "goto L_4adc4;",
            0x4ace4: "",
            0x4acee: "",
            0x4acf0: "",
            0x4acfc: "r0 = (uint32_t)Mix_PlayChannelTimed(-1, swd_sound_playback(m + r6)->chunk, 0, -1);",
            0x4adc4: "r0 = r4; r2 = r6;",
            0x4adcc: "",
            0x4add2: "{ RC_TICK(); goto L_4adec; }",
        })
        resumes.add(0x4ad01)
    if offset == 0x4d898:
        source = port_audio_driver_logging(source, resumes)
    if offset == 0xb9cf4:
        changes.update({
            0xb9d4e: "", 0xb9d50: "", 0xb9d52: "swd_load_menu_sound(0, r0);",
            0xb9d56: "", 0xb9d5a: "", 0xb9d5e: "",
            0xb9d66: "", 0xb9d68: "", 0xb9d6a: "swd_load_menu_sound(1, r0);",
            0xb9d70: "",
        })
        resumes.update((0xb9d57, 0xb9d6f))
    if offset == 0xb9e40:
        changes.update(dict.fromkeys((0xb9e4a, 0xb9e5a, 0xb9e5c, 0xb9e5e, 0xb9e60, 0xb9e62, 0xb9e66,
                                      0xb9e68, 0xb9e6a, 0xb9e6c, 0xb9e6e, 0xb9e70, 0xb9e74, 0xb9e76), ""))
        changes[0xb9e58] = "swd_free_menu_sounds();"
        resumes.update((0xb9e67, 0xb9e75))
    if offset == 0xb9e94:
        changes.update(dict.fromkeys((0xba0e6, 0xba0e8, 0xba0ea, 0xba10e, 0xba110, 0xba112), ""))
        changes.update({0xba0ec: "swd_play_menu_sound(1);", 0xba114: "swd_play_menu_sound(1);"})
        resumes.update((0xba0f1, 0xba119))

    source = replace_instructions(source, changes)
    for resume in resumes:
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    native_resumes.update(resumes)
    return source


def port_audio_driver_logging(source, resumes):
    source = replace_instructions(source, {
        0x4e7ee: "swd_log_audio_drivers(); r3 = LD32((r11 + 0x0u)); goto L_4dc18;",
        0x4e812: "{ const char* driver = SDL_GetCurrentAudioDriver(); "
                 'if (driver) SDL_Log("Current audio driver: %s", driver); } '
                 "r3 = LD32((r11 + 0x0u)); goto L_4dc32;",
    })
    for first, last in ((0x4e7f2, 0x4e812), (0x4e816, 0x4e830), (0x4e918, 0x4e97a)):
        begin = source.index(f"L_{first:x}: RC_BLOCK")
        end = source.index(f"L_{last:x}: RC_BLOCK", begin)
        for label in re.findall(r"^L_([0-9a-f]+): RC_BLOCK", source[begin:end], flags=re.M):
            resumes.add(int(label, 16) | 1)
        source = source[:begin] + source[end:]
    return source
