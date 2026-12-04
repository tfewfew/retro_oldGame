# 天之痕数据结构迁移

## 静态扫描

从仓库根目录运行以下命令。扫描输入是 `lifted/*_funcs_*.c`、对应的 `*_table.c` 和 `static_images.cpp`。可以传 `--cxxfilt <NDK 中的 llvm-cxxfilt>` 生成可读的 C++ 符号表。扫描、构建和运行均无需原版 ARM32 ELF。

```powershell
python -B games/tianzhihen/tools/scan_layouts.py --output .local/tianzhihen/native-layout
```

| 模块 | C 文件 | 函数体 | 访存点 | 直接调用 | 间接调用 |
| --- | ---: | ---: | ---: | ---: | ---: |
| SWD3E | 32 | 2,436 | 111,608 | 13,814 | 109 |
| SDL2 | 12 | 1,980 | 77,907 | 3,872 | 1,336 |
| SDL2_image | 6 | 663 | 22,165 | 2,627 | 246 |
| SDL2_mixer | 6 | 234 | 4,703 | 532 | 155 |
| SDL2_ttf | 6 | 1,172 | 53,110 | 4,053 | 724 |
| SMPEG2 | 6 | 497 | 19,974 | 1,127 | 136 |
| 合计 | 68 | 6,982 | 289,467 | 26,025 | 2,706 |

工具逐文件对账每种访存和调用宏，包含独占写入、间接调用、尾部跳转和缺失转译的出口。当前索引还有 35,450 个分派入口、677 个原导入槽地址和 1,910 个命名数据导出。原始访存宏共 290,764 处。角色坐标、JNI 初始化、游戏状态、传感器和文件路径的迁移共移除了 307 处访存，另外 990 处已改用源码中的导入绑定。

| SQLite 表或视图 | 可查询的证据 |
| --- | --- |
| `functions`、`entry_points`、`demangled` | C 文件、函数、模块偏移、恢复入口、符号 |
| `memory` | 访存 PC、源码行、读写宽度、符号扩展、原始地址、推导基址与偏移、字面量池位置 |
| `control` | 调用或跳转 PC、目标表达式、已知目标、导入名、寄存器参数、已追到的栈字 |
| `argument_fields`、`direct_argument_flows` | 同一参数的字段访问，以及调用方传入的参数来源 |
| `initial_symbol_candidates` | 初始 32 位字恰好吻合命名符号的读取点 |

当前有 42,478 处访存未能确认基址来源，全部保留了原始地址表达式和指令里的直接偏移。另有 48 处没有从函数主入口推导到，仍保留在索引里。间接调用中有 8 处能从表达式定位到分派入口或导入符号。控制流汇合时冲突的来源会退回未知。结构体身份还需结合同一对象的分配大小、数组步长、读写双方和调用链确认。静态初值与地址吻合仅提供追踪线索。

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
| `SDL_Rect` | `x/y/w/h` 在 `+0x00/+0x04/+0x08/+0x0c`，各 32 位 | `SDL_HasIntersection` (`0x74790`) 和 `SDL_IntersectRect` (`0x74820`) 读入两个矩形，各输出字段也可以从 `SDL_IntersectRect` 跟踪。 |
| `SDL_Surface` | 原分配大小 `0x3c`。`+0x04` 是格式指针，`+0x08/+0x0c/+0x10` 是宽、高和行跨度，`+0x14` 是像素指针 | `SDL_CreateRGBSurface` (`0x76704`) 分配并填充，`SDL_CreateRGBSurfaceFrom` (`0x76834`) 接收外部像素缓冲。 |
| `SDL_RWops` | 原分配大小 `0x3c`。`+0x00…+0x10` 为五个 32 位回调地址，`+0x14` 为类型。内存流分支在 `+0x18/+0x1c/+0x20` 保存 base、当前位置和末尾地址 | `SDL_AllocRW` (`0x32264`)、`SDL_RWFromMem` (`0x322cc`)。其他联合体分支需继续核对。 |

[`playfield.h`](src/main/cpp/playfield.h) 将角色位置和视口原点作为原生结构体传给投影函数，再由 JNI 调用方按原格式接收屏幕坐标。[`role_positions.h`](src/main/cpp/role_positions.h) 将 `ROLE` 两组坐标落成带 `offsetof` 断言的部分布局。`GetPos/GetPos1` 的分派入口只负责将旧地址转换为 ARM64 指针，实际复制由 C 函数接收源和目标结构体完成。复制保持先读写 x、再读写 y 的顺序，覆盖了输出与原字段重叠的情况。坐标数据仍按原字段宽度读写。

## JNI 和系统 API

677 个导入槽已迁出旧内存布局。242 个绑定固定到静态模块入口，435 个绑定到原生表中的 244 个宿主符号。转译源码中已定位的 990 个读取点直接使用生成的绑定。仍经旧地址计算的间接读取，包括 SDL_ttf 的 `_ctype_`，也由同一张原生表提供值。启动审计检查全部目标可用，并确认原槽都为零。宿主 API 的参数和返回值仍由 Armbat 转换。 [导入绑定](src/main/cpp/swd_import_bindings.inc) · [绑定生成器](tools/bind_imports.py)

`libswd3e_aot.so` 直接导出 26 个 Java JNI 方法和 `JNI_OnLoad`。其中 22 个方法通过编译期确定签名的入口调用转译代码，启动时校验它们的模块符号和分派地址。SDL 的 `Android_JNI_GetEnv` 从 ART 获取当前线程环境，再把旧 JNIEnv 表的句柄交给转译调用方。运行时生成的 JNI 跳板和 ARM32 `JavaVM` 表已删除。 [JNI 实现](src/main/cpp/swd_jni.cpp) · [转译入口的 JNI 声明](src/main/cpp/swd_jni_entries.inc)

游戏模式和屏幕坐标由游戏线程发布成同一个原生快照，Java 直接读取。返回事件和加速度采样也由 ARM64 源码持有，旧的 `SetGameMode` 回调、`AC_BACK` 访问和 SDL 传感器全局变量已经退出调用链。 [输入状态](src/main/cpp/swd_input.cpp)

文件存在性和修改时间由 ARM64 的 `stat` 获取。修改时间以毫秒计算，在原函数入口按原约定返回低 32 位。OBB 条目名由原生代码拼接并保存，现有资源读取代码从有界缓冲区获取该条目名。上述四条路径已移除 Java 回调、旧方法槽和相关续执行入口。 [文件路径实现](src/main/cpp/swd_aot.cpp) · [文件接口](src/main/cpp/swd_files.h)

剩余运行路径仍共享原布局和 Armbat 分派。兼容结构可从 `armbat/include/armbat/guest_abi.h` 的 `stat/time/iovec/tm`，`guest_kernel.cpp` 的 `msghdr/epoll_event`，`guest_android.cpp` 的输入事件，`android64_bridges.cpp` 的 `ZStream32`，以及 `jni_bridge.cpp` 的 JNI 参数入口继续追踪。要替换这些路径，必须同时迁移结构体的创建、读写、指针传递和销毁方。游戏 OBB 中的文件格式还需独立核对，以保留现有数据和存档的可读性。
