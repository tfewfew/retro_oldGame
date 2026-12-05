# 《天之痕》源码构建

[`src/main/cpp`](src/main/cpp) 包含游戏的静态转译源码、从原版库提取的 [静态数据](src/main/cpp/static_images.cpp)，以及 Android 接入源码。`:app:assembleDebug` 将游戏、SDL_image、SDL_ttf、SDL_mixer 和 SMPEG2 一并编译进 `libswd3e_aot.so`，并链接、打包预编译的 ARM64 [`libSDL2_tianzhihen.so`](src/main/jniLibs/arm64-v8a/libSDL2_tianzhihen.so)。

静态镜像保留部分原版地址布局、常量和全局变量初值。可确定的跳转表和只读地址读取已转为 C 源码，导出符号索引仅供开发工具读取。SDL 游戏线程按 C++ 源码指定的顺序初始化游戏对象。原导入槽已移除，Android 系统库和 SDL2 由 ARM64 源码直接链接。游戏执行由静态转译的 ARM64 代码完成，遇到缺失入口时会记录地址并停止该次调用。[数据结构迁移记录](native-layout.md)

SDL2 使用上游 2.0.4，对应原版游戏的 SDL API。游戏循环和标题菜单直接读取原生输入事件，主画面由原生 SDL2 完成混合、纹理更新和呈现。SDL_mixer 直接调用 SDL2 打开设备、转换音频和混音。开场视频的解码、音轨和 SDL 帧回调都在 ARM64 源码中运行。SDL 的 Android 回调直接注册到 `com.softstar.swd3e` 的 Java 类。游戏归档和磁盘文件共用原生 SDL 文件流，OBB 流保存文件描述符、64 位范围和游标。

- SDL_mixer 2.0.0 入库的源码支持 WAV、AIFF、VOC 和 MP3。源包 SHA-256 为 `a8ce0e161793791adeff258ca6214267fdd41b3c073d2581cd5265c8646f725b`。游戏直接持有 SDL_mixer 分配的采样块与音乐对象。[SDL_mixer 源包](https://www.libsdl.org/projects/SDL_mixer/release/SDL2_mixer-2.0.0.tar.gz)
- SMPEG2 2.0.0 提供原生 MPEG 音视频解码。源包 SHA-256 为 `979a65b211744a44fa641a9b6e4d64e64a12ff703ae776bafe3c4c4cd85494b3`，许可证随源码入库。[SMPEG2 源包](https://www.libsdl.org/projects/smpeg/release/smpeg2-2.0.0.tar.gz)
- SDL_image 2.0.0 包含 libpng 1.6.2 和用于 PNG 写入的上游 `miniz.h`，源包 SHA-256 为 `b29815c73b17633baca9f07113e8ac476ae66412dec0d29a5045825c27a47234`。[SDL_image 源包](https://www.libsdl.org/projects/SDL_image/release/SDL2_image-2.0.0.tar.gz)
- SDL_ttf 2.0.12 包含 FreeType 2.4.12，源包 SHA-256 为 `8728605443ea1cca5cad501dc34dc0cb15135d1e575551da6d151d213d356f6e`。[SDL_ttf 源包](https://www.libsdl.org/projects/SDL_ttf/release/SDL2_ttf-2.0.12.tar.gz)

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

只有重新生成转译源码和静态数据时才需要原版 Android 3.1.0 APK。从仓库根目录运行 `python -B games/tianzhihen/tools/regenerate_sources.py --apk .local/tianzhihen/source.apk`。Windows 重新转译时加 `--zig <Zig 0.15.2 可执行文件>`。该工具核对原版 APK 的 ARMv7 库校验值，重新生成游戏核心的转译源码，并应用工程中的修正。[原版校验值](tools/source_inputs.py) · [转译修正](tools/lifted-fixes.patch)

- [droidlift，MIT，71df8d4](https://github.com/thedankest/droidlift/tree/71df8d4157b5ebb17cffc14230bff2dea5eb4a64)
- [Armbat，Apache-2.0，v0.1.5](https://github.com/dima-xd/armbat/tree/cd8aa37bfc243ec54274f57b70b1607cfedc0193)
