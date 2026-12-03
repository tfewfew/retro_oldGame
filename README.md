# retro_oldGame

Android 怀旧游戏菜单，应用包名为 `com.softstar.swd3e`。在菜单选择游戏后再启动对应的运行器。菜单只打开本地游戏和已安装的运行器，获取地址见下表。维护和发布约定见 [AGENTS.md](AGENTS.md)。

## 游戏与模块

| 游戏 | Gradle 模块 | 已拆检的运行器和数据 |
| --- | --- | --- |
| 轩辕剑叁外传 天之痕 | `:games:tianzhihen` | 现有 Android 版在独立进程中打开本地 OBB。 |
| 轩辕剑壹、贰，金庸群侠传（1996 DOS 版） | `:games:dos` | 共用 [WhereQ-DOSBox 1.0.0.23](https://github.com/whereq/whereq-dosbox/releases/tag/v1.0.0.23)，包名 `com.whereq.dosbox`，从菜单导入各自的 DOS ZIP。 |
| 轩辕剑叁 云和山的彼端、仙剑奇侠传二、新仙剑奇侠传（2001 重制版）、新绝代双骄一代、贰、叁、明月孤星、前传 | `:games:windows` | 共用 [Bannerlator 3.3.1 Standard](https://github.com/The412Banner/Bannerlator/releases/tag/3.3.1)，包名 `com.winlator.banner`，各自保存导出的快捷方式路径。 |
| 手绢2000（Handkerchief） | `:games:windows` | 使用同一个 Bannerlator 安装，启动原版 Windows 游戏的 `HDKWIN.EXE`。 |
| 仙剑奇侠传 | `:games:pal1` | 主 APK 内置 ARMv7 和 ARM64 [SDLPAL 2.0](https://cloudsmith.io/~sdlpal/repos/sdlpal/packages/detail/raw/Android/v2026-11-14-g0ab1a41/)，点击后在 `:pal1` 进程加载当前 ABI 的引擎。Android 5.0 以前的设备仍可调用已安装的 Android 版本。 |
| 仙剑奇侠传三 | `:games:pal3` | [Pal3.Unity 0.78](https://github.com/0x7c13/Pal3.Unity/releases/tag/v0.78)，Android ZIP 中的 `PAL3.apk` 包名为 `com.Jackil.PAL3`，使用原版 PC 数据。 |

### 数据放置

- **轩辕剑壹、贰，金庸群侠传**。按 WhereQ 的格式准备各自的 ZIP，把游戏文件和入口 `PLAY.BAT` 放入 ZIP 根目录。在菜单选游戏并点“导入 ZIP”，然后在 WhereQ 里点 Play。此后可用“打开 DOSBox”进入已导入的游戏列表。金庸群侠传的 `PLAY.BAT` 可直接调用本地游戏程序 `Z.EXE`，旧社区包里的 BBS 宣传启动器和宣传画面可从测试 ZIP 去掉。 [WhereQ 游戏包示例](https://github.com/whereq/whereq-dosbox/tree/v1.0.0.23/examples/game-bundle)
- **Windows 游戏**。在 Bannerlator Standard 安装一个适合设备的 Wine 组件，再配置本地 Windows 游戏，分别创建并导出快捷方式。把导出的 `.desktop` 放在共享存储，首次从对应游戏菜单启动时填入完整路径。以后直接启动，可长按游戏卡片或用手柄 X 键更换路径。新仙剑奇侠传使用 `Palgame.exe`。各自保留游戏数据、音视频、运行库、设置和存档，整理本地数据时可去掉注册和下载站链接、宣传图片、攻略、修改器及额外原声合集。 [Bannerlator 前端接入](https://github.com/The412Banner/Bannerlator/blob/3.3.1/marcescence-frontends.md) · [新仙剑奇侠传](https://store.steampowered.com/app/695630/)
- **手绢2000**。保留原版 `HDKWIN.EXE` 和 `BITMAP`、`SYSTEM`、`USER`、`WAV` 目录。将游戏放到 Bannerlator 容器 `C:` 盘的 `HDKWIN` 目录，快捷方式指向其中的 `HDKWIN.EXE`。已查到的开源移植面向 Switch 和 PS Vita，均需自备原版游戏文件。 [Windows 版归档](https://archive.org/details/handkerchief_untouched) · [Switch 移植](https://github.com/lsyymmilo/Handkerchief2000-NX) · [PS Vita 移植](https://github.com/IvandersonBordin/handkerchief-vita)
- **仙剑一**。将原版数据放在 `Download/PalDos1Data/` 可直接从菜单进入。自定义目录可长按卡片或按 X 键填写路径。游戏配置和存档沿用该目录。 [SDLPAL 入门说明](https://github.com/sdlpal/sdlpal/wiki/Getting-Started_CHS)
- **仙剑三**。安装 Android ZIP 中的 `PAL3.apk` 后，把原版目录命名为 `PAL3`，放进运行器的 `Android/data/com.Jackil.PAL3/files/`。 [Pal3.Unity 游戏数据说明](https://github.com/0x7c13/Pal3.Unity/tree/v0.78#%E5%A6%82%E4%BD%95%E5%9C%A8%E7%BB%88%E7%AB%AF%E8%AE%BE%E5%A4%87%E4%B8%8A%E8%BF%90%E8%A1%8C%E6%B8%B8%E6%88%8F)

### 新绝代双骄系列

在游戏库的“新绝代双骄系列”分区配置各自的 Bannerlator 快捷方式。一代可以直接沿用此前配置的路径。根据手头的 Windows 版本确认游戏目录和入口文件。整理叁代时保留 `UpDataChs1.dat`、`UpData1.dat` 或 `UpdataSP.dat` 等当前版本用到的剧情数据，其中包含对话、事件和地图修正。

| 游戏 | Windows 入口示例 |
| --- | --- |
| [新绝代双骄 一代](https://www.uj.com.tw/uj/Games/GamesContent.aspx?p=22) | DVD 加强版的 `TTHDVD.exe`。 |
| [新绝代双骄贰](https://www.uj.com.tw/uj/Games/GamesContent.aspx?p=21) | 简体版的 `TTH2Chs.exe`。同卡片可配置贰代加强版的 `TTH2SPChs.exe`。 |
| [新绝代双骄叁](https://www.uj.com.tw/uj/Games/GamesContent.aspx?p=15) | 繁体 v1.3.2 DVD SP 可直接使用 `Tth3SP.exe`，在游戏里选“重新游戏”进入本篇。早期本体的 `Tth3.exe` 或 `Tth3Chs.exe` 需按相应发行版完成原版安装登记。 |
| [新绝代双骄叁 明月孤星](https://web.uj.com.tw/uj/game/tth3/tth3sp.htm) | 选择支持离线运行的资料片版本，指向 `Tth3SP.exe`。本体与资料片可使用同一个完整安装的游戏目录。 |
| [新绝代双骄前传](https://www.uj.com.tw/uj/Games/GamesContent.aspx?p=40) | `TTHZ.exe`。安装《云海仙境》后仍使用前传入口。 |

GT78-VN 上的“新绝代双骄叁”和“明月孤星”两个快捷方式共用一个繁体 DVD SP 游戏目录和存档。首次游玩本篇时选“重新游戏”，如无二代结局存档，在继承提示选“否”。本篇通关后可用同一套安装读取结局存档进入资料片。 [实测版本来源](https://www.32r.com/soft/35915.html) · [资料片说明](https://web.uj.com.tw/uj/game/tth3/tth3sp.htm)

### 旧版 Windows 游戏在掌机上的配置

GT78-VN 上用同一个 Bannerlator 容器测试《新仙剑奇侠传》《新绝代双骄》和《手绢2000》，容器配置为 Wine 9.20 x86_64 和 X11。游戏目录放在容器的 `C:` 盘，导出的 `.desktop` 放在 Android 共享存储供菜单读取。《新仙剑奇侠传》通过共享存储映射的 `D:` 盘启动时，Wine 在进入游戏画面时有文件映射错误。 [Wine 9.20 组件](https://github.com/The412Banner/winlator-contents/releases/tag/wine-v1)

这组测试复用 32 位 cnc-ddraw 7.1.0.0。将 `ddraw.dll` 放在游戏程序旁，`ddraw.ini` 的 `[ddraw]` 节设 `renderer=gdi`，快捷方式设 `WINEDLLOVERRIDES=ddraw=n,b`。《手绢2000》的实测配置为 640×480，且 cnc-ddraw 设 `windowed=true`、`border=false`。《新绝代双骄》系列保留 `Redist` 下的 Miles 音频组件。如果《新仙剑奇侠传》的备份带有 `Music/DECMP3.BAT`，先按其中的文件清单将对应曲目转为 WAV，再复制游戏目录。 [cnc-ddraw 发布页](https://github.com/FunkyFr3sh/cnc-ddraw/releases/tag/v7.1.0.0)

| 掌机测试 | 结果 |
| --- | --- |
| 金庸群侠传 | 从菜单导入精简 ZIP，启动后直接进入游戏标题，可打开角色创建。 |
| 新仙剑奇侠传 | 从菜单启动，800×600 下可开始新游戏并进入李逍遥的开场剧情。 |
| 新绝代双骄 DVD 加强版 v1.3 | 从菜单启动并进入主菜单，选择“快速进入”时回到游戏库。 |
| 新绝代双骄贰 v1.4 | 从菜单启动，能选角色、选造型并进入开场剧情。GT78-VN 的 800×600、cnc-ddraw GDI 配置在开场出现局部黑块。 |
| 新绝代双骄叁 繁体 v1.3.2 DVD SP | 断网启动，跳过二代存档承接，完成开场问答并进入本篇客栈剧情。无需输入序号。较早的简体 v1.1.0 测试包会在启动时弹出 `CDKeyString`。 |
| 新绝代双骄叁 明月孤星 v1.3.2 DVD SP | 去掉外置聊天室和更新组件后可进入标题菜单。资料片流程需本篇结局存档，尚未验证。 |
| 新绝代双骄前传 云海仙境 v2.0.0.0.5 | 游戏放在容器 `C:` 盘，800×600 和 cnc-ddraw GDI 下可进入标题菜单，开始新游戏后进入开场剧情。 |
| 手绢2000 | 英文原版从菜单启动，可开新游戏进入金鱼领地，方向键移动有效，确认退出后回到游戏库。 |

### 原生库与复用

`:engines:legacy-sdl` 提供《天之痕》使用的 32 位 ARM SDL2 运行库。仙剑一在同一 APK 的独立进程中加载 SDL3 和 `libpal1.so`，后者来自 SDLPAL Android 发布包中对应 ABI 的 `libmain.so`，文件名用于与其他引擎隔离。JNI 桥接代码对应 [SDLPAL 0ab1a41](https://github.com/sdlpal/sdlpal/tree/0ab1a41745318b486c7256c4a1af40655dd42aa2) 和 [SDL cfd3fe1](https://github.com/sdlpal/SDL/tree/cfd3fe1e3552e6aa0a497db0a1c3f3a09ad82d71)，许可证随 APK 打包。

WhereQ 使用 `libdosbox.so`，Pal3.Unity 使用 Unity IL2CPP，Bannerlator 使用 ARM64 Wine 运行环境。三个 DOS 游戏共用 WhereQ 安装，Windows 游戏共用同一个 Bannerlator 安装。这三个运行器当前仍各自安装。主 APK 同时打包 32 位和 64 位 ARM 库。默认安装让包内 Activity 进程优先使用 32 位 ARM，以便启动《天之痕》。构建只允许本地游戏文件需要的两项存储权限。

GT78-VN 的 Android 12 上，独立双 ABI 原型用应用自身 UID 从 64 位重启到 32 位进程，并加载了同一 APK 中的 32 位库。重启移除了原 Activity，Android 拦截了新进程自动打开界面的请求。另一项测试使用 32 位界面进程启动同 UID 的 64 位子进程。界面保持前台，子进程成功从同一 APK 加载 ARM64 库。该测试验证了原生库加载，Windows 运行器仍需接入图形、音频和输入。 [Android 12 进程启动实现](https://android.googlesource.com/platform/frameworks/base/+/android-12.0.0_r34/services/core/java/com/android/server/am/ActivityManagerService.java)

可按 ABI、文件名和 SHA-256 比较 APK 原生库。

```powershell
py -3 tools/compare_apk_engines.py C:\path\to\game.apk
```

同名库的字节可能不同。例如 SDLPAL 和 Pal3.Unity 的 `libmain.so`，以及 Winlator 和 Bannerlator 的 `libwinlator.so` 都不能互换。Winlator 11.2 的显示 Activity 未对外公开，因此 Windows 模块使用已验证支持 `shortcut_path` 的 Bannerlator Standard。

## 构建和安装

用 Android Studio 打开仓库根目录，Gradle JDK 选用 JDK 21。SDK 需要 Android API 36 和 Build Tools 36.1.0。

```powershell
.\gradlew.bat :app:assembleDebug
```

签名 APK 位于 `app/build/outputs/apk/debug/app-debug.apk`。默认使用 Android 的 debug keystore。覆盖安装此前的本地开发版时，在未跟踪的 `local.properties` 中配置原证书。如果其口令和 Android 默认调试口令不同，在构建时通过环境变量 `RETRO_SIGNING_STORE_PASSWORD` 提供。

```properties
retro.signingStore=C:/path/to/swd3e-dev-signing.p12
retro.signingAlias=swd3e-dev
```

用 Android Studio 的 Run 或以下命令安装。

```powershell
.\gradlew.bat :app:installDebug
```

验证 ARM64 时可改变主 APK 的 ABI 优先级。在 ARM64 设备上，此构建从选游界面启动 64 位仙剑一，《天之痕》卡片会提示需要 32 位进程。需要用 Android Studio 或 JDWP 附加时，再传入 `'-Pretro.debuggable=true'`。用默认安装命令覆盖即可恢复 32 位优先。

```powershell
.\gradlew.bat :app:installDebug '-Pretro.prefer32BitAbi=false'
```

GT78-VN 实测 ARM64 内置《仙剑一》可开始新故事、推进对话并返回选游界面。外置 ARM64 WhereQ-DOSBox 可启动《轩辕剑壹》《轩辕剑贰》《金庸群侠传》。外置 ARM64 Bannerlator 的七个已配置快捷方式均能启动各自的 Windows 进程。外置 ARM64 Pal3.Unity 能进入原版数据目录选择界面。掌机缺少《仙剑三》原版数据，以及《轩辕剑叁 云和山的彼端》和《仙剑二》的快捷方式和已配置游戏数据。

从菜单进入《天之痕》前，将自己持有的 `main.56.com.softstar.swd3e.obb` 放在设备的 `Android/obb/com.softstar.swd3e/` 下。首次打开这款游戏或更换 OBB 后会在本地校验文件。已有的 `Download/SWD3E` 存档路径和游戏内的存档位置选项继续可用。
