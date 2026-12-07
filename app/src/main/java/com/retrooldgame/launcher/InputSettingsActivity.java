package com.retrooldgame.launcher;

import static android.view.KeyEvent.*;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.provider.DocumentsContract;
import android.text.InputType;
import android.view.Gravity;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.retrooldgame.engines.androidruntimes.GameInput;
import java.io.IOException;
import java.nio.file.NoSuchFileException;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONException;

public final class InputSettingsActivity extends Activity {
    static final String EXTRA_LIBRARY_DIRECTORY = "retro.openLibraryDirectory";
    private static final int LIBRARY_STORAGE_PERMISSION = 1;
    private static final int PICK_LIBRARY_DIRECTORY = 2;
    private AlertDialog directoryDialog;
    private EditText directoryInput;
    private boolean showGameList;
    private GameControls game;
    private final Map<GameControls.Action, TextView> bindingLabels = new LinkedHashMap<>();

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (state != null) {
            showGameList = state.getBoolean("gameList");
            game = GameControls.get(state.getString("game"));
        }
        showPage();
        if (state != null && state.containsKey("directoryInput")) {
            showLibraryDirectory();
            directoryInput.setText(state.getString("directoryInput"));
        } else if (state == null && getIntent().getBooleanExtra(EXTRA_LIBRARY_DIRECTORY, false)) {
            showLibraryDirectory();
        }
    }

    @Override
    protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        state.putBoolean("gameList", showGameList);
        if (game != null) {
            state.putString("game", game.id);
        }
        if (directoryInput != null) {
            state.putString("directoryInput", directoryInput.getText().toString());
        }
    }

    private void showPage() {
        bindingLabels.clear();
        LinearLayout screen = vertical();
        screen.setPadding(dp(24), dp(12), dp(24), dp(12));
        screen.setBackgroundColor(LibraryActivity.BACKGROUND);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        String title = game != null ? getString(game.title) : showGameList ? "操作设置" : "设置";
        TextView heading = text(title, 25, LibraryActivity.TITLE);
        heading.setTypeface(Typeface.SERIF, Typeface.BOLD);
        header.addView(heading, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        if (game != null) {
            LinearLayout.LayoutParams resetParams = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            resetParams.setMarginEnd(dp(8));
            header.addView(button("恢复默认", this::confirmReset), resetParams);
        }
        header.addView(button("返回", this::onBackPressed));
        screen.addView(header);

        ScrollView scroll = new ScrollView(this);
        LinearLayout rows = vertical();
        rows.setPadding(0, dp(10), 0, 0);
        scroll.addView(rows);
        screen.addView(scroll, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        setContentView(screen);

        if (game != null) {
            if (game == GameControls.WINDOWS_SHORTCUTS || game == GameControls.DOS_SHORTCUTS) {
                addRow(rows, text("容器快捷键优先于游戏按键。Android 返回键仍可使用。", 16, LibraryActivity.SECTION));
            }
            for (GameControls.Action action : game.actions) {
                addBinding(rows, action);
            }
        } else if (showGameList) {
            for (GameControls entry : GameControls.games()) {
                addRow(rows, button(getString(entry.title), () -> {
                    game = entry;
                    showPage();
                }));
            }
        } else {
            GameLibrary library = new GameLibrary(this);
            String path = library.hasConfiguredDirectory() ? library.directoryPath()
                    : getString(R.string.library_directory_unset);
            addRow(rows, button(getString(R.string.library_directory) + "\n" + path, this::showLibraryDirectory));
            addRow(rows, button(getString(R.string.library_import_button), this::openLibraryImport));
            addRow(rows, button("操作设置", () -> {
                showGameList = true;
                showPage();
            }));
            addContainerSettings(rows, GameControls.WINDOWS_SHORTCUTS);
            addContainerSettings(rows, GameControls.DOS_SHORTCUTS);
        }
        if (!screen.isInTouchMode() && rows.getChildCount() > 0) {
            rows.getChildAt(0).requestFocus();
        }
    }

    private void addContainerSettings(LinearLayout rows, GameControls settings) {
        addRow(rows, button(getString(settings.title), () -> {
            game = settings;
            showPage();
        }));
    }

    private void openLibraryImport() {
        if (new GameLibrary(this).hasConfiguredDirectory()) {
            startActivity(new Intent(this, LibraryImportActivity.class));
            return;
        }
        new AlertDialog.Builder(this)
                .setTitle(R.string.library_import_button)
                .setMessage(R.string.library_directory_required)
                .setPositiveButton(R.string.library_directory, (dialog, which) -> showLibraryDirectory())
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void showLibraryDirectory() {
        GameLibrary library = new GameLibrary(this);
        LinearLayout content = vertical();
        content.setPadding(dp(20), dp(6), dp(20), 0);
        directoryInput = new EditText(this);
        directoryInput.setSingleLine(true);
        directoryInput.setHint(R.string.library_directory_path);
        directoryInput.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        directoryInput.setText(library.directoryPath());
        content.addView(directoryInput);
        addRow(content, button(getString(R.string.library_browse_directory), this::chooseLibraryDirectory));
        addRow(content, button(getString(R.string.library_directory_use_downloads),
                () -> directoryInput.setText(library.downloadDirectoryPath())));

        AlertDialog.Builder builder = new AlertDialog.Builder(this)
                .setTitle(R.string.library_directory)
                .setMessage(R.string.library_directory_help)
                .setView(content)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.library_directory_save, null);
        if (library.hasConfiguredDirectory()) {
            builder.setNeutralButton(R.string.library_directory_clear, (dialog, which) -> {
                library.clearConfiguredDirectory();
                showPage();
            });
        }
        directoryDialog = builder.create();
        directoryDialog.setOnDismissListener(dialog -> {
            directoryDialog = null;
            directoryInput = null;
        });
        directoryDialog.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN);
        directoryDialog.show();
        directoryDialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> saveLibraryDirectory(true));
    }

    private void chooseLibraryDirectory() {
        Intent picker = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE)
                .putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .putExtra(DocumentsContract.EXTRA_INITIAL_URI, DocumentsContract.buildDocumentUri(
                        LibraryDirectoryPicker.EXTERNAL_STORAGE, "primary:Download"));
        try {
            startActivityForResult(picker, PICK_LIBRARY_DIRECTORY);
        } catch (ActivityNotFoundException error) {
            directoryInput.setError(getString(R.string.library_picker_unavailable));
        }
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request != PICK_LIBRARY_DIRECTORY || result != RESULT_OK || directoryInput == null) {
            return;
        }
        Uri uri = data == null ? null : data.getData();
        String path = LibraryDirectoryPicker.localPath(this, uri);
        if (path == null) {
            directoryInput.setError(getString(R.string.library_directory_local_only));
            return;
        }
        directoryInput.setText(path);
        saveLibraryDirectory(true);
    }

    private void saveLibraryDirectory(boolean requestStorage) {
        try {
            new GameLibrary(this).configureDirectory(directoryInput.getText().toString().trim());
        } catch (GameLibrary.ImportException error) {
            directoryInput.setError(getString(error.message, error.arguments));
            return;
        } catch (JSONException error) {
            directoryInput.setError(getString(R.string.library_manifest_missing));
            return;
        } catch (IOException | SecurityException error) {
            if (requestStorage && (checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE)
                    != PackageManager.PERMISSION_GRANTED
                    || checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)
                    != PackageManager.PERMISSION_GRANTED)) {
                requestPermissions(new String[]{Manifest.permission.READ_EXTERNAL_STORAGE,
                        Manifest.permission.WRITE_EXTERNAL_STORAGE}, LIBRARY_STORAGE_PERMISSION);
            } else {
                int message = error instanceof NoSuchFileException
                        ? R.string.library_directory_invalid : R.string.library_directory_permission;
                directoryInput.setError(getString(message));
            }
            return;
        }
        directoryDialog.dismiss();
        showPage();
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grants) {
        super.onRequestPermissionsResult(requestCode, permissions, grants);
        if (requestCode == LIBRARY_STORAGE_PERMISSION && directoryDialog != null) {
            saveLibraryDirectory(false);
        }
    }

    private void addBinding(LinearLayout rows, GameControls.Action action) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        decorate(row, () -> capture(action));
        TextView label = text(action.label, 17, LibraryActivity.TITLE);
        row.addView(label, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        TextView binding = text(keyName(game.input(this, action)), 16, LibraryActivity.SECTION);
        row.addView(binding);
        bindingLabels.put(action, binding);
        addRow(rows, row);
    }

    private void capture(GameControls.Action action) {
        AlertDialog dialog = new AlertDialog(this) {
            private int hatKey;

            @Override
            public boolean dispatchGenericMotionEvent(MotionEvent event) {
                if (!event.isFromSource(InputDevice.SOURCE_JOYSTICK)) {
                    return super.dispatchGenericMotionEvent(event);
                }
                if (hatKey != 0) {
                    if (!GameInput.isHatDirection(event, hatKey)) {
                        int released = hatKey;
                        hatKey = 0;
                        setBinding(action, released, this);
                    }
                    return true;
                }
                for (int key = KEYCODE_DPAD_UP; key <= KEYCODE_DPAD_RIGHT; key++) {
                    if (GameInput.isHatDirection(event, key)) {
                        hatKey = key;
                        return true;
                    }
                }
                return super.dispatchGenericMotionEvent(event);
            }
        };
        dialog.setTitle(action.label);
        dialog.setMessage("按下并松开要绑定的手柄按钮或键盘按键");
        dialog.setButton(DialogInterface.BUTTON_NEGATIVE, "返回", (ignored, which) -> {});
        dialog.setButton(DialogInterface.BUTTON_NEUTRAL, "清除绑定", (ignored, which) -> {
            game.bind(this, action, KEYCODE_UNKNOWN);
            refreshBindings();
        });
        dialog.setOnKeyListener((ignored, key, event) -> {
            if (!canBind(event)) {
                return false;
            }
            if (event.getAction() == ACTION_UP && !event.isCanceled()) {
                setBinding(action, key, dialog);
            }
            return true;
        });
        dialog.show();
    }

    private void setBinding(GameControls.Action action, int key, AlertDialog dialog) {
        for (GameControls.Action other : game.actions) {
            if (other != action && game.input(this, other) == key) {
                Toast.makeText(this, "此按键已绑定到“" + other.label + "”", Toast.LENGTH_SHORT).show();
                return;
            }
        }
        game.bind(this, action, key);
        refreshBindings();
        dialog.dismiss();
    }

    private void confirmReset() {
        new AlertDialog.Builder(this)
                .setMessage("恢复本游戏的默认操作设置？")
                .setNegativeButton("返回", null)
                .setPositiveButton("恢复", (dialog, which) -> {
                    game.reset(this);
                    refreshBindings();
                }).show();
    }

    private void refreshBindings() {
        for (Map.Entry<GameControls.Action, TextView> entry : bindingLabels.entrySet()) {
            entry.getValue().setText(keyName(game.input(this, entry.getKey())));
        }
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        View focused = getCurrentFocus();
        if (event.getKeyCode() == KEYCODE_BUTTON_A && focused != null && focused.isClickable()) {
            if (event.getAction() == ACTION_UP && !event.isCanceled()) {
                focused.performClick();
            }
            return true;
        }
        if (event.getKeyCode() == KEYCODE_BUTTON_B) {
            if (event.getAction() == ACTION_UP && !event.isCanceled()) {
                onBackPressed();
            }
            return true;
        }
        return super.dispatchKeyEvent(event);
    }

    @Override
    public void onBackPressed() {
        if (game != null) {
            game = null;
        } else if (showGameList) {
            showGameList = false;
        } else {
            finish();
            return;
        }
        showPage();
    }

    private static boolean canBind(KeyEvent event) {
        int key = event.getKeyCode();
        return event.isPrintingKey() || KeyEvent.isModifierKey(key) || KeyEvent.isGamepadButton(key)
                || (key >= KEYCODE_DPAD_UP && key <= KEYCODE_DPAD_CENTER)
                || (key >= KEYCODE_F1 && key <= KEYCODE_F12)
                || (key >= KEYCODE_NUMPAD_0 && key <= KEYCODE_NUMPAD_RIGHT_PAREN)
                || key == KEYCODE_ENTER || key == KEYCODE_SPACE || key == KEYCODE_ESCAPE || key == KEYCODE_DEL
                || key == KEYCODE_TAB || key == KEYCODE_PAGE_UP || key == KEYCODE_PAGE_DOWN
                || key == KEYCODE_MOVE_HOME || key == KEYCODE_MOVE_END || key == KEYCODE_INSERT;
    }

    private static String keyName(int key) {
        switch (key) {
            case KEYCODE_UNKNOWN: return "未绑定";
            case KEYCODE_DPAD_UP: return "↑";
            case KEYCODE_DPAD_DOWN: return "↓";
            case KEYCODE_DPAD_LEFT: return "←";
            case KEYCODE_DPAD_RIGHT: return "→";
            case KEYCODE_SPACE: return "空格";
            default:
                String name = KeyEvent.keyCodeToString(key).replace("KEYCODE_", "");
                return KeyEvent.isGamepadButton(key) ? "手柄 " + name.replace("BUTTON_", "") : name;
        }
    }

    private TextView button(String label, Runnable click) {
        TextView button = text(label, 17, LibraryActivity.TITLE);
        decorate(button, click);
        return button;
    }

    private void decorate(View view, Runnable click) {
        view.setBackgroundResource(R.drawable.game_card);
        view.setPadding(dp(14), dp(10), dp(14), dp(10));
        view.setFocusable(true);
        view.setOnClickListener(ignored -> click.run());
    }

    private void addRow(LinearLayout rows, View row) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = dp(5);
        rows.addView(row, params);
    }

    private LinearLayout vertical() {
        LinearLayout view = new LinearLayout(this);
        view.setOrientation(LinearLayout.VERTICAL);
        return view;
    }

    private TextView text(String label, int size, int color) {
        TextView view = new TextView(this);
        view.setText(label);
        view.setTextSize(size);
        view.setTextColor(color);
        return view;
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }
}
