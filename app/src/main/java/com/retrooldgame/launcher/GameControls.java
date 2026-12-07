package com.retrooldgame.launcher;

import static android.view.KeyEvent.*;

import android.content.Context;
import android.content.SharedPreferences;
import com.retrooldgame.engines.androidruntimes.ContainerInput;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** The game-side keycodes here are private to the launcher and runners. */
final class GameControls {
    private static final Map<String, GameControls> GAMES = new LinkedHashMap<>();
    static final GameControls WINDOWS_SHORTCUTS = new GameControls("wine_container", R.string.wine_shortcuts);
    static final GameControls DOS_SHORTCUTS = new GameControls("dosbox_container", R.string.dosbox_shortcuts);
    private static final Action[] DIRECTIONS = {
            action("up", "向上移动", KEYCODE_DPAD_UP, KEYCODE_DPAD_UP),
            action("down", "向下移动", KEYCODE_DPAD_DOWN, KEYCODE_DPAD_DOWN),
            action("left", "向左移动", KEYCODE_DPAD_LEFT, KEYCODE_DPAD_LEFT),
            action("right", "向右移动", KEYCODE_DPAD_RIGHT, KEYCODE_DPAD_RIGHT)
    };
    private static final Action[] SWORD_THREE = {
            action("menu", "主菜单／战斗指令", KEYCODE_ENTER, KEYCODE_BUTTON_START),
            action("back", "放弃／返回", KEYCODE_ESCAPE, KEYCODE_BUTTON_X),
            action("run", "切换跑步／走路", KEYCODE_R, KEYCODE_BUTTON_Y),
            action("item_menu", "切换物品子菜单", KEYCODE_MOVE_END),
            action("party", "切换人物", KEYCODE_SHIFT_RIGHT),
            action("screenshot", "截图", KEYCODE_P)
    };
    private static final Action[] TWIN_THREE = {
            action("run", "切换跑步／走路", KEYCODE_SHIFT_LEFT, KEYCODE_BUTTON_Y),
            action("leader", "切换领队", KEYCODE_W, KEYCODE_BUTTON_L1),
            action("map", "小地图", KEYCODE_M, KEYCODE_BUTTON_SELECT),
            action("tab", "切换窗口", KEYCODE_TAB, KEYCODE_BUTTON_R1),
            action("previous_page", "上一页", KEYCODE_PAGE_UP),
            action("next_page", "下一页", KEYCODE_PAGE_DOWN)
    };
    private static final Action[] TWIN_BATTLE = {
            action("attack", "普通攻击", KEYCODE_A),
            action("skill", "招式", KEYCODE_F),
            action("item", "道具", KEYCODE_I),
            action("retreat", "撤退", KEYCODE_S),
            action("defend", "防御", KEYCODE_D),
            action("auto", "自动攻击", KEYCODE_U),
            action("repeat", "重复上一回合", KEYCODE_R)
    };

