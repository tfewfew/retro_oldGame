#include "swd_aot.h"
#include "swd_display.h"
#include "swd_files.h"
#include "swd_font.h"
#include "swd_game_objects.h"
#include "swd_game_state.h"
#include "swd_input.h"
#include "swd_map_objects.h"
#include "swd_menu_button.h"
#include "swd_media.h"
#include "swd_random.h"
#include "swd_runtime.h"

#define SDL_MAIN_HANDLED
#include <SDL.h>

#include <cstdlib>
#include <ctime>
#include <stdexcept>

#include <android/log.h>

extern "C" {
SwdGameState swd_game_state{};
SwdScriptTrace swd_script_trace{};
char* swd_script_blocked_messages[SWD_SCRIPT_BLOCKED_MESSAGE_COUNT]{};
uint8_t* wpPicLinePtr = nullptr;
uint8_t* wpPicLineStart = nullptr;
uint32_t xSlopeFactor = 0;
const char* swd_traditional_font_name = nullptr;
const char* swd_default_font_name = nullptr;
}

namespace swd {
namespace {
enum class GameFunction : Address {
    Big5Init = 0x2fcd5,
    StringDbInit = 0x305ed,
    StringDbFree = 0x2fecd,
    AnsiToUtf8 = 0x2f7b5,
    GetString = 0x30489,
    KernelInit = 0x30cc1,
    FlagOn = 0x3109d,
    FlagOff = 0x310c9,
    AddPlayList = 0x49e05,
    DestroyMusic = 0x49f21,
    SetPlayMode = 0x4a0c5,
    DisplayQuit = 0x4b549,
    DisplayInit = 0x4d899,
    CheckSystemCopyFile = 0x4fcad,
    GameLoop = 0x52961,
    FightInit = 0x57301,
    FreeOrganization = 0x87f45,
    HasSave = 0x99681,
    GameExtensionInit = 0x9bb31,
    GhostStuffInit = 0x9cd09,
    GhostInit = 0x9df41,
    MenuInit = 0x9f265,
    MenuFree = 0x9f355,
    BookInit = 0xa2451,
    BookFree = 0xa2745,
    BottleInit = 0xa3e11,
    BottleFree = 0xa3f35,
    EquipmentInit = 0xa676d,
    EquipmentFree = 0xa67a5,
    MagicInit = 0xac035,
    PropInit = 0xae9a1,
    PropFree = 0xaeb9d,
    SystemMenuInit = 0xb41b1,
    ReleaseGame = 0xb9211,
    MachineCheck = 0xb99c1,
    WakeGame = 0xb9c35,
    RootDialogInit = 0xb9cf5,
    RootDialogChoice = 0xb9e95,
    FightMenuInit = 0x7354d,
    FontSetup = 0xcd55d,
    MakeEnvFile = 0xcf09d,
    KeyMappingSetup = 0xcf871,
    FileInit = 0xcfd7d,
    FileInitPaths = 0xcfefd,
    DestroyFileIO = 0xcfd65,
    DestroyFile = 0x2e865,
    GetMusicPath = 0xd0221,
};

// Locations in the pinned game data still accessed by translated callers.
constexpr Address kTraditionalFont = 0xd93b0;
constexpr Address kEnvironmentPath = 0xd8d1c;
constexpr Address kChineseFont = 0xdbd04;
constexpr Address kTitleMusic = 0xdbd44;

enum class RootChoice : Address { LoadGame = SWD_ROOT_LOAD_GAME, NewGame = SWD_ROOT_NEW_GAME, Exit = 5 };

using Argument = GameCode::Argument;

std::uint32_t Call(GameCode& code, GameFunction function, std::initializer_list<Argument> arguments = {}) {
    return code.Call(static_cast<Address>(function), arguments);
}

std::byte* CallPointer(GameCode& code, GameFunction function, std::initializer_list<Argument> arguments) {
    return ToNativePointer(Call(code, function, arguments));
}

Argument StaticObjectArgument(Address offset) {
    return Argument::Pointer(ToNativePointer(swd_base + offset));
}

void Log(const char* category, const char* message) {
    __android_log_print(ANDROID_LOG_DEBUG, "SWD3E DebugLog", "%s - %s\r\n", category, message);
}

void InitializeMenus(GameCode& code) {
    for (const auto function : {GameFunction::SystemMenuInit, GameFunction::FightMenuInit,
            GameFunction::EquipmentInit, GameFunction::FightInit, GameFunction::MenuInit,
            GameFunction::GhostStuffInit, GameFunction::MagicInit, GameFunction::PropInit,
            GameFunction::BottleInit, GameFunction::BookInit, GameFunction::KernelInit}) {
        Call(code, function);
    }
}

void Cleanup(GameCode& code, GameFunction function, std::initializer_list<Argument> arguments = {}) noexcept {
    try {
        Call(code, function, arguments);
    } catch (const std::exception& failure) {
        __android_log_print(ANDROID_LOG_ERROR, "SwdGame", "Cleanup %x failed: %s",
                            static_cast<Address>(function), failure.what());
    }
}

struct GameResources {
    ~GameResources() {
        swd_clear_map_role_draw_rows();
        swd_clear_map_roles();
        swd_release_system_menu_tabs();
        swd_release_battle_command_buttons();
        swd_release_menu_button(&swd_battle_auto_button);
        swd_release_menu_button(&swd_battle_retreat_button);
        swd_release_menu_button(&swd_root_new_game_button);
        swd_release_menu_button(&swd_root_load_game_button);
        if (display) {
            Cleanup(code, GameFunction::DestroyMusic, {Argument::Pointer(swd_music_manager)});
            for (auto* font : {swd_normal_font, swd_menu_font, swd_interface_font, swd_large_font}) {
                if (font) {
                    swd_font_release_owner(reinterpret_cast<std::uint8_t*>(font));
                }
            }
            for (const auto function : {GameFunction::PropFree, GameFunction::BottleFree,
                    GameFunction::BookFree, GameFunction::EquipmentFree, GameFunction::MenuFree,
                    GameFunction::FreeOrganization}) {
                Cleanup(code, function);
            }
            Cleanup(code, GameFunction::DisplayQuit);
        } else {
            swd_clear_menu_common_images();
        }
        if (string_database) {
            Cleanup(code, GameFunction::StringDbFree);
        }
        if (files) {
            Cleanup(code, GameFunction::DestroyFileIO, {Argument::Pointer(swd_file_paths->working)});
            for (const auto* file : {swd_auxiliary_file, swd_mechu_animation_file, swd_pixel_mapping_file, swd_talk_file,
                                     swd_path_file, swd_lmf_file, swd_role_file}) {
                Cleanup(code, GameFunction::DestroyFile, {GameCode::Argument::Pointer(file)});
            }
        }
        swd_heap_release(swd_file_paths);
        swd_file_paths = nullptr;
        ReleaseBattleParticipants();
    }

