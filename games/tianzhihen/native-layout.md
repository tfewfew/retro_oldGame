# 天之痕数据结构迁移

## 静态扫描

从仓库根目录运行以下命令。扫描输入是 `lifted/*_funcs_*.c`、对应的 `*_table.c` 和 `static_images.cpp`。可以传 `--cxxfilt <NDK 中的 llvm-cxxfilt>` 生成可读的 C++ 符号表。扫描、构建和运行均无需原版 ARM32 ELF。

```powershell
python -B games/tianzhihen/tools/scan_layouts.py --output .local/tianzhihen/native-layout
```

| 模块 | C 文件 | 函数体 | 访存点 | 直接调用 | 间接调用 |
| --- | ---: | ---: | ---: | ---: | ---: |
| SWD3E | 32 | 2,381 | 110,131 | 13,641 | 61 |
| SDL2_image | 6 | 663 | 22,165 | 2,627 | 246 |
| SDL2_mixer | 6 | 234 | 4,703 | 532 | 155 |
| SDL2_ttf | 6 | 1,172 | 53,110 | 4,053 | 724 |
| SMPEG2 | 6 | 497 | 19,974 | 1,127 | 136 |
| 合计 | 56 | 4,947 | 210,083 | 21,980 | 1,322 |

工具逐文件对账每种访存和调用宏，包含独占写入、间接调用、尾部跳转和缺失转译的出口。当前索引包含 28,081 个分派入口、460 个导入槽地址和 1,864 个命名数据导出。分派入口包含转译函数的途中恢复地址。

| SQLite 表或视图 | 可查询的证据 |
| --- | --- |
| `functions`、`entry_points`、`demangled` | C 文件、函数、模块偏移、恢复入口、符号 |
| `memory` | 访存 PC、源码行、读写宽度、符号扩展、原始地址、推导基址与偏移、字面量池位置 |
| `control` | 调用或跳转 PC、目标表达式、已知目标、导入名、寄存器参数、已追到的栈字 |
| `argument_fields`、`direct_argument_flows` | 同一参数的字段访问，以及调用方传入的参数来源 |
| `initial_symbol_candidates` | 初始 32 位字恰好吻合命名符号的读取点 |

当前有 30,525 处访存未能确认基址来源，全部保留了原始地址表达式和指令里的直接偏移。另有 48 处没有从函数主入口推导到，仍保留在索引里。间接调用中有 7 处能从表达式定位到分派入口或导入符号。控制流汇合时冲突的来源会退回未知。结构体身份还需结合同一对象的分配大小、数组步长、读写双方和调用链确认。静态初值与地址吻合仅提供追踪线索。

以下查询查看 `ROLE::GetAbsXy` 作为接收者的已知字段访问。将 `arg0` 改为 `arg1` 或 `arg2` 可以看到输出指针的写入。

```sql
SELECT printf('0x%x', offset) AS field_offset, width, mode, sites
FROM argument_fields
WHERE function = 'swd_f_00089808' AND argument = 'arg0'
ORDER BY offset;
```

## 已核实的布局

| 结构或全局对象 | 原布局与字段 | 证据 |
| --- | --- | --- |
| `Role[300]` | SWD `+0xf7748`，步长 `0xd8`。`+0x04/+0x08` 为 32 位坐标，`+0x10` 有一个 32 位状态字 | `PlayConsole` 在 `0x53c4a–0x53ca6` 计算索引并读取坐标，在 `0x53fec–0x53ff6` 修改状态位。下一命名对象 `sLayerHead` 位于 `+0x107468`，间距正好容纳 300 项。 |
| `MainActor`、`gView` | SWD `+0x1093ac` 为 32 位玩家索引。`gView` 在 SWD `+0xece28`，`+0x00/+0x04` 是视口原点，`+0x08/+0x0c` 还有两个 32 位值 | `PlayConsole` 在 `0x53a74`、`0x53c64` 取静态槽。它在 `0x53c72` 和 `0x53ca6` 用角色坐标减去原点。 |
| `ROLE` 坐标前缀 | `+0xeea/+0xeec` 和 `+0xf06/+0xf08` 各有一对 16 位坐标，`+0x29d6` 是 16 位选择字段 | `ROLE::GetAbsXy` (`0x89808`) 选择坐标组。`AddPos`、`SetPos` 写入第一组，`SetPos` 还从 `+0xed4` 复制 28 字节到 `+0xef0`。类总大小待确认。 |
| `SDL_Rect` | `x/y/w/h` 在 `+0x00/+0x04/+0x08/+0x0c`，各 32 位 | 两种 ABI 的布局一致，直接交给 ARM64 SDL2。 |
| `SDL_Surface` | 原分配大小 `0x3c`。`+0x04` 是格式指针，`+0x08/+0x0c/+0x10` 是宽、高和行跨度，`+0x14` 是像素指针 | 游戏可读写像素和调色板。适配层单独维护调用方和原生 SDL 的引用计数。[`swd_sdl_surface.cpp`](src/main/cpp/swd_sdl_surface.cpp) |
| `SDL_RWops` | 原分配大小 `0x3c`，`+0x00…+0x10` 为五个 32 位回调地址，`+0x14` 为类型。内存流的 `+0x18/+0x1c/+0x20` 保存起点、当前位置和末尾地址 | OBB 的文件描述符、范围和游标由原生 `SDL_RWops` 持有。仍以旧布局访问流的扩展通过 `Rw32` 调用原生操作。[`swd_sdl_rw.cpp`](src/main/cpp/swd_sdl_rw.cpp) |
| `cBinker` | 原分配大小 `0x4b8`。帧指针和序号位于 `+0x400/+0x404`，互斥锁位于 `+0x408`，`SMPEG_Info` 从 `+0x410` 开始，解码器、纹理和已显示帧序号位于 `+0x4a4/+0x4a8/+0x4ac` | `bik_Open` 创建解码器、互斥锁和纹理。解码回调写入帧指针和序号，`bik_DrawFrame` 在互斥锁保护下读取帧的图像指针和行跨度。关闭时先停止解码并卸载音频钩子，再释放解码器、互斥锁和纹理。 |

