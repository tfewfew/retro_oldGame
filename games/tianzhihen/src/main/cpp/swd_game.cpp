#include "swd_android.h"
#include "swd_font.h"
#include "swd_random.h"

#define SDL_MAIN_HANDLED
#include <SDL.h>

#include <cstdlib>
#include <ctime>
#include <cstring>
#include <stdexcept>

#include <android/log.h>

namespace swd {
namespace {
enum class GameFunction : Address {
    DebugLog = 0x2baed,
    SetGameMode = 0x2c0cd,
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
    WaitForGame = 0x52961,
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
constexpr Address kFileIO = 0x194a08;
constexpr Address kUseGbFont = 0x194a04;
constexpr Address kDefaultFont = 0xe1a48;
constexpr Address kBigFont = 0x11373c;
constexpr Address kCgFont = 0x1136cc;
constexpr Address kMenuFont = 0x11365c;
constexpr Address kNormalFont = 0x1135ec;
constexpr Address kGhost = 0x12b198;
constexpr Address kDisplay = 0x114754;
constexpr Address kMusic = 0x1137bc;
constexpr Address kExtPause = 0x129b81;
constexpr Address kInBackground = 0x129b80;
constexpr Address kSaveLoadMode = 0x191d18;
constexpr Address kUiMode = 0x1080ac;
constexpr Address kExtendMode = 0xeb688;
constexpr Address kExtFunc = 0xeb67c;
constexpr Address kExec = 0xeb678;
constexpr Address kEnvironmentPath = 0xd8d1c;
constexpr Address kChineseFont = 0xdbd04;
constexpr Address kTitleMusic = 0xdbd44;

constexpr Address kInitLog = 0xdbcf0;
constexpr Address kMainInitLog = 0xdbcf8;
constexpr Address kOtherInitLog = 0xdbd0c;
constexpr Address kExitLog = 0xdbd18;
constexpr Address kDisplayLog = 0xdbd20;
constexpr Address kMainLog = 0xdbd2c;
constexpr Address kSystemEntryLog = 0xdbd34;
constexpr Address kRootDialogLog = 0xdbd50;

enum class RootChoice : Address { NewGame = 1, LoadGame = 2, Exit = 5 };

Address Call(GameFunction function, std::initializer_list<Address> arguments = {}) {
    const auto entry = Invoke(swd_base + static_cast<Address>(function), arguments);
    if (!entry) {
        throw std::runtime_error("Tianzhihen game call failed");
    }
    return *entry;
}

template<class T>
std::byte* GameField(Address offset, bool writable) {
    auto* bytes = Mapped(swd_base + offset, sizeof(T), writable);
    if (!bytes) {
        throw std::runtime_error("Tianzhihen game field is unavailable");
    }
    return bytes;
}

template<class T>
T ReadField(Address offset) {
    T value{};
    std::memcpy(&value, GameField<T>(offset, false), sizeof(value));
    return value;
}

template<class T>
void WriteField(Address offset, T value) {
    std::memcpy(GameField<T>(offset, true), &value, sizeof(value));
}

void Log(Address category, Address message) {
    Call(GameFunction::DebugLog, {swd_base + category, swd_base + message});
}

void InitializeMenus() {
    for (const auto function : {GameFunction::SystemMenuInit, GameFunction::FightMenuInit,
            GameFunction::EquipmentInit, GameFunction::FightInit, GameFunction::MenuInit,
            GameFunction::GhostStuffInit, GameFunction::MagicInit, GameFunction::PropInit,
            GameFunction::BottleInit, GameFunction::BookInit, GameFunction::KernelInit}) {
        Call(function);
    }
}

void Cleanup(GameFunction function, std::initializer_list<Address> arguments = {}) noexcept {
    try {
        Call(function, arguments);
    } catch (const std::exception& failure) {
        __android_log_print(ANDROID_LOG_ERROR, "SwdGame", "Cleanup %x failed: %s",
                            static_cast<Address>(function), failure.what());
    }
}

struct GameResources {
    ~GameResources() {
        if (display) {
            Cleanup(GameFunction::DestroyMusic, {swd_base + kMusic});
            for (const auto offset : {kNormalFont, kMenuFont, kCgFont, kBigFont}) {
                if (auto* font = Mapped(swd_base + offset, 0x70, true)) {
                    swd_font_release_owner(reinterpret_cast<std::uint8_t*>(font));
                }
            }
            for (const auto function : {GameFunction::PropFree, GameFunction::BottleFree,
                    GameFunction::BookFree, GameFunction::EquipmentFree, GameFunction::MenuFree,
                    GameFunction::FreeOrganization}) {
                Cleanup(function);
            }
            Cleanup(GameFunction::DisplayQuit, {swd_base + kDisplay});
        }
        if (string_database) {
            Cleanup(GameFunction::StringDbFree);
        }
        if (files) {
            Cleanup(GameFunction::DestroyFileIO, {swd_base + kFileIO});
            // Static cFILE instances in reverse construction order.
            for (const auto offset : {0x194530, 0x12dc08, 0x108190, 0x10820c, 0x108288,
                                     0x108304, 0x108380, 0x1083fc, 0x108478, 0x1084f4}) {
                Cleanup(GameFunction::DestroyFile, {swd_base + offset});
            }
        }
    }

