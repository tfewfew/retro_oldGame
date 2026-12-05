# retro_oldGame

Android ARM64 怀旧游戏库。只安装一个 `com.softstar.swd3e` APK，从游戏库选择游戏时才加载对应引擎。当前构建面向 Android 9 及以上设备。

游戏退出后结束运行器进程并返回游戏库。再次选择游戏时会启动新进程。

单 APK 的模块、引擎复用、裁剪和数据目录见 [单 APK 集成记录](docs/single-apk-integration.md)。

## 导入游戏库

本机的游戏库压缩包放在 `libraries/`。

首次打开 APK 时，可以选择游戏库 ZIP，也可以通过「游戏目录」指定设备上已准备好的目录。进入「设置 → 游戏目录」可查看或更改路径。应用确认目录可读取和写入后保存设置。选择已解压的游戏库目录即可使用，也可以直接指定包含各游戏 ID 子目录的文件夹。

通过「设置 → 导入游戏库」选择 ZIP 时，文件解压到当前游戏目录。默认使用应用的 `Android/data/com.softstar.swd3e/files/game-library/v1/`。APK 支持但缺少数据的游戏会补齐文件，APK 暂不支持的游戏会跳过。已有可用数据的游戏会询问是否覆盖，可逐项选择。确认后用 ZIP 替换本机同名文件，原文件备份到当前游戏目录的 `backups/`，仅本机有的文件继续保留。导入后直接点游戏卡片启动。缺少文件的游戏卡片会显示「无游戏文件」。

| 游戏 | APK 内的运行器 | ZIP 内数据 |
| --- | --- | --- |
| 轩辕剑壹、贰，金庸群侠传 | WhereQ-DOSBox 1.0.0.23 | `swd1`、`swd2`、`jinyong` 的根目录放 `PLAY.BAT` 和对应数据。轩辕剑贰使用黄金纪念版。 |
| 轩辕剑叁外传 天之痕 | ARM64 静态转译引擎与 Android 兼容层 | `tianzhihen/main.56.com.softstar.swd3e.obb` |
| 仙剑奇侠传 | SDLPAL 2.0 | `pal1` 内放原版 MKF、DAT 和其他数据。 |
| 仙剑奇侠传三 | Pal3.Unity 0.78 | `pal3` 内放原版 `basedata`、`music`、`scene` 等数据目录，必需 CPK 文件路径使用小写。 |
| 轩辕剑叁、仙剑二、新仙剑、新绝代双骄系列、手绢2000 | Winlator 11.2 | 各自目录内放可启动的 Windows 程序及相邻资源。新绝代双骄叁和明月孤星共用 `twin_heroes_3`，资料片需要本篇结局档。 |

打包时，把游戏放进同一个工作目录的 `games/<游戏 ID>/`。游戏 ID 和必需文件见 [APK 游戏库清单](app/src/main/assets/game-library.json)。从仓库运行以下命令生成 ZIP 和工作目录中的 `manifest.json`。

```powershell
python tools/package_game_library.py C:/path/to/game-library C:/path/to/RetroOldGame-Library-v1.zip
```

ZIP 的根目录包含 `manifest.json` 和 `games/`。清单记录文件格式版本、APK 支持的游戏库版本和各游戏的文件数量与解压大小。可在同一游戏库版本增补新游戏。调整现有游戏的数据契约时，同时调整 APK 清单和打包版本。

## 操作设置

在游戏库打开「设置 → 操作设置」，选择游戏后点选「确认」「取消」「移动」等动作，按下并松开要绑定的手柄按钮或键盘按键。每个游戏独立保存，启动时自动应用，也可以恢复该游戏的默认设置。原始键位和资料来源见 [游戏原始键位](docs/game-keyboard-controls.md)。

## 构建

使用 JDK 21、Android API 36 和 Build Tools 36.1.0。初始化钉定的 Winlator 源码子模块，并按 [《天之痕》源码构建](games/tianzhihen/README.md) 配置 NDK 后构建。

```powershell
git submodule update --init
.\gradlew.bat :app:assembleDebug
```

唯一的安装产物是 `app/build/outputs/apk/debug/app-debug.apk`。产物包含运行器，原版游戏数据通过配套 ZIP 导入。Gradle 从上游固定发布包提取 Unity 和 Winlator 运行所需的组件，并校验 SHA-256。已经下载的原始 APK 可以分别放在本地的 `.local/community/PAL3.apk` 和 `.local/community/winlator.apk`。这些文件仅用于构建。

APK 有本地数据读写权限。Windows 运行器的 Wine 控制和 MIDI 使用本机回环套接字，因此还声明 Android 网络权限。工程补丁移除了 Winlator 的在线组件下载、在线手柄配置、推广入口和前台保活服务。

本地构建可通过 `'-Pretro.debuggable=true'` 打开 Android 调试。验证 Pal3.Unity 时使用默认构建，其上游 JNI 调用会触发调试构建的 CheckJNI 检查。

## 既有掌机验证

统一导入功能加入前，GT78-VN 已从主 APK 启动《仙剑一》和三个 DOS 游戏。内置 Wine 已启动《新仙剑奇侠传》《手绢2000》及五个《新绝代双骄》条目的 Windows 进程。《仙剑三》的包内 Unity 已启动到原版数据选择界面。设备还缺少《仙剑三》的原版数据，以及《轩辕剑叁 云和山的彼端》和《仙剑二》的已配置游戏路径。

## 运行器来源

- DOSBox 和 SDL2 桥来自 WhereQ-DOSBox `7aeec6d`。三个 DOS 游戏都使用 `:dosbox` 私有进程和同一份 `libdosbox.so`。 [WhereQ-DOSBox v1.0.0.23](https://github.com/whereq/whereq-dosbox/releases/tag/v1.0.0.23)
- SDLPAL 位于独立进程，使用 SDL3。其 JNI 入口对应的上游 `libmain.so` 在本工程中命名为 `libpal1.so`。 [SDLPAL 0ab1a41](https://github.com/sdlpal/sdlpal/tree/0ab1a41745318b486c7256c4a1af40655dd42aa2)
- Unity 在独立进程中使用原版 ARM64 库与运行资源。Unity 的 C++ 运行库和 Winlator 的版本用不同文件名隔离。 [Pal3.Unity 0.78](https://github.com/0x7c13/Pal3.Unity/releases/tag/v0.78)
- Windows 游戏都使用 `:wine` 私有进程和同一份 Wine 容器配置。已导出的 Bannerlator 快捷方式和原容器的私有目录可继续在原应用使用。 [Winlator 11.2](https://github.com/brunodev85/winlator/releases/tag/v11.2.0)
