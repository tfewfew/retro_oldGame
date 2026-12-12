package com.winlator;

import android.content.Intent;
import android.os.AsyncTask;
import android.os.Bundle;
import android.system.ErrnoException;
import android.system.Os;
import android.util.Log;
import android.view.Gravity;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import com.retrooldgame.engines.androidruntimes.ContainerInput;
import com.retrooldgame.engines.androidruntimes.GameInput;
import com.winlator.container.Container;
import com.winlator.container.ContainerManager;
import com.winlator.container.DXWrappers;
import com.winlator.container.GraphicsDrivers;
import com.winlator.core.TarCompressorUtils;
import com.winlator.core.WineRegistryEditor;
import com.winlator.core.WineSocketPaths;
import com.winlator.xenvironment.RootFS;
import com.winlator.xenvironment.RootFSInstaller;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.StandardCopyOption;
import org.json.JSONException;
import org.json.JSONObject;

public final class RetroWineActivity extends AppCompatActivity {
    public static final String EXECUTABLE = "retro.windows.executable";
    public static final String LIBRARY = "retro.windows.library";
    static final String SCREEN_SIZE = "retro.windows.screen_size";
    static final String NEW_PAL_PROFILE = "retro.windows.new_pal";
    static final String HANDKERCHIEF_PROFILE = "retro.windows.handkerchief";
    static final String HANDKERCHIEF_DDRAW_INI = "retro-handkerchief-ddraw.ini";
    private static final String NEW_PAL_FONT_FILE = "retro-serif-tc.otf";
    private static final String NEW_PAL_FONT_FAMILY = "Retro Serif TC";
    private String executable;
    private String library;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        executable = getIntent().getStringExtra(EXECUTABLE);
        library = getIntent().getStringExtra(LIBRARY);
        if (executable == null || library == null || !new File(executable).isFile()) {
            showError("找不到可读取的 Windows 游戏程序。");
            return;
        }

