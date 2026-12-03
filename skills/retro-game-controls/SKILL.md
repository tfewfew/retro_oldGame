---
name: retro-game-controls
description: 为 retro_oldGame 新增游戏、重新启用游戏或维护既有游戏键位时，补齐分游戏的操作设置、原始键位记录和运行器输入映射。
---

# Retro Old Game 操作设置

在 `retro_oldGame` 中，每个可启动的游戏和资料片在「设置 → 操作设置」下都有独立的配置页。玩家按「确认」「取消」「移动」等动作绑定自己的输入。游戏原始键位保留在运行器映射和开发文档中。

1. 核对实际接入版本的原版说明书、引擎输入表或游戏内键位。在 `docs/game-keyboard-controls.md` 记录来源、同一个键在不同场景的作用，以及尚待实测的区别。DOS 游戏以其 DOS 原始键位为准。移植版以当前钉定版本接收的键为准，同时记录与 Windows 原版的差异。
2. 在 `app/src/main/java/com/retrooldgame/launcher/GameControls.java` 用选游卡片的稳定游戏 ID 注册一份配置，注明动作、运行器收到的按键和建议的掌机默认输入。给资料片和共用 EXE 的条目各自注册游戏 ID。新增可配置快捷动作使用稳定的动作 ID，保留已有 ID 以便读取用户设置。`InputSettingsActivity` 会生成对应配置页。
3. 让 `LibraryActivity` 启动游戏时传递该条目的 `bindings()` 快照。路径设置或数据导入页传递 `GameInput.EXTRA_PENDING_BINDINGS`，最后的游戏 Activity 接收 `GameInput.EXTRA_BINDINGS`。`EngineApplication` 在该 Activity 接入翻译，原有的退出和未绑定输入继续由引擎处理。新增引擎时确认它消费的是现有 Android 键盘事件；需要原生接口时，验证真实输入路径。
4. 按仓库 `AGENTS.md` 构建并检查 APK。在有数据的设备上验证配置页、改键及重启后保留，并进入角色可自由移动的场景，实测长按移动、松开停止、短按确认对话或选择、短按取消子菜单和退出。移植版如果有独立的触屏入口，也要单独检查入口与游戏内的输入。再验证一款共用运行器的游戏配置没有串用。使用可丢弃的进度测试。数据缺失时，在交付时注明验证到的画面和仍待实测的操作。
