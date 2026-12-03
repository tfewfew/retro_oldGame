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
import com.retrooldgame.engines.androidruntimes.GameInput;
import com.winlator.container.Container;
import com.winlator.container.ContainerManager;
import com.winlator.container.DXWrappers;
import com.winlator.container.GraphicsDrivers;
import com.winlator.core.TarCompressorUtils;
import com.winlator.core.WineSocketPaths;
import com.winlator.xenvironment.RootFS;
import com.winlator.xenvironment.RootFSInstaller;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import org.json.JSONException;
import org.json.JSONObject;

public final class RetroWineActivity extends AppCompatActivity {
    public static final String EXECUTABLE = "retro.windows.executable";
    public static final String LIBRARY = "retro.windows.library";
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
            String path = mapExecutable(container);
            Intent start = new Intent(this, XServerDisplayActivity.class)
                    .putExtra("container_id", container.id)
                    .putExtra("exec_path", path)
                    .putExtra(GameInput.EXTRA_BINDINGS,
                            getIntent().getIntArrayExtra(GameInput.EXTRA_PENDING_BINDINGS));
            startActivity(start);
            finish();
        } catch (ErrnoException | IOException error) {
            Log.e("RetroWine", "Could not map the game library into Wine", error);
            showError("无法在 Windows 运行环境中打开游戏库。");
        }
    }

    private String mapExecutable(Container container) throws IOException, ErrnoException {
        File games = new File(library).getCanonicalFile();
        File program = new File(executable).getCanonicalFile();
        String prefix = games.getAbsolutePath() + "/";
        if (!program.getPath().startsWith(prefix)) {
            throw new IOException("The game executable is outside the library");
        }
        File drive = new File(container.getRootDir(), ".wine/drive_c/RetroGameLibrary");
        if (!Files.exists(drive.toPath(), LinkOption.NOFOLLOW_LINKS)) {
            Os.symlink(games.getAbsolutePath(), drive.getAbsolutePath());
        }
        if (!drive.getCanonicalFile().equals(games)) {
            if (!Files.isSymbolicLink(drive.toPath())) {
                throw new IOException("The Wine library path is occupied");
            }
            Files.delete(drive.toPath());
            Os.symlink(games.getAbsolutePath(), drive.getAbsolutePath());
        }
        return new File(drive, program.getPath().substring(prefix.length())).getPath();
    }

    private void showError(String message) {
        new AlertDialog.Builder(this)
                .setMessage(message)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> finish())
                .setOnCancelListener(dialog -> finish())
                .show();
    }
}
