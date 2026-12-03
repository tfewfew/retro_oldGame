# 《天之痕》源码构建

转译生成的 C、运行时头文件、覆盖报告和导入审计表随工程保存在 [native/lifted](native/lifted)。`:app:assembleDebug` 通过 CMake 和 NDK 直接将这些源码及 Armbat 兼容层编译为 `lib/arm64-v8a/libswd3e_aot.so`。首次构建时会获取钉定的 Armbat 源码。

将《天之痕》Android 3.1.0 的本地 APK 放到 `.local/tianzhihen/source.apk`，或用 `-Pretro.swdApk=路径` 指定。构建从中准备兼容层所需的 ELF 数据，并校验六个 ARMv7 条目的 SHA-256。[校验值](native/build.py)

需要 Python 3.10 或更高版本、Git、Android NDK `29.0.14206865`、CMake 3.24 或更高版本和 Ninja。默认从 Android SDK 的 `ndk/29.0.14206865` 和 `cmake/3.31.6` 取工具。在 `local.properties` 或对应的 Gradle `-P` 参数中可以配置如下路径。

| 属性 | 用途 |
| --- | --- |
| `retro.swdApk` | 本地游戏 APK |
| `retro.swdPython` | Python 可执行文件 |
| `retro.swdNdk` | NDK r29 目录 |
| `retro.swdCmake` | CMake 可执行文件 |
| `retro.swdNinja` | Ninja 可执行文件 |

Armbat 提供 32 位 Bionic、JNI、EGL 和音频兼容层。游戏和 SDL 优先运行编译后的 ARM64 C，Bionic 和未覆盖的 ARMv7 指令由 Dynarmic 执行。APK 中的 `assets/swd3e-guest.zip` 保存来宾的 ELF 数据、重定位和回退指令，Android 只加载 ARM64 运行库。游戏的网络解析及 IP 套接字已关闭。

游戏运行需要原版 `main.56.com.softstar.swd3e.obb`。数据导入路径见 [游戏库说明](../../README.md#导入游戏库)。

维护转译源码时，从仓库根目录运行 `python -B games/tianzhihen/native/regenerate_sources.py --apk .local/tianzhihen/source.apk`。Windows 重新转译时加 `--zig <Zig 0.15.2 可执行文件>`。

- [droidlift，MIT，71df8d4](https://github.com/thedankest/droidlift/tree/71df8d4157b5ebb17cffc14230bff2dea5eb4a64)
- [Armbat，Apache-2.0，v0.1.5](https://github.com/dima-xd/armbat/tree/cd8aa37bfc243ec54274f57b70b1607cfedc0193)