    GameCode& code;
    bool files = false;
    bool string_database = false;
    bool display = false;
};

struct ActiveGame {
    ~ActiveGame() {
        if (started) {
            Cleanup(code, GameFunction::ReleaseGame);
        }
    }
    GameCode& code;
    bool started = false;
};

void RunRootDialog(GameCode& code) {
    ActiveGame game{code};
    for (;;) {
        swd_update_game_mode(0);
        SWD_GAME_WRITE(extension_paused, 0);
        SWD_GAME_WRITE(in_background, 1);
        Log("main", "RootDialog start.");
        Call(code, GameFunction::RootDialogInit);
        swd_set_root_menu_active(1);
        const auto choice = static_cast<RootChoice>(Call(code, GameFunction::RootDialogChoice));
        swd_set_root_menu_active(0);
        if (choice == RootChoice::Exit) {
            break;
        }
        if (choice == RootChoice::NewGame || choice == RootChoice::LoadGame) {
            SWD_GAME_WRITE(extension_paused, 1);
            SWD_GAME_WRITE(in_background, 0);
            if (!game.started) {
                Call(code, GameFunction::WakeGame);
                game.started = true;
            }
            if (choice == RootChoice::LoadGame) {
                SWD_GAME_WRITE(save_load_mode, 3);
                SWD_GAME_WRITE(ui_mode, 0);
                SWD_GAME_WRITE(extension_mode, 3);
                SWD_GAME_WRITE(extension_function, 1);
                SWD_GAME_WRITE(extension_running, 1);
                Call(code, GameFunction::GameExtensionInit);
            }
        }
        if (Call(code, GameFunction::GameLoop) != 0 || game.started) {
            break;
        }
    }
}
}  // namespace

int RunGame() {
    SDL_SetMainReady();
    InitializeGameStorage();
    swd_traditional_font_name = reinterpret_cast<const char*>(ToNativePointer(swd_base + kTraditionalFont));
    swd_default_font_name = swd_traditional_font_name;
    GameCode code;
    GameResources resources{code};
    InitializeGameObjects();
    ApplyPendingVolume();
    Log("init", "main init");
    Call(code, GameFunction::FileInit, {Argument::Pointer(swd_file_paths->working)});
    resources.files = true;
    Call(code, GameFunction::Big5Init);
    Call(code, GameFunction::StringDbInit);
    resources.string_database = true;
    Call(code, GameFunction::FileInitPaths, {Argument::Pointer(swd_file_paths->working)});
    Call(code, GameFunction::CheckSystemCopyFile);
    if (SWD_GAME_READ(use_gb_font) == 1) {
        swd_default_font_name = reinterpret_cast<const char*>(ToNativePointer(swd_base + kChineseFont));
    }
    if (Call(code, GameFunction::MakeEnvFile, {StaticObjectArgument(kEnvironmentPath)}) != 0) {
        return 0;
    }

    Log("init", "other init");
    InitializeMenus(code);
    Call(code, GameFunction::GhostInit, {Argument::Pointer(swd_current_ghost)});
    const auto* window_title = CallPointer(code, GameFunction::GetString, {1});
    const auto* utf8_title = CallPointer(code, GameFunction::AnsiToUtf8, {Argument::Pointer(window_title)});
    if (Call(code, GameFunction::DisplayInit, {0, Argument::Pointer(utf8_title), 48}) == 0) {
        Log("Exit", "SS2D init");
        return 2;
    }
    resources.display = true;

    Log("main", "Systen Entry");
    ::srand48(static_cast<Address>(std::time(nullptr)));
    SeedRandom(static_cast<std::uint32_t>(std::time(nullptr)));
    SWD_GAME_WRITE(extension_paused, 1);
    Call(code, GameFunction::KeyMappingSetup);
    Call(code, GameFunction::MachineCheck);
    Call(code, GameFunction::FlagOff, {18});
    if (Call(code, GameFunction::HasSave) != 0) {
        Call(code, GameFunction::FlagOn, {18});
    }
    Call(code, GameFunction::FontSetup, {Argument::Pointer(swd_large_font), 24, Argument::Pointer(swd_default_font_name)});
    const auto* music_path = CallPointer(code, GameFunction::GetMusicPath,
                                        {Argument::Pointer(swd_file_paths->working), StaticObjectArgument(kTitleMusic)});
    Call(code, GameFunction::AddPlayList, {Argument::Pointer(swd_music_manager), Argument::Pointer(music_path), 10, 0, 1});
    Call(code, GameFunction::SetPlayMode, {Argument::Pointer(swd_music_manager), 1, 1, 16});

    RunRootDialog(code);
    return 0;
}
}  // namespace swd