[`playfield.h`](src/main/cpp/playfield.h) 将角色位置和视口原点作为原生结构体传给投影函数，再由 JNI 调用方按原格式接收屏幕坐标。[`role_positions.h`](src/main/cpp/role_positions.h) 将 `ROLE` 两组坐标落成带 `offsetof` 断言的部分布局。`GetPos/GetPos1` 的分派入口只负责将旧地址转换为 ARM64 指针，实际复制由 C 函数接收源和目标结构体完成。复制保持先读写 x、再读写 y 的顺序，覆盖了输出与原字段重叠的情况。坐标数据仍按原字段宽度读写。

## JNI 和系统 API

460 个导入槽中，59 个绑定到静态转译模块，174 个绑定到 118 个 SDL2 入口，227 个绑定到 106 个其他宿主符号。转译源码中的 676 个读取点直接查绑定。间接读取包括 SDL_ttf 的 `_ctype_`，也由同一套绑定提供值。启动审计检查全部目标可用，并确认原槽都为零。[导入绑定](src/main/cpp/swd_import_bindings.inc) · [SDL2 入口表](src/main/cpp/swd_sdl_imports.inc)

`libswd3e_aot.so` 直接导出游戏启动、音量和输入状态等 Java JNI 方法。键盘、触摸、手柄、输入法和窗口生命周期直接注册到 ARM64 SDL2 的 Android 实现。OBB 文件描述符从 Java 移交给 C++，资源范围、读取位置和寻址均使用 64 位值。[JNI 实现](src/main/cpp/swd_jni.cpp) · [SDL2 接入](src/main/cpp/swd_native_sdl.cpp)

游戏模式和屏幕坐标由游戏线程发布成同一个原生快照，Java 直接读取。返回事件和加速度采样也由 ARM64 源码持有，旧的 `SetGameMode` 回调、`AC_BACK` 访问和 SDL 传感器全局变量已经退出调用链。 [输入状态](src/main/cpp/swd_input.cpp)

文件存在性和修改时间由 ARM64 的 `stat` 获取。修改时间以毫秒计算，在原函数入口按原约定返回低 32 位。OBB 条目名由原生代码拼接并保存，现有资源读取代码从有界缓冲区获取该条目名。上述四条路径已移除 Java 回调、旧方法槽和相关续执行入口。 [文件路径实现](src/main/cpp/swd_aot.cpp) · [文件接口](src/main/cpp/swd_files.h)

原生 `RunGame` 接管入口、标题菜单和退出流程。它直接初始化原生 R250 状态。原随机数种子、缓冲和游标已从静态镜像移除，保留 32 位随机数输出。其余游戏子程序和全局状态仍由转译代码提供。[`swd_game.cpp`](src/main/cpp/swd_game.cpp) · [`swd_random.cpp`](src/main/cpp/swd_random.cpp)

游戏的 `fCreateFile`、`fReadFile`、`fWriteFile`、寻址、取长度和关闭共同使用原生文件对象。磁盘文件使用 `FILE*`，OBB 使用带 64 位范围的只读 `SDL_RWops`。尚未迁移的调用者传递不透明句柄。原 `APKXs` 红黑树、`APKXpackage` 记录和七个文件相关导入槽已移除。[`swd_game_file.cpp`](src/main/cpp/swd_game_file.cpp)

活跃的 PCM 回调和 SMPEG 解码线程仍经 `InvokeCallback` 回到转译分派。游戏视频的 `cBinker` 仍保存原布局的解码器、帧、纹理以及 SDL 互斥锁字段。音乐与音效的结束回调及 `Mix_Chunk` 使用方也需要迁移。渲染表面和部分 SDL 流仍使用兼容布局。游戏逻辑中的其他对象仍依赖 Armbat，后续迁移需同时追踪字段的创建、读取、传递和销毁。[`swd_sdl_audio.cpp`](src/main/cpp/swd_sdl_audio.cpp) · [`swd_native_sdl.cpp`](src/main/cpp/swd_native_sdl.cpp)
