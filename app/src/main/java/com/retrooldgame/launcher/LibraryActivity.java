package com.retrooldgame.launcher;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.os.Process;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.retrooldgame.games.dos.DosGames;
import com.retrooldgame.games.pal1.PalOne;
import com.retrooldgame.games.pal3.PalThree;
import com.retrooldgame.games.windows.WindowsGames;
import com.softstar.swd3e.StartActivity;
import java.util.LinkedHashMap;
import java.util.Map;

public class LibraryActivity extends Activity {
    private static final int BACKGROUND = Color.rgb(26, 34, 29);
    private static final int TITLE = Color.rgb(245, 237, 217);
    private static final int SECTION = Color.rgb(222, 197, 142);
    private static final int DETAILS = Color.rgb(182, 199, 185);
    private final Map<String, TextView> windowsStatuses = new LinkedHashMap<>();
    private TextView swordOneStatus;
    private TextView swordTwoStatus;
    private TextView palOneStatus;
    private TextView palThreeStatus;
    private TextView jinYongStatus;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);

        ScrollView screen = new ScrollView(this);
        screen.setFillViewport(true);
        screen.setBackgroundColor(BACKGROUND);

        LinearLayout content = verticalLayout();
        content.setPadding(dp(24), dp(12), dp(24), dp(12));
        screen.addView(content);

        TextView heading = text(getString(R.string.library_name), 27, TITLE);
        heading.setTypeface(Typeface.SERIF, Typeface.BOLD);
        content.addView(heading);

        LinearLayout shelves = addRow(content, 8);
        LinearLayout sword = addSeries(shelves, R.string.sword_series, 12);
        LinearLayout paladin = addSeries(shelves, R.string.paladin_series, 0);

        boolean supportsTianzhihen = supportsTianzhihen();
        TextView localGame = addGame(sword, R.string.tianzhihen,
                supportsTianzhihen ? R.string.local_game : R.string.tianzhihen_needs_32bit,
                this::openTianzhihen);
        int dosStatus = DosGames.status(this);
        swordOneStatus = addGame(sword, R.string.sword_one, dosStatus,
                () -> DosGames.open(this, R.string.sword_one));
        swordTwoStatus = addGame(sword, R.string.sword_two, dosStatus,
                () -> DosGames.open(this, R.string.sword_two));

        addWindowsGame(sword, R.string.sword_three, "swd3");

        palOneStatus = addGame(paladin, R.string.pal_one, PalOne.status(this),
                () -> PalOne.open(this));
        ((View) palOneStatus.getParent()).setOnLongClickListener(view -> {
            PalOne.configure(this);
            return true;
        });
        addWindowsGame(paladin, R.string.pal_two, "pal2");
        palThreeStatus = addGame(paladin, R.string.pal_three, PalThree.status(this),
                () -> PalThree.open(this));
        addWindowsGame(paladin, R.string.new_pal, "new_pal");

        LinearLayout twinHeroes = addSection(content, R.string.twin_heroes_series);
        LinearLayout twinHeroesRow = addRow(twinHeroes, 0);
        LinearLayout twinHeroesLeft = addColumn(twinHeroesRow, 12);
        LinearLayout twinHeroesRight = addColumn(twinHeroesRow, 0);
        addWindowsGame(twinHeroesLeft, R.string.twin_heroes, "twin_heroes");
        addWindowsGame(twinHeroesRight, R.string.twin_heroes_two, "twin_heroes_2");
        addWindowsGame(twinHeroesLeft, R.string.twin_heroes_three, "twin_heroes_3");
        addWindowsGame(twinHeroesRight, R.string.twin_heroes_moon, "twin_heroes_3_moon");
        addWindowsGame(twinHeroesLeft, R.string.twin_heroes_prequel, "twin_heroes_prequel");

        LinearLayout otherGames = addSection(content, R.string.other_games);
        LinearLayout otherRow = addRow(otherGames, 0);
        jinYongStatus = addGame(addColumn(otherRow, 12), R.string.jin_yong, dosStatus,
                () -> DosGames.open(this, R.string.jin_yong));
        addWindowsGame(addColumn(otherRow, 0), R.string.handkerchief, "handkerchief");

        setContentView(screen);
        if (state == null && !screen.isInTouchMode()) {
            ((View) localGame.getParent()).requestFocus();
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        int dosStatus = DosGames.status(this);
        swordOneStatus.setText(dosStatus);
        swordTwoStatus.setText(dosStatus);
        jinYongStatus.setText(dosStatus);
        for (Map.Entry<String, TextView> entry : windowsStatuses.entrySet()) {
            entry.getValue().setText(WindowsGames.status(this, entry.getKey()));
        }
        palOneStatus.setText(PalOne.status(this));
        palThreeStatus.setText(PalThree.status(this));
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request == DosGames.IMPORT_REQUEST && result == RESULT_OK
                && data != null && data.getData() != null) {
            DosGames.importArchive(this, data.getData());
        }
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        View selected = getCurrentFocus();
        if (event.getKeyCode() == KeyEvent.KEYCODE_BUTTON_A && selected instanceof LinearLayout
                && selected.isClickable()) {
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

    private boolean supportsTianzhihen() {
        if (Build.VERSION.SDK_INT >= 23) {
            return !Process.is64Bit();
        }
        return Build.VERSION.SDK_INT < 21
                || !getApplicationInfo().nativeLibraryDir.endsWith("/arm64");
    }

    private void openTianzhihen() {
        if (supportsTianzhihen()) {
            startActivity(new Intent(this, StartActivity.class));
        } else {
            new AlertDialog.Builder(this)
                    .setTitle(R.string.tianzhihen)
                    .setMessage(R.string.tianzhihen_needs_32bit)
                    .setPositiveButton(android.R.string.ok, null)
                    .show();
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
        card.setOnClickListener(view -> open.run());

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

    private void addWindowsGame(LinearLayout group, int title, String game) {
        TextView status = addGame(group, title, WindowsGames.status(this, game),
                () -> WindowsGames.open(this, title, game));
        ((View) status.getParent()).setOnLongClickListener(view -> {
            WindowsGames.configure(this, title, game);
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
