# 天之痕数据结构迁移

## 静态扫描

从仓库根目录运行以下命令。扫描输入是 `lifted/*_funcs_*.c`、对应的 `*_table.c`、`swd_static_symbols.txt` 和 `static_images.cpp`。可以传 `--cxxfilt <NDK 中的 llvm-cxxfilt>` 生成可读的 C++ 符号表。扫描、构建和运行均无需原版 ARM32 ELF。

```powershell
python -B games/tianzhihen/tools/scan_layouts.py --output .local/tianzhihen/native-layout
```

以下统计取自提交 `a1346c1` 的扫描，涵盖输入事件、显示信息和音频数据迁移前的调用点。

| 模块 | C 文件 | 函数体 | 访存点 | 直接调用 | 间接调用 |
| --- | ---: | ---: | ---: | ---: | ---: |
| SWD3E | 32 | 2,381 | 110,131 | 13,641 | 61 |
| SDL2_image | 6 | 663 | 22,165 | 2,627 | 246 |
| SDL2_mixer | 6 | 234 | 4,703 | 532 | 155 |
| SDL2_ttf | 6 | 1,172 | 53,110 | 4,053 | 724 |
| SMPEG2 | 6 | 497 | 19,974 | 1,127 | 136 |
| 合计 | 56 | 4,947 | 210,083 | 21,980 | 1,322 |

工具逐文件对账每种访存和调用宏，包含独占写入、间接调用、尾部跳转和缺失转译的出口。该索引包含 28,081 个分派入口、460 个导入槽地址和 1,864 个命名数据导出。分派入口包含转译函数的途中恢复地址。

| SQLite 表或视图 | 可查询的证据 |
| --- | --- |
| `functions`、`entry_points`、`demangled` | C 文件、函数、模块偏移、恢复入口、符号 |
| `memory` | 访存 PC、源码行、读写宽度、符号扩展、原始地址、推导基址与偏移、字面量池位置 |
| `control` | 调用或跳转 PC、目标表达式、已知目标、导入名、寄存器参数、已追到的栈字 |
| `argument_fields`、`direct_argument_flows` | 同一参数的字段访问，以及调用方传入的参数来源 |
| `initial_symbol_candidates` | 初始 32 位字恰好吻合命名符号的读取点 |