        TextView progress = new TextView(this);
        progress.setText("正在准备 Windows 运行环境");
        progress.setGravity(Gravity.CENTER);
        setContentView(progress);
        RootFS root = RootFS.find(this);
        new AsyncTask<Void, Void, Boolean>() {
            @Override
            protected Boolean doInBackground(Void... ignored) {
                try {
                    File directory = root.getRootDir();
                    if (!root.isValid()) {
                        if ((!directory.isDirectory() && !directory.mkdirs())
                                || !TarCompressorUtils.extract(TarCompressorUtils.Type.ZSTD,
                                        RetroWineActivity.this, RootFSInstaller.FILENAME, directory)) {
                            return false;
                        }
                        root.createRFSVersionFile(RootFSInstaller.LATEST_VERSION);
                    }
                    WineSocketPaths.relocate(getFilesDir(), directory);
                    return true;
                } catch (IOException error) {
                    Log.e("RetroWine", "Could not prepare Wine", error);
                    return false;
                }
            }

            @Override
            protected void onPostExecute(Boolean success) {
                if (!isFinishing() && !isDestroyed()) {
                    if (success) {
                        prepareContainer();
                    } else {
                        showError("无法初始化内置 Windows 运行环境。");
                    }
                }
            }
        }.execute();
    }

    private void prepareContainer() {
        ContainerManager manager = new ContainerManager(this);
        Container existing = manager.getContainerById(1);
        if (existing != null) {
            if (GraphicsDrivers.VIRGL.equals(existing.getGraphicsDriver())) {
                existing.setGraphicsDriver("none," + GraphicsDrivers.VIRGL);
                existing.saveData();
            }
            launch(existing);
            return;
        }
        JSONObject settings = new JSONObject();
        try {
            settings.put("name", "Retro Windows");
            settings.put("screenSize", "800x600");
            settings.put("graphicsDriver", "none," + GraphicsDrivers.VIRGL);
            settings.put("dxwrapper", DXWrappers.CNC_DDRAW);
        } catch (JSONException error) {
            showError("无法创建 Windows 运行配置。");
            return;
        }
        manager.createContainerAsync(settings, container -> {
            if (!isFinishing() && !isDestroyed()) {
                if (container == null) {
                    showError("无法创建 Windows 运行配置。");
                } else {
                    launch(container);
                }
            }
        });
    }

    private void launch(Container container) {
        try {
            File program = new File(executable).getCanonicalFile();
            boolean handkerchief = "HDKWIN.EXE".equalsIgnoreCase(program.getName());
            boolean newPal = "PALGAME.EXE".equalsIgnoreCase(program.getName());
            String path = mapExecutable(container, program, handkerchief);
            if (newPal) {
                prepareNewPalFont(container);
            }
            if (handkerchief) {
                File programData = new File(container.getRootDir(), ".wine/drive_c/ProgramData");
                Files.createDirectories(programData.toPath());
                try (InputStream ini = getAssets().open(HANDKERCHIEF_DDRAW_INI)) {
                    Files.copy(ini, new File(programData, HANDKERCHIEF_DDRAW_INI).toPath(),
                            StandardCopyOption.REPLACE_EXISTING);
                }
            }
            Intent start = new Intent(this, XServerDisplayActivity.class)
                    .putExtra("container_id", container.id)
                    .putExtra("exec_path", path)
                    .putExtra(SCREEN_SIZE, handkerchief || newPal ? "640x480" : null)
                    .putExtra(NEW_PAL_PROFILE, newPal)
                    .putExtra(HANDKERCHIEF_PROFILE, handkerchief)
                    .putExtra(ContainerInput.EXTRA_SHORTCUTS,
                            getIntent().getIntArrayExtra(ContainerInput.EXTRA_SHORTCUTS))
                    .putExtra(GameInput.EXTRA_BINDINGS,
                            getIntent().getIntArrayExtra(GameInput.EXTRA_PENDING_BINDINGS));
            startActivity(start);
            finish();
        } catch (ErrnoException | IOException error) {
            Log.e("RetroWine", "Could not map the game library into Wine", error);
            showError("无法在 Windows 运行环境中打开游戏库。");
        }
    }

    private void prepareNewPalFont(Container container) throws IOException {
        File prefix = new File(container.getRootDir(), ".wine");
        File fonts = new File(prefix, "drive_c/windows/Fonts");
        Files.createDirectories(fonts.toPath());
        File destination = new File(fonts, NEW_PAL_FONT_FILE);
        if (!destination.isFile()) {
            File staging = File.createTempFile("retro-serif-", ".tmp", fonts);
            try (InputStream font = getAssets().open("fonts/" + NEW_PAL_FONT_FILE)) {
                Files.copy(font, staging.toPath(), StandardCopyOption.REPLACE_EXISTING);
                Files.move(staging.toPath(), destination.toPath(), StandardCopyOption.ATOMIC_MOVE);
            } finally {
                Files.deleteIfExists(staging.toPath());
            }
        }
        String replacements = "Software\\Wine\\Fonts\\Replacements";
        try (WineRegistryEditor registry = new WineRegistryEditor(new File(prefix, "user.reg"))) {
            for (String name : new String[]{"MingLiU", "PMingLiU", "細明體"}) {
                String current = registry.getStringValue(replacements, name);
                if (current == null || "Noto Serif CJK TC".equals(current)) {
                    registry.setStringValue(replacements, name, NEW_PAL_FONT_FAMILY);
                }
            }
        }
    }

    private String mapExecutable(Container container, File program, boolean handkerchief)
            throws IOException, ErrnoException {
        File games = new File(library).getCanonicalFile();
        String prefix = games.getAbsolutePath() + "/";
        if (!program.getPath().startsWith(prefix)) {
            throw new IOException("The game executable is outside the library");
        }
        File drive = new File(container.getRootDir(), ".wine/drive_c");
        if (handkerchief) {
            // The game opens assets and saves through paths relative to ../Hdkwin.
            File alias = new File(drive, "Hdkwin");
            mapDirectory(alias, program.getParentFile());
            return new File(alias, program.getName()).getPath();
        }
        File alias = new File(drive, "RetroGameLibrary");
        mapDirectory(alias, games);
        return new File(alias, program.getPath().substring(prefix.length())).getPath();
    }

    private void mapDirectory(File alias, File directory) throws IOException, ErrnoException {
        if (!Files.exists(alias.toPath(), LinkOption.NOFOLLOW_LINKS)) {
            Os.symlink(directory.getAbsolutePath(), alias.getAbsolutePath());
        } else if (!alias.getCanonicalFile().equals(directory)) {
            if (!Files.isSymbolicLink(alias.toPath())) {
                throw new IOException("The Wine library path is occupied");
            }
            Files.delete(alias.toPath());
            Os.symlink(directory.getAbsolutePath(), alias.getAbsolutePath());
        }
    }

    private void showError(String message) {
        new AlertDialog.Builder(this)
                .setMessage(message)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> finish())
                .setOnCancelListener(dialog -> finish())
                .show();
    }
}
