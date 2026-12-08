# 单 APK 集成记录

本记录涵盖首次完整整合、随后对《轩辕剑贰》数据入口的调整，以及《天之痕》的 ARM64 源码集成。发行包面向 Android 9 及以上的 ARM64 设备，包名为 `com.softstar.swd3e`。

## 启动与模块

- 主应用将唯一的桌面入口设为 `LibraryActivity`，按游戏系列展示卡片。点选时才由对应 Gradle 模块打开引擎 Activity。引擎 Activity 设为非导出。
- DOSBox、SDLPAL、Unity、Wine 和《天之痕》分别运行在同一 APK 的 `:dosbox`、`:pal1`、`:pal3`、`:wine` 和 `:tianzhihen` 私有进程中。游戏窗口由对应进程里的 Activity 创建。确认退出后，运行器结束自己的进程，Android 返回主进程的游戏库。
- DOSBox 的 SDL2 Java 桥和《仙剑奇侠传三》的 Unity Java 桥分别编成 APK 内的 JAR。启动相应 Activity 时，`EngineActivityFactory` 将桥接代码放入应用的代码缓存并创建独立类加载器，以兼容各引擎所需的同名 Java 类。

## 引擎复用与裁剪

| 游戏 | 整合方式 |
| --- | --- |
| 《轩辕剑壹》《轩辕剑贰》《金庸群侠传》 | 共用一份 WhereQ-DOSBox 原生库、SDL2 桥和 DOS 启动配置。每款游戏各自导入数据，由 `PLAY.BAT` 启动。 |
| 《仙剑奇侠传》 | 将 ARM64 SDLPAL 接入应用进程体系，复用其 SDL3 和读取原版数据的能力。其 JNI 入口库改名为 `libpal1.so`，避免通用库名冲突。 |
| 《仙剑奇侠传三》 | 从固定版本 Pal3.Unity 的发布包提取 ARM64 库、Unity 桥和必要资源。将 Unity 用的 C++ 运行库改名为 `libc++_pal3__.so`，同步调整原生引用，以和其他版本的 C++ 运行库共存。 |
| 《天之痕》 | 编译仓库中的转译 C、静态数据和 Android 兼容层，生成 ARM64 引擎。 [构建说明](../games/tianzhihen/README.md) |
| Windows 游戏 | 共用一套内置 Winlator 11.2、Wine、Box64 及图形和音频组件。菜单向运行器传入本地 EXE 路径，运行器使用对应的游戏目录作为工作目录。 |

构建从固定上游版本取用 Unity 和 Winlator 组件并校验 SHA-256。Winlator 的在线组件下载、在线手柄配置、推广入口和前台保活服务已裁剪。合并后的 Android 清单只允许存储与网络权限。网络权限供 Wine 控制和 MIDI 使用本机回环连接。

APK 的原生库目录统一使用 `arm64-v8a`。桌面菜单和五种运行方式由同一个 APK 交付。

《新仙剑奇侠传》的 `Palgame.exe` 在繁中 Wine 区域运行。游戏用 Big5 请求「細明體」，并把字形绘制到固定高度的区域。APK 内的 `retro-serif-tc.otf` 基于 Noto Serif CJK TC 2.003，保留 ASCII 和 CP950 字符，将 Windows 与 hhea 的升部和降部设为字体自身的排版默认值 880 和 120，并使用独立字体名。Wine 有原字体时优先使用原字体。 [字体来源与许可](https://github.com/notofonts/noto-cjk/tree/Serif2.003/Serif)

## 统一游戏库

从 APK 3.7.0 起，启动器用统一 ZIP 导入目录为各引擎注入路径。首次导入和设置中的增量导入共用入口。APK 支持但缺少数据的游戏会增量导入，已有数据的游戏按用户选择覆盖，APK 暂不支持的游戏跳过。游戏缺少必需文件时在启动器提示。包格式和目录见 [README](../README.md)。

## 3.6.0 游戏数据与验证记录

- APK 携带运行器与桥接代码。原版游戏文件由用户放到设备上，DOS 数据按游戏导入，Windows 游戏使用共享存储中的 EXE 和相邻资源。具体位置见 [README](../README.md)。
- 《轩辕剑贰》从 [社区黄金纪念版整合包](https://www.3h3.com/danji/23500.html) 提取 DOS 游戏文件，使用内置 DOSBox。整理后的 `SwdDos2Gold.zip` 包含根目录 `PLAY.BAT` 和 `SWD2/` 游戏目录。选择卡片时自动从 `Download/SwdDos2Gold.zip` 导入到 `files/dos/swd2-gold/`。旧 `files/dos/swd2/` 目录单独保留，两版使用各自的存档目录。
- 本次核验的 `SwdDos2Gold.zip` SHA-256 为 `668f2df690998d4c7f2e2e5a0c1269628ff76c3a4250f3917ce37db47383da07`。使用 DOSBox-X 在无光盘的环境启动该包，直接加载 RPG 主程序并进入游戏菜单。

运行 `:app:assembleDebug` 生成 `app/build/outputs/apk/debug/app-debug.apk`。构建检查清单权限和唯一桌面入口。真机验证从菜单选游戏、读取数据，并确认退出后返回菜单。

GT78-VN 上使用 3.6.0 覆盖安装验收。菜单自动导入黄金纪念版，启动内置 DOSBox，退出后回到游戏库。新旧版本的数据目录同时保留。