该索引有 30,525 处访存未能确认基址来源，全部保留了原始地址表达式和指令里的直接偏移。另有 48 处没有从函数主入口推导到，仍保留在索引里。间接调用中有 7 处能从表达式定位到分派入口或导入符号。控制流汇合时冲突的来源会退回未知。结构体身份还需结合同一对象的分配大小、数组步长、读写双方和调用链确认。静态初值与地址吻合仅提供追踪线索。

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
| `MainActor`、`gView` | 原玩家索引在 SWD `+0x1093ac`。原视口边界在 `+0xece28`，依次是左、上、右、下四个 32 位值 | `PlayConsole` 直接读取 `SwdGameState` 的索引与视口原点。地图渲染和场景脚本读写同一份原生边界。 |
| `ROLE` 坐标 | `+0xeea/+0xeec` 和 `+0xf06/+0xf08` 各有一对 16 位坐标，`+0x29d6` 选择坐标组 | `GetAbsXy`、`GetPos` 和 `GetPos1` 直接读取 `SwdBattleRole` 的命名字段。`SetPos` 写入第一组，并从 `+0xed4` 复制 28 字节到 `+0xef0`。 |
| `manrole`、`msrole` | 原静态镜像存放 10 个队员和 20 个怪物，步长分别为 `0x3218`、`0x2dfc` | `SwdBattleParticipants` 在游戏堆上持有两组类型化数组。生成代码按 `sizeof` 计算原生记录步长。原静态指针槽和数据导出已移除。 [结构定义](src/main/cpp/swd_game_objects.h) · [生成规则](tools/port_globals.py) |
| `ROLE` 战斗数据引用 | 原开头的五个四字节引用由 `SwdBattleRole::party` 和 `opponent_data` 取代。队员结构直接持有 `_TAG_MAN` 副本、当前队员数据、`_TAG_MAN2*` 和 `cGHOST*`。 | 分配、复制、借用和释放使用原生指针。仍按偏移传参的转译函数在调用边界转换地址。`EffectEx` 在 `0x8b690` 读取 `ROLE + 0x2880` 的特效数据。 [队员和怪物访问点](tools/port_role_data.py) · [护驾和上限访问点](tools/port_battle_roles.py) |
| `ROLE` 动画和物品引用 | 原 `+0x2858` 到 `+0x286c` 保存帧地址，`+0x2870` 保存角色名地址，`+0x27b0` 保存烟雾链表头，队员 `+0x3198` 到 `+0x31a8` 保存物品和法术游标 | 帧、角色名、烟雾节点及物品游标直接存放原生指针。死亡缩放效果的像素、尺寸和渲染参数由 `SwdRoleZoom` 持有。生成函数在传递给仍按偏移寻址的调用方时转换地址。 [字段调用点](tools/port_role_members.py) |
| `SDL_Rect` | `x/y/w/h` 在 `+0x00/+0x04/+0x08/+0x0c`，各 32 位 | 两种 ABI 的布局一致，直接交给 ARM64 SDL2。 |
| `SDL_Surface` | 原分配大小 `0x3c`。`+0x04` 是格式指针，`+0x08/+0x0c/+0x10` 是宽、高和行跨度，`+0x14` 是像素指针 | 宽、高、行跨度、像素指针和字形 `userdata` 直接取自 ARM64 SDL2 的表面。按钮、字体及主表面初始化均已切到原生字段。尚在迁移的游戏对象用旧槽位保存不透明的表面引用。 [表面实现](src/main/cpp/swd_sdl_surface.cpp) · [字段调用点](tools/port_surfaces.py) |
| `SDL_PixelFormat`、`SDL_Palette` | 原格式对象的 `+0x09` 是每像素字节数，`+0x0c/+0x10/+0x14` 是 RGB 掩码 | 游戏直接读取原生格式的字节数和掩码，颜色映射及图片、字形解码使用 SDL 管理的原生调色板。已移除格式、调色板和颜色数组的旧副本和同步。[表面访问点](tools/port_surfaces.py) |
| `SDL_RWops` | 原分配大小 `0x3c`，`+0x00…+0x10` 为五个 32 位回调地址，`+0x14` 为类型 | 文件流直接使用 ARM64 SDL2 的对象和回调。磁盘流持有 `FILE*`，OBB 流持有文件描述符、64 位范围和游标。[`swd_sdl_rw.cpp`](src/main/cpp/swd_sdl_rw.cpp) |
| `cBinker` | 原分配大小 `0x4b8`，`SMPEG_Info` 从 `+0x410` 开始，帧、解码器、纹理和互斥锁字段曾使用 32 位引用 | 原生视频对象直接持有 `SMPEG_Info`、`SMPEG_Frame*`、`SMPEG*`、SDL 纹理和互斥锁。解码和纹理上传共享原生帧，关闭时卸载音轨并释放解码器和 SDL 对象。 |
| `cMapScale3` | `cMS3` 原来通过 SWD `+0xdf808` 取得。`+0x04` 是分层比例表地址，`+0x60c` 是深度图地址 | 地图加载和地图绘制直接调用原生实现。比例表和深度图由 C++ 容器持有，ARLE 文件继续按原始字节宽度读取。旧全局对象引用、析构槽和分派入口已移除。[`swd_map_scale.cpp`](src/main/cpp/swd_map_scale.cpp) |
| `cWATER` | 原 `+0x20` 和 `+0x24` 保存深度与像素地址，`+0x28` 是水纹链表的下一项 | 两种缓冲区和链表链接使用原生指针。动态分配跟随 `sizeof(SwdWater)`，全局水纹链表头由原生指针持有。 [`swd_game_objects.h`](src/main/cpp/swd_game_objects.h) · [`port_objects.py`](tools/port_objects.py) |
| `Effect`、`FIGHTfield` | `Effect` 的三组缓冲原位于 `+0xb40`、`+0xb44`、`+0xb68`。战场的 `+0x00` 保存特效对象 | 特效行表和像素缓冲直接使用原生指针。特效对象按新尺寸分配，战场记录以 `SwdEffect*` 保存它。 [`swd_game_objects.h`](src/main/cpp/swd_game_objects.h) |
| `GRPfont` | 原行表和像素地址在 `+0x14` 和 `+0x18` | 字体对象直接持有 TTF 字体、行表和像素指针。局部清屏直接索引原生行表。已移除无插入调用的旧字形缓存树。 [`swd_font.cpp`](src/main/cpp/swd_font.cpp) · [`port_objects.py`](tools/port_objects.py) |

