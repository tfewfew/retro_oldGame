# 《天之痕》源码构建

[`src/main/cpp`](src/main/cpp) 包含游戏和 SDL 扩展库的转译 C、从原版 ELF 提取的 [静态数据](src/main/cpp/static_images.cpp)，以及 Android 兼容层源码。`:app:assembleDebug` 编译这些源码生成 `libswd3e_aot.so`，并链接、打包预编译的 ARM64 [`libSDL2_tianzhihen.so`](src/main/jniLibs/arm64-v8a/libSDL2_tianzhihen.so)。构建和启动均无需原版 APK、ARMv7 库或来宾 Bionic。

静态数据保留原版的 32 位地址布局、全局变量初值、导出表和构造函数。导入由源码中的静态模块地址和宿主符号表提供，启动时无需写回旧导入槽。游戏执行由静态转译的 ARM64 代码完成，遇到缺失入口时会记录地址并停止该次调用。

SDL2 使用上游 2.0.4，对应原版游戏的 SDL API。游戏及其 SDL_image、SDL_ttf、SDL_mixer 和 SMPEG2 通过适配代码访问 SDL2。仍有 118 个绑定入口，包括像素和调色板、音频规格和回调以及输入事件。SDL 的 Android 回调直接注册到 `com.softstar.swd3e` 的 Java 类。OBB 资源由原生 SDL 文件流读取，并持有文件描述符、64 位范围和游标。

预编译库由 NDK r29 按 Android API 28 构建。上游源码的 SHA-256 为 `da55e540bf6331824153805d58b590a29c39d2d506c6d02fa409aedeab21174b`，入库二进制的 SHA-256 为 `cf2b0dbc82b175751d7a831667f7be2118dd48b96e309cbdd97e87c10d772031`。更新二进制时，从仓库根目录运行 `python -B games/tianzhihen/tools/build_sdl2_binary.py --work .local/tianzhihen/native-sdl2 --ndk <NDK> --cmake <CMake> --ninja <Ninja>`。脚本将 SDL2 的 Android JNI 符号改为本模块专用前缀，以便和同 APK 的 SDL3 共存。[SDL 2.0.4 源码](https://www.libsdl.org/release/SDL2-2.0.4.tar.gz)

需要 Python 3.10 或更高版本、Android NDK `29.0.14206865`、CMake 3.24 或更高版本和 Ninja。默认从 Android SDK 的 `ndk/29.0.14206865` 和 `cmake/3.31.6` 取工具。在 `local.properties` 或对应的 Gradle `-P` 参数中可配置如下路径。

| 属性 | 用途 |
| --- | --- |
| `retro.swdPython` | Python 可执行文件 |
| `retro.swdNdk` | NDK r29 目录 |
| `retro.swdCmake` | CMake 可执行文件 |
| `retro.swdNinja` | Ninja 可执行文件 |

游戏运行需要原版 `main.56.com.softstar.swd3e.obb`。数据导入路径见 [游戏库说明](../../README.md#导入游戏库)。

转译源码的访存、调用和字段偏移可以通过布局扫描工具重建索引。当前已还原的布局与原生化范围见[数据结构迁移记录](native-layout.md)。

只有重新生成转译源码和静态数据时才需要原版 Android 3.1.0 APK。从仓库根目录运行 `python -B games/tianzhihen/tools/regenerate_sources.py --apk .local/tianzhihen/source.apk`。Windows 重新转译时加 `--zig <Zig 0.15.2 可执行文件>`。该工具校验五个 ARMv7 条目的 SHA-256，并应用工程中的转译修正。[原版校验值](tools/source_inputs.py) · [转译修正](tools/lifted-fixes.patch)

- [droidlift，MIT，71df8d4](https://github.com/thedankest/droidlift/tree/71df8d4157b5ebb17cffc14230bff2dea5eb4a64)
- [Armbat，Apache-2.0，v0.1.5](https://github.com/dima-xd/armbat/tree/cd8aa37bfc243ec54274f57b70b1607cfedc0193)