    static {
        Collections.addAll(WINDOWS_SHORTCUTS.actions,
                action("menu", "打开／关闭容器菜单", ContainerInput.MENU),
                action("keyboard", "显示软键盘", ContainerInput.KEYBOARD),
                action("fullscreen", "切换全屏", ContainerInput.FULLSCREEN),
                action("touch_controls", "触屏控制设置", ContainerInput.TOUCH_CONTROLS),
                action("exit", "退出容器", ContainerInput.EXIT));
        Collections.addAll(DOS_SHORTCUTS.actions,
                action("keyboard", "显示软键盘", ContainerInput.KEYBOARD),
                action("exit", "返回游戏库", ContainerInput.EXIT));

        register("swd1", R.string.sword_one, KEYCODE_SPACE, KEYCODE_CTRL_LEFT,
                action("menu", "系统设置", KEYCODE_ESCAPE, KEYCODE_BUTTON_START));
        register("swd2", R.string.sword_two, KEYCODE_SPACE, KEYCODE_CTRL_LEFT,
                action("menu", "主菜单", KEYCODE_ENTER, KEYCODE_BUTTON_START),
                action("previous_page", "姓名上一页", KEYCODE_PAGE_UP),
                action("next_page", "姓名下一页", KEYCODE_PAGE_DOWN),
                action("first", "跳到首项", KEYCODE_MOVE_HOME),
                action("last", "跳到末项", KEYCODE_MOVE_END),
                action("finish_name", "结束姓名选择", KEYCODE_ESCAPE));
        register("swd3", R.string.sword_three, KEYCODE_SPACE, KEYCODE_CTRL_RIGHT, SWORD_THREE);
        register("tianzhihen", R.string.tianzhihen, KEYCODE_SPACE, KEYCODE_CTRL_RIGHT, SWORD_THREE);

        registerGroups("pal1", R.string.pal_one, KEYCODE_SPACE, KEYCODE_ESCAPE,
                palBattle("逃跑", "重复上一回合", "投掷", "状态"),
                new Action[]{action("previous_page", "上一页", KEYCODE_PAGE_UP, KEYCODE_BUTTON_L1),
                        action("next_page", "下一页", KEYCODE_PAGE_DOWN, KEYCODE_BUTTON_R1),
                        action("first", "跳到首项", KEYCODE_MOVE_HOME),
                        action("last", "跳到末项", KEYCODE_MOVE_END)});
        registerGroups("pal2", R.string.pal_two, KEYCODE_SPACE, KEYCODE_ESCAPE,
                palBattle("快速存档／逃跑", "切换跑步／重复上一回合", "投掷", "存档列表／战斗状态"),
                new Action[]{action("alchemy", "炼蛊", KEYCODE_B),
                        action("magic", "使用仙术", KEYCODE_T),
                        action("load", "读档列表", KEYCODE_L),
                        action("screenshot", "截图", KEYCODE_P),
                        action("previous_page", "上一页", KEYCODE_PAGE_UP),
                        action("next_page", "下一页", KEYCODE_PAGE_DOWN),
                        action("first", "跳到首项", KEYCODE_MOVE_HOME),
                        action("last", "跳到末项", KEYCODE_MOVE_END)});
        register("pal3", R.string.pal_three, KEYCODE_ENTER, KEYCODE_ESCAPE,
                action("interact", "互动／跳跃／继续对话", KEYCODE_SPACE, KEYCODE_BUTTON_X),
                action("camera_clockwise", "顺时针旋转视角", KEYCODE_A, KEYCODE_BUTTON_L1),
                action("camera_counterclockwise", "逆时针旋转视角", KEYCODE_D, KEYCODE_BUTTON_R1),
                action("map", "大地图", KEYCODE_M, KEYCODE_BUTTON_START),
                action("story", "剧情选择", KEYCODE_U, KEYCODE_BUTTON_SELECT),
                action("party", "切换角色", KEYCODE_TAB, KEYCODE_BUTTON_Y));
        registerGroups("new_pal", R.string.new_pal, KEYCODE_SPACE, KEYCODE_ESCAPE,
                palBattle("逃跑", "切换跑步／重复上一回合", "装备／投掷", "状态"),
                new Action[]{action("magic", "仙术", KEYCODE_T),
                        action("previous_page", "上一页／向右上移动", KEYCODE_PAGE_UP),
                        action("next_page", "下一页／向右下移动", KEYCODE_PAGE_DOWN),
                        action("first", "跳到首项／向左上移动", KEYCODE_MOVE_HOME),
                        action("last", "跳到末项／向左下移动", KEYCODE_MOVE_END)});

        register("twin_heroes", R.string.twin_heroes, KEYCODE_SPACE, KEYCODE_ESCAPE);
        register("twin_heroes_2", R.string.twin_heroes_two, KEYCODE_SPACE, KEYCODE_ESCAPE);
        registerGroups("twin_heroes_3", R.string.twin_heroes_three, KEYCODE_SPACE, KEYCODE_ESCAPE,
                TWIN_THREE, TWIN_BATTLE, slots(9, KEYCODE_NUMPAD_1));
        registerGroups("twin_heroes_3_moon", R.string.twin_heroes_moon, KEYCODE_SPACE, KEYCODE_ESCAPE,
                TWIN_THREE, TWIN_BATTLE, slots(9, KEYCODE_NUMPAD_1));
        registerGroups("twin_heroes_prequel", R.string.twin_heroes_prequel, KEYCODE_SPACE, KEYCODE_ESCAPE,
                TWIN_BATTLE, slots(8, KEYCODE_1),
                new Action[]{action("map_skill", "切换地图技能", KEYCODE_TAB, KEYCODE_BUTTON_Y),
                        action("map", "小地图", KEYCODE_M, KEYCODE_BUTTON_SELECT)});

        register("jinyong", R.string.jin_yong, KEYCODE_SPACE, KEYCODE_ESCAPE);
        registerGroups(new GameControls("handkerchief", R.string.handkerchief, KEYCODE_SPACE,
                action("cancel", "取消／退出提示", KEYCODE_ESCAPE, KEYCODE_BUTTON_START)), new Action[]{
                action("jump", "跳跃", KEYCODE_A, KEYCODE_BUTTON_B),
                action("shoot", "射击", KEYCODE_X, KEYCODE_BUTTON_X),
                action("switch", "切换队员／上下载具", KEYCODE_Z, KEYCODE_BUTTON_L1),
                action("bomb", "投掷策反弹", KEYCODE_C, KEYCODE_BUTTON_R1),
                action("help", "帮助", KEYCODE_F1),
                action("save", "存档", KEYCODE_F2),
                action("stop", "结束当前游戏", KEYCODE_F4)});
    }