`ROLE` 的坐标复制使用 `SwdBattleRole` 中的两组坐标，保持先读写 x、再读写 y 的顺序，覆盖输出与原字段重叠的情况。坐标仍按原有的 16 位宽度读写。 [坐标复制](src/main/cpp/role_positions.h)

玩家索引、视口边界、界面模式、输入锁、字体选项、前后台、暂停及存读档相关状态共 11 个全局对象，已移到原生 `SwdGameState`。转译代码与原生运行器通过同一份字段读写这些值。生成脚本清除原静态指针槽和数据导出。角色数组、其他对象及转译栈和堆仍由游戏地址空间持有。 [原生状态](src/main/cpp/swd_game_state.h) · [生成规则](tools/port_globals.py)

`StringDBmap` 和 `sFSlot_idx` 使用原生 C++ 映射，分别存储字符串指针和存档槽对象指针。字符串解析、存档预览、存读档选择和退出清理查询同一份原生索引。保存文件的字段宽度继续沿用原格式。 [字符串索引](src/main/cpp/swd_string_db.cpp) · [存档索引](src/main/cpp/swd_save_slots.cpp)

## 静态镜像

105 张跳转表已转为 C `switch`，原表字节已移除。另有一张随旧异常诊断函数 `OutputErrorText2File` 移除。样条基矩阵、装备类型和玻璃效果颜色使用带类型的数组。像素格式转换使用 ARM64 函数指针，游戏默认字体名使用原生字符串指针。旧 RTTI、存档日期模板和这些表或指针对应的静态字节已移除。[分支生成](tools/port_static_branches.py) · [像素转换](src/main/cpp/swd_display.cpp)

原版 GOT 共 1,763 个槽位，其中 1,502 个已替换为具名的 C/C++ 引用，261 个在移除旧入口或无用数据后退役。目录记录每个槽位的原始偏移、重定位和迁移结果。静态镜像中的原版 GOT 字已全部移除。角色、对白和对白气泡通过角色索引直接访问 `swd_map_objects.roles`，动画调用传递 `SwdActData*`。重新生成这些源文件时需要原版 ELF，常规构建和运行读取仓库中的源码数据。[GOT 全表](src/main/cpp/lifted/swd_got_slots.def) · [生成规则](tools/port_static_references.py) · [静态镜像](src/main/cpp/static_images.cpp)

## JNI 和系统 API

静态镜像的导入槽已清零。最后九个表面 API 和一个日志 API 的 PLT 入口及相关 Thumb 跳板已移除，调用点直接进入 ARM64 源码。游戏栈保护使用独立的 ARM64 全局随机值，原槽已清除。[表面调用点](tools/port_surfaces.py) · [静态镜像处理](tools/port_static_references.py)

`libswd3e_aot.so` 直接导出游戏启动、音量和输入状态等 Java JNI 方法。键盘、触摸、手柄、输入法和窗口生命周期直接注册到 ARM64 SDL2 的 Android 实现。OBB 文件描述符从 Java 移交给 C++，资源范围、读取位置和寻址均使用 64 位值。[JNI 实现](src/main/cpp/swd_jni.cpp) · [SDL2 接入](src/main/cpp/swd_native_sdl.cpp)

游戏线程发布当前模式，Java 发布方向键和左摇杆的当前方向。`PlayConsole` 在 `0x5403a` 读取方向和朝向，沿用原版的地图碰撞、剧情触发及走跑逻辑。短按可以保留到下一次移动判定，换向会覆盖此前未处理的方向。返回事件和加速度采样也由 ARM64 源码持有。 [输入状态](src/main/cpp/swd_input.cpp)

文件存在性和修改时间由 ARM64 的 `stat` 获取。修改时间以毫秒计算，在原函数入口按原约定返回低 32 位。OBB 条目名由原生代码拼接并保存，现有资源读取代码从有界缓冲区获取该条目名。上述四条路径已移除 Java 回调、旧方法槽和相关续执行入口。 [文件路径实现](src/main/cpp/swd_aot.cpp) · [文件接口](src/main/cpp/swd_files.h)

原生 `RunGame` 接管入口、标题菜单和退出流程。它直接初始化原生 R250 状态。原随机数种子、缓冲和游标已从静态镜像移除，保留 32 位随机数输出。其余游戏子程序和全局状态仍由转译代码提供。[`swd_game.cpp`](src/main/cpp/swd_game.cpp) · [`swd_random.cpp`](src/main/cpp/swd_random.cpp)

