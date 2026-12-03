package com.retrooldgame.launcher;

import android.Manifest;
import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.retrooldgame.engines.androidruntimes.GameInput;
import com.retrooldgame.games.dos.DosGames;
import com.retrooldgame.games.pal1.PalOne;
import com.retrooldgame.games.pal3.PalThree;
import com.retrooldgame.games.windows.WindowsGames;
import java.util.LinkedHashMap;
import java.util.Map;

public class LibraryActivity extends Activity {
    static final int BACKGROUND = Color.rgb(26, 34, 29);
    static final int TITLE = Color.rgb(245, 237, 217);
    static final int SECTION = Color.rgb(222, 197, 142);
    static final int DETAILS = Color.rgb(182, 199, 185);
    private static final int STORAGE_REQUEST = 1;
    private final Map<String, TextView> windowsStatuses = new LinkedHashMap<>();
    private TextView palOneStatus;
    private TextView palThreeStatus;
    private Runnable pendingGame;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);

        ScrollView screen = new ScrollView(this);
        screen.setFillViewport(true);
        screen.setBackgroundColor(BACKGROUND);

        LinearLayout content = verticalLayout();
        content.setPadding(dp(24), dp(12), dp(24), dp(12));
        screen.addView(content);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(android.view.Gravity.CENTER_VERTICAL);
        TextView heading = text(getString(R.string.library_name), 27, TITLE);
        heading.setTypeface(Typeface.SERIF, Typeface.BOLD);
        header.addView(heading, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        TextView settings = text("设置", 16, TITLE);
        settings.setBackgroundResource(R.drawable.game_card);
        settings.setPadding(dp(17), dp(8), dp(17), dp(8));
        settings.setFocusable(true);
        settings.setOnClickListener(view -> startActivity(new Intent(this, InputSettingsActivity.class)));
        header.addView(settings);
        content.addView(header);

        LinearLayout shelves = addRow(content, 8);
        LinearLayout sword = addSeries(shelves, R.string.sword_series, 12);
        LinearLayout paladin = addSeries(shelves, R.string.paladin_series, 0);

        int dosStatus = com.retrooldgame.games.dos.R.string.dos_ready;
        TextView swordOneStatus = addDosGame(sword, "swd1", dosStatus, "SwdDos1.zip");
        addDosGame(sword, "swd2", dosStatus, "SwdDos2Gold.zip");

        addWindowsGame(sword, "swd3");
        GameControls tianzhihen = GameControls.get("tianzhihen");
        addGame(sword, tianzhihen.title, R.string.tianzhihen_data,
                () -> startActivity(new Intent(this, com.softstar.swd3e.StartActivity.class)
                        .putExtra(GameInput.EXTRA_PENDING_BINDINGS, tianzhihen.bindings(this))));

        GameControls palOne = GameControls.get("pal1");
        palOneStatus = addGame(paladin, palOne.title, PalOne.status(this),
                () -> PalOne.open(this, palOne.bindings(this)));
        ((View) palOneStatus.getParent()).setOnLongClickListener(view -> {
            withGameStorage(() -> PalOne.configure(this, palOne.bindings(this)));
            return true;
        });
        addWindowsGame(paladin, "pal2");
        GameControls palThree = GameControls.get("pal3");
        palThreeStatus = addGame(paladin, palThree.title, PalThree.status(this),
                () -> PalThree.open(this, palThree.bindings(this)));
        addWindowsGame(paladin, "new_pal");

        LinearLayout twinHeroes = addSection(content, R.string.twin_heroes_series);
        LinearLayout twinHeroesRow = addRow(twinHeroes, 0);
        LinearLayout twinHeroesLeft = addColumn(twinHeroesRow, 12);
        LinearLayout twinHeroesRight = addColumn(twinHeroesRow, 0);
        addWindowsGame(twinHeroesLeft, "twin_heroes");
        addWindowsGame(twinHeroesRight, "twin_heroes_2");
        addWindowsGame(twinHeroesLeft, "twin_heroes_3");
        addWindowsGame(twinHeroesRight, "twin_heroes_3_moon");
        addWindowsGame(twinHeroesLeft, "twin_heroes_prequel");

        LinearLayout otherGames = addSection(content, R.string.other_games);
        LinearLayout otherRow = addRow(otherGames, 0);
        addDosGame(addColumn(otherRow, 12), "jinyong", dosStatus, "RetroOldGame/JinYongDOS.zip", "JinYongDOS.zip");
        addWindowsGame(addColumn(otherRow, 0), "handkerchief");

        setContentView(screen);
        if (state == null && !screen.isInTouchMode()) {
            ((View) swordOneStatus.getParent()).requestFocus();
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        for (Map.Entry<String, TextView> entry : windowsStatuses.entrySet()) {
            entry.getValue().setText(WindowsGames.status(this, entry.getKey()));
        }
        palOneStatus.setText(PalOne.status(this));
        palThreeStatus.setText(PalThree.status(this));
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        View selected = getCurrentFocus();
        if (event.getKeyCode() == KeyEvent.KEYCODE_BUTTON_A && selected != null && selected.isClickable()) {
            if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) {
                selected.performClick();
            }
            return true;
        }
        if (event.getKeyCode() == KeyEvent.KEYCODE_BUTTON_X && selected != null
                && selected.isLongClickable()) {
            if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) {
                selected.performLongClick();
            }
            return true;
        }
        return super.dispatchKeyEvent(event);
    }

    private void withGameStorage(Runnable open) {
        if (hasGameStorage()) {
            open.run();
        } else {
            pendingGame = open;
            requestPermissions(new String[]{Manifest.permission.READ_EXTERNAL_STORAGE,
                    Manifest.permission.WRITE_EXTERNAL_STORAGE}, STORAGE_REQUEST);
        }
    }

    private boolean hasGameStorage() {
        return checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE)
                    == PackageManager.PERMISSION_GRANTED
                && checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)
                    == PackageManager.PERMISSION_GRANTED;
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] results) {
        super.onRequestPermissionsResult(requestCode, permissions, results);
        if (requestCode == STORAGE_REQUEST) {
            Runnable open = pendingGame;
            pendingGame = null;
            if (open != null && hasGameStorage()) {
                open.run();
            }
        }
    }

    private LinearLayout addSeries(LinearLayout shelves, int label, int rightMargin) {
        LinearLayout group = addColumn(shelves, rightMargin);
        addSectionHeading(group, label);
        return group;
    }

    private LinearLayout addSection(LinearLayout content, int label) {
        LinearLayout group = verticalLayout();
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.topMargin = dp(4);
        content.addView(group, params);
        addSectionHeading(group, label);
        return group;
    }

    private LinearLayout addRow(LinearLayout parent, int topMargin) {
        LinearLayout row = new LinearLayout(this);
        row.setBaselineAligned(false);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.topMargin = dp(topMargin);
        parent.addView(row, params);
        return row;
    }

    private LinearLayout addColumn(LinearLayout row, int rightMargin) {
        LinearLayout group = verticalLayout();
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1);
        params.rightMargin = dp(rightMargin);
        row.addView(group, params);
        return group;
    }

    private void addSectionHeading(LinearLayout group, int label) {
        TextView heading = text(getString(label), 17, SECTION);
        heading.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        heading.setPadding(dp(2), 0, 0, dp(6));
        group.addView(heading);
    }

    private TextView addGame(LinearLayout group, int label, int details, Runnable open) {
        LinearLayout card = verticalLayout();
        card.setBackgroundResource(R.drawable.game_card);
        card.setPadding(dp(12), dp(6), dp(12), dp(6));
        card.setFocusable(true);
        card.setOnClickListener(view -> withGameStorage(open));

        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = dp(5);
        group.addView(card, params);

        TextView name = text(getString(label), 18, TITLE);
        name.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        card.addView(name);
        TextView status = text(getString(details), 13, DETAILS);
        card.addView(status);
        return status;
    }

    private TextView addDosGame(LinearLayout group, String game, int status, String... archives) {
        GameControls controls = GameControls.get(game);
        return addGame(group, controls.title, status,
                () -> DosGames.open(this, game, controls.title, controls.bindings(this), archives));
    }

    private void addWindowsGame(LinearLayout group, String game) {
        GameControls controls = GameControls.get(game);
        TextView status = addGame(group, controls.title, WindowsGames.status(this, game),
                () -> WindowsGames.open(this, controls.title, game, controls.bindings(this)));
        ((View) status.getParent()).setOnLongClickListener(view -> {
            withGameStorage(() -> WindowsGames.configure(this, controls.title, game, controls.bindings(this)));
            return true;
        });
        windowsStatuses.put(game, status);
    }

    private LinearLayout verticalLayout() {
        LinearLayout layout = new LinearLayout(this);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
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