    final String id;
    final int title;
    final List<Action> actions = new ArrayList<>();

    private GameControls(String id, int title) {
        this.id = id;
        this.title = title;
    }

    private GameControls(String id, int title, int confirm, Action cancel) {
        this(id, title);
        actions.add(action("confirm", "确认", confirm, KEYCODE_BUTTON_A));
        actions.add(cancel);
        Collections.addAll(actions, DIRECTIONS);
    }

    private static void register(String id, int title, int confirm, int cancel, Action... extras) {
        registerGroups(id, title, confirm, cancel, extras);
    }

    private static void registerGroups(String id, int title, int confirm, int cancel, Action[]... groups) {
        registerGroups(new GameControls(id, title, confirm,
                action("cancel", "取消", cancel, KEYCODE_BUTTON_B)), groups);
    }

    private static void registerGroups(GameControls game, Action[]... groups) {
        for (Action[] group : groups) {
            Collections.addAll(game.actions, group);
        }
        GAMES.put(game.id, game);
    }

    static GameControls get(String id) {
        if (WINDOWS_SHORTCUTS.id.equals(id)) return WINDOWS_SHORTCUTS;
        if (DOS_SHORTCUTS.id.equals(id)) return DOS_SHORTCUTS;
        return GAMES.get(id);
    }

    static Iterable<GameControls> games() {
        return GAMES.values();
    }

    private static Action[] palBattle(String retreat, String repeat, String throwItem, String status) {
        return new Action[]{action("retreat", retreat, KEYCODE_Q),
                action("repeat", repeat, KEYCODE_R, KEYCODE_BUTTON_X),
                action("throw", throwItem, KEYCODE_W),
                action("item", "使用道具", KEYCODE_E),
                action("auto", "围攻", KEYCODE_A),
                action("status", status, KEYCODE_S),
                action("defend", "防御", KEYCODE_D),
                action("attack_magic", "自动使用最强仙术", KEYCODE_F)};
    }

    private static Action[] slots(int count, int first) {
        Action[] slots = new Action[count];
        for (int i = 0; i < count; i++) {
            int number = i + 1;
            slots[i] = action("slot_" + number, "战斗快捷栏 " + number, first + i);
        }
        return slots;
    }

    private static Action action(String id, String label, int target) {
        return action(id, label, target, KEYCODE_UNKNOWN);
    }

    private static Action action(String id, String label, int target, int defaultInput) {
        return new Action(id, label, target, defaultInput);
    }

    int input(Context context, Action action) {
        SharedPreferences preferences = preferences(context);
        if (!preferences.contains(action.id) && action.defaultInput != KEYCODE_UNKNOWN) {
            for (Action other : actions) {
                if (other != action
                        && preferences.getInt(other.id, KEYCODE_UNKNOWN) == action.defaultInput) {
                    return KEYCODE_UNKNOWN;
                }
            }
        }
        return preferences.getInt(action.id, action.defaultInput);
    }

    void bind(Context context, Action action, int key) {
        preferences(context).edit().putInt(action.id, key).apply();
    }

    void reset(Context context) {
        preferences(context).edit().clear().apply();
    }

    int[] bindings(Context context) {
        // The child process gets a launch snapshot even if it is already cached.
        int[] bindings = new int[actions.size() * 2];
        int position = 0;
        for (Action action : actions) {
            int key = input(context, action);
            if (key != KEYCODE_UNKNOWN) {
                bindings[position++] = key;
                bindings[position++] = action.target;
            }
        }
        return Arrays.copyOf(bindings, position);
    }

    private SharedPreferences preferences(Context context) {
        return context.getSharedPreferences("game_controls_" + id, Context.MODE_PRIVATE);
    }

    static final class Action {
        final String id;
        final String label;
        private final int target;
        private final int defaultInput;

        Action(String id, String label, int target, int defaultInput) {
            this.id = id;
            this.label = label;
            this.target = target;
            this.defaultInput = defaultInput;
        }
    }
}
