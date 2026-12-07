package com.retrooldgame.launcher;

import android.app.AlertDialog;
import android.app.Activity;
import android.content.Intent;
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
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.function.Consumer;

public class LibraryActivity extends Activity {
    static final int BACKGROUND = Color.rgb(26, 34, 29);
    static final int TITLE = Color.rgb(245, 237, 217);
    static final int SECTION = Color.rgb(222, 197, 142);
    static final int DETAILS = Color.rgb(182, 199, 185);
    private final List<Runnable> statuses = new ArrayList<>();
    private GameLibrary library;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        // A launcher relaunch can add a second library screen above the running game.
        Intent intent = getIntent();
        if (!isTaskRoot() && Intent.ACTION_MAIN.equals(intent.getAction())
                && intent.hasCategory(Intent.CATEGORY_LAUNCHER)) {
            finish();
            return;
        }
        library = new GameLibrary(this);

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

        TextView swordOneStatus = addDosGame(sword, "swd1");
        addDosGame(sword, "swd2");

        addWindowsGame(sword, "swd3");
        GameControls tianzhihen = GameControls.get("tianzhihen");
        addGame(sword, "tianzhihen", "tianzhihen", R.string.tianzhihen_ready,
                directory -> startActivity(new Intent(this, com.softstar.swd3e.StartActivity.class)
                        .putExtra(com.softstar.swd3e.StartActivity.EXTRA_OBB,
                                library.entry(directory, "tianzhihen").getAbsolutePath())
                        .putExtra(GameInput.EXTRA_PENDING_BINDINGS, tianzhihen.bindings(this))));

        addGame(paladin, "pal1", "pal1", com.retrooldgame.games.pal1.R.string.pal1_local_ready,
                directory -> PalOne.open(this, directory, GameControls.get("pal1").bindings(this)));
        addWindowsGame(paladin, "pal2");
        addGame(paladin, "pal3", "pal3", com.retrooldgame.games.pal3.R.string.pal3_ready,
                directory -> PalThree.open(this, directory, GameControls.get("pal3").bindings(this)));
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
        addDosGame(addColumn(otherRow, 12), "jinyong");
        addWindowsGame(addColumn(otherRow, 0), "handkerchief");

        setContentView(screen);
        if (state == null && !library.isInitialized()) {
            AlertDialog.Builder prompt = new AlertDialog.Builder(this)
                    .setTitle(R.string.library_import_button)
                    .setNegativeButton(android.R.string.cancel, null);
            if (library.hasConfiguredDirectory()) {
                prompt.setMessage(R.string.library_first_import)
                        .setPositiveButton(R.string.library_choose_zip, (dialog, which) ->
                                startActivity(new Intent(this, LibraryImportActivity.class)))
                        .setNeutralButton(R.string.library_directory, (dialog, which) -> openDirectorySettings());
            } else {
                prompt.setMessage(R.string.library_directory_required)
                        .setPositiveButton(R.string.library_directory, (dialog, which) -> openDirectorySettings());
            }
            prompt.show();
        }
        if (state == null && !screen.isInTouchMode()) {
            ((View) swordOneStatus.getParent()).requestFocus();
        }
    }

    private void openDirectorySettings() {
        startActivity(new Intent(this, InputSettingsActivity.class)
                .putExtra(InputSettingsActivity.EXTRA_LIBRARY_DIRECTORY, true));
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (library == null) {
            return;
        }
        library = new GameLibrary(this);
        for (Runnable refresh : statuses) {
            refresh.run();
        }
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
        return super.dispatchKeyEvent(event);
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

    private TextView addGame(LinearLayout group, String game, String dataId, int ready, Consumer<File> open) {
        int label = GameControls.get(game).title;
        LinearLayout card = verticalLayout();
        card.setBackgroundResource(R.drawable.game_card);
        card.setPadding(dp(12), dp(6), dp(12), dp(6));
        card.setFocusable(true);
        card.setOnClickListener(view -> {
            File directory = library.directory(dataId);
            if (directory != null) {
                open.accept(directory);
            } else {
                new AlertDialog.Builder(this)
                        .setTitle(label)
                        .setMessage(R.string.library_game_missing_help)
                        .setPositiveButton(android.R.string.ok, null)
                        .show();
            }
        });

        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = dp(5);
        group.addView(card, params);

        TextView name = text(getString(label), 18, TITLE);
        name.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        card.addView(name);
        TextView status = text("", 13, DETAILS);
        card.addView(status);
        statuses.add(() -> status.setText(library.directory(dataId) == null
                ? R.string.library_game_missing : ready));
        return status;
    }

    private TextView addDosGame(LinearLayout group, String game) {
        GameControls controls = GameControls.get(game);
        return addGame(group, game, game, com.retrooldgame.games.dos.R.string.dos_ready,
                directory -> DosGames.open(this, game, directory, controls.bindings(this),
                        GameControls.DOS_SHORTCUTS.bindings(this)));
    }

    private void addWindowsGame(LinearLayout group, String game) {
        GameControls controls = GameControls.get(game);
        String dataId = game.equals("twin_heroes_3_moon") ? "twin_heroes_3" : game;
        addGame(group, game, dataId, com.retrooldgame.games.windows.R.string.windows_ready,
                directory -> WindowsGames.open(this, library.entry(directory, dataId),
                        directory.getParentFile(), controls.bindings(this),
                        GameControls.WINDOWS_SHORTCUTS.bindings(this)));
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