`cFILE`、ACT 和 TSW 资源、战斗对话、怪物及关卡数据直接持有 `SDL_RWops*`。`cFILE` 以原生指针保存文件名、磁盘映射和当前视图，并以 `size_t` 保存映射长度。独立文件调用的临时流保存在转译栈帧的 8 字节字段中。读写接口接收原生缓冲区，以 `size_t` 返回传输量，旧调用方在写回自身字段时使用原宽度。 [文件实现](src/main/cpp/swd_game_file.cpp) · [文件调用点](tools/port_file_streams.py)

标题菜单、游戏循环和玩家输入直接读取游戏线程上的原生 `SDL_Event`，用完整的 `SDL_TouchID` 查找 `SDL_Finger`。显示初始化按原生结构分配 `SDL_DisplayMode` 与 `SDL_RendererInfo`。SDL 游戏线程直接持有 `SwdDisplayTarget` 数组。每项持有 SDL 的窗口、渲染器和纹理，主显示项另外持有帧上传表面。退出及初始化失败时释放这些对象。[输入事件](src/main/cpp/swd_event.cpp) · [显示对象](src/main/cpp/swd_display.cpp)

主帧呈现和视频播放从显示对象直接读取渲染器和纹理指针。像素缓冲在创建表面时交给 SDL，逐帧绘制与上传使用同一份内存。带裁剪矩形的绘制在呈现后释放临时纹理。表面自拷贝的临时副本由 ARM64 源码直接分配和释放。SDL2 负责表面的裁剪、锁定和引用计数。[主帧呈现](src/main/cpp/swd_sdl_surface.cpp) · [视频对象](src/main/cpp/swd_video.cpp)

混音频道、音乐、采样块和音频转换对象由原生 SDL_mixer 管理。音乐列表保存 `char*` 和 `Mix_Music*`。音效频道索引、记录池和链表使用原生播放记录指针。音效数据库继续按原字节宽度加载，内存中的采样条目直接保存缓冲区指针。当前视频对象也由原生指针引用。 [音频对象](src/main/cpp/swd_media.h) · [音频回调](src/main/cpp/swd_sdl_audio.cpp) · [视频对象](src/main/cpp/swd_video.cpp)

C++ 异常的 TLS、类型匹配和展开由 NDK 运行时管理。静态镜像已移除 `.ARM.exidx`、`.ARM.extab` 和两个 `__gnu_Unwind_Find_exidx` 导入。[运行时实现](src/main/cpp/swd_runtime.cpp)

内存、字符串、堆、格式化、文件和媒体的原生入口接收指针。生成代码在调用边界把游戏地址区中的偏移转换为指针，在接收地址返回值时转回偏移。数学函数沿用转译侧的浮点位模式。游戏日期和 PNG 时间写入直接读取原生 `tm` 的命名字段。PNG 校验直接调用系统 zlib 的 `crc32` 和 `adler32`。 [指针调用点](tools/port_native_calls.py) · [运行时实现](src/main/cpp/swd_runtime.cpp)

libpng 和 FreeType 的跳转缓冲与 `setjmp`、`longjmp` 均由 Android C 运行时处理。FreeType 的磁盘流直接持有原生 `FILE*`。磁盘映射借用 SDL 流的文件描述符，映射页放在游戏地址区供生成代码读取，随 `cFILE::CloseMapping` 释放。 [游戏文件映射](src/main/cpp/swd_game_file.cpp)

退出和 C++ 异常离开游戏作用域时，SDL 游戏线程先释放当前游戏会话，再按初始化阶段销毁播放列表、原生字体、显示和文件对象。[游戏运行器](src/main/cpp/swd_game.cpp)

控制台输出、Android 日志和调试界面文本按调用点传入 ARM64 的参数类型。游戏核心的整数除法与取余使用原生运算，保留商、余数、符号溢出和除零处理。断言和致命退出调用 Android C 运行时。转译函数的局部缓冲仍位于游戏地址空间，其栈保护使用独立的随机值，检测失败后直接调用 Bionic。弹窗日志按原调用帧读取变参并将结果写入 ARM64 SDL2 日志。[格式化调用点](tools/port_stdio.py) · [C 运行时调用点](tools/port_runtime.py) · [弹窗日志](src/main/cpp/swd_native_sdl.cpp)

## 栈、堆和数据缓冲区