    bool files = false;
    bool string_database = false;
    bool display = false;
};

struct GameThread {
    ~GameThread() {
        if (started) {
            Cleanup(GameFunction::ReleaseGame);
        }
    }
    bool started = false;
};

void RunRootDialog() {
    GameThread thread;
    for (;;) {
        Call(GameFunction::SetGameMode, {0});
        WriteField(kExtPause, std::uint8_t{0});
        WriteField(kInBackground, std::uint8_t{1});
        Log(kMainLog, kRootDialogLog);
        Call(GameFunction::RootDialogInit);
        const auto choice = static_cast<RootChoice>(
            Call(GameFunction::RootDialogChoice, {ReadField<Address>(kDisplay)}));
        if (choice == RootChoice::Exit) {
            break;
        }
        if (choice == RootChoice::NewGame || choice == RootChoice::LoadGame) {
            WriteField(kExtPause, std::uint8_t{1});
            WriteField(kInBackground, std::uint8_t{0});
            if (!thread.started) {
                Call(GameFunction::WakeGame);
                thread.started = true;
            }
            if (choice == RootChoice::NewGame) {
                WriteField(kSaveLoadMode, 3);
                WriteField(kUiMode, 0);
                WriteField(kExtendMode, 3);
                WriteField(kExtFunc, 1);
                WriteField(kExec, 1);
                Call(GameFunction::GameExtensionInit);
            }
        }
        if (Call(GameFunction::WaitForGame) != 0) {
            break;
        }
    }
}
}  // namespace

int RunGame() {
    GameResources resources;
    SDL_SetMainReady();
    Log(kInitLog, kMainInitLog);
    Call(GameFunction::FileInit, {swd_base + kFileIO});
    resources.files = true;
    Call(GameFunction::Big5Init);
    Call(GameFunction::StringDbInit);
    resources.string_database = true;
    Call(GameFunction::FileInitPaths, {swd_base + kFileIO});
    Call(GameFunction::CheckSystemCopyFile);
    if (ReadField<int>(kUseGbFont) == 1) {
        WriteField(kDefaultFont, swd_base + kChineseFont);
    }
    if (Call(GameFunction::MakeEnvFile, {swd_base + kEnvironmentPath}) != 0) {
        return 0;
    }

    Log(kInitLog, kOtherInitLog);
    InitializeMenus();
    Call(GameFunction::GhostInit, {swd_base + kGhost});
    const auto window_title = Call(GameFunction::GetString, {1});
    const auto utf8_title = Call(GameFunction::AnsiToUtf8, {window_title});
    if (Call(GameFunction::DisplayInit, {swd_base + kDisplay, utf8_title, 48}) == 0) {
        Log(kExitLog, kDisplayLog);
        return 2;
    }
    resources.display = true;

    Log(kMainLog, kSystemEntryLog);
    ::srand48(static_cast<Address>(std::time(nullptr)));
    SeedRandom(static_cast<std::uint32_t>(std::time(nullptr)));
    WriteField(kExtPause, std::uint8_t{1});
    Call(GameFunction::KeyMappingSetup);
    Call(GameFunction::MachineCheck);
    Call(GameFunction::FlagOff, {18});
    if (Call(GameFunction::HasSave) != 0) {
        Call(GameFunction::FlagOn, {18});
    }
    Call(GameFunction::FontSetup, {swd_base + kBigFont, 24, ReadField<Address>(kDefaultFont)});
    const auto music_path = Call(GameFunction::GetMusicPath, {swd_base + kFileIO, swd_base + kTitleMusic});
    Call(GameFunction::AddPlayList, {swd_base + kMusic, music_path, 10, 0, 1});
    Call(GameFunction::SetPlayMode, {swd_base + kMusic, 1, 1, 16});

    RunRootDialog();
    return 0;
}
}  // namespace swd