游戏分配和释放走同一堆。旧 STL 节点池、线程池、TLS 和空闲链表已移除。18 处节点分配直接传递字节数，保留原来的 8 字节取整。C++ 分配失败时调用当前的 `new_handler`，无法恢复时抛出 `std::bad_alloc`。资源文件复制的临时流由 C++ 作用域管理，文件内容读入原生动态缓冲区。存档校验的整数按原有小端顺序逐字节计算，由原生函数接收标量及缓冲区。[分配调用点](tools/port_heap.py) · [运行时实现](src/main/cpp/swd_runtime.cpp) · [资源复制](src/main/cpp/swd_game_file.cpp)

游戏线程以原生指针和长度持有转译栈。生成代码的栈游标、压栈、弹栈和局部栈访问都直接使用原生指针。需要把栈内地址存入原有四字节字段或传给仍使用原布局的游戏函数时，在该处转换成游戏偏移。栈上已有的局部字段和参数槽保持原布局。[生成规则](tools/port_execution.py) · [栈初始化](src/main/cpp/swd_aot.cpp)

游戏地址区保留角色、资源、存档对象和部分像素缓冲。原对象字段存放的偏移在生成代码访存时转为原生地址。文件映射和跨函数传递的旧栈引用仍可访问同一片地址区。

游戏堆和表面像素堆以 `std::byte*` 记录块地址，以 `size_t` 记录容量。分配时从空闲区按地址查找可用块，释放时合并相邻的空闲区。原生表面直接持有像素指针。生成函数的分配接口和仍需逐像素操作的生成代码通过边界函数取得游戏区间内的偏移。[分配实现](src/main/cpp/swd_allocator.cpp) · [分配接口](src/main/cpp/swd_runtime.cpp)

## 函数分派和调用约定

已迁移的分配和释放、节点大小、存档校验、文件状态以及游戏模式调用直接进入 ARM64 函数。原入口和已失去调用来源的恢复地址从分派表移除。游戏入口直接更新原生游戏模式。[调用点生成规则](tools/port_android.py) · [游戏入口](src/main/cpp/swd_game.cpp)

`rc_state` 用原生宽度保存指令位置，用指针保存栈游标。直接调用同时核对返回位置和调用方栈地址，间接调用和恢复入口也由同一个分派器接收这两项。分派表仍用原模块偏移标记入口和跳表目标，并持有编译器生成的 ARM64 函数指针。原生游戏入口以不同参数类型传入指针和整数，在调用生成函数时按其四字节参数槽写入。游戏栈、数据、两处堆及磁盘文件快照使用 `mmap`、`mprotect` 和 `pread`，生成代码继续以基址加偏移访问这些区间。[执行状态](src/main/cpp/lifted/runtime/rc_runtime.h) · [分派和存储实现](src/main/cpp/swd_aot.cpp)

## 初始化和线程接入

Android 界面线程绑定 JNI 和 SDL 回调。现有的 SDL 游戏线程进入 `nativeInit` 后初始化数据区与游戏对象，再运行游戏和清理资源。原 `.init_array` 的 26 个包装入口已移除。启动时的文件、按钮、字体、音频、显示、战斗角色、战场和效果构造均直接调用 C++ 实现。运行期间创建文件对象和水面效果时也直接传递结构体指针和标量。相关构造入口及其调用恢复地址已从分派表删除。[JNI 入口](src/main/cpp/swd_jni.cpp) · [对象初始化](src/main/cpp/swd_initialization.cpp) · [调用点生成规则](tools/port_android.py)

游戏线程独占调用状态和游戏栈。界面线程提交音量，游戏线程在启动、事件轮询或视频绘制时应用。天之痕原生目标从工程内源码和 ARM64 依赖构建，Armbat 已移除。进程内的游戏入口只接受一次启动。[音量处理](src/main/cpp/swd_sdl_audio.cpp) · [构建目标](src/main/cpp/CMakeLists.txt)

转译核心仍直接读写这些对象中的旧字段。部分指针槽仍保存游戏偏移，间接调用在分派前把四字节目标转为原生指令位置。SDL 视频延时和计时的 Thumb 跳板已改为直接调用 ARM64 SDL API。地图绘制、角色输入和动态场景中的视口、主角索引、扩展状态通过原生字段访问，覆盖了先前跨栈保存地址的访问点。[显示调用点](tools/port_display.py) · [游戏状态调用点](tools/port_globals.py)
