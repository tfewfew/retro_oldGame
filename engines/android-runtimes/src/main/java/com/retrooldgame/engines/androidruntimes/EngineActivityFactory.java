package com.retrooldgame.engines.androidruntimes;

import android.app.Activity;
import android.app.AppComponentFactory;
import android.content.Context;
import android.content.Intent;
import dalvik.system.DelegateLastClassLoader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

public final class EngineActivityFactory extends AppComponentFactory {
    public static final String EXTRA_PAL3_DIRECTORY = "retro.pal3.directory";
    private final Map<String, ClassLoader> loaders = new HashMap<>();

    @Override
    public Activity instantiateActivity(ClassLoader loader, String activity, Intent intent)
            throws InstantiationException, IllegalAccessException, ClassNotFoundException {
        String engine;
        switch (activity) {
            case "com.whereq.dosbox.RetroDosActivity":
                engine = "dosbox";
                break;
            case "com.unity3d.player.UnityPlayerActivity":
                setPal3Directory(intent);
                engine = "pal3";
                break;
            default:
                return super.instantiateActivity(loader, activity, intent);
        }
        ClassLoader engineLoader = loaders.get(engine);
        if (engineLoader == null) {
            try {
                engineLoader = createLoader(engine, loader);
                loaders.put(engine, engineLoader);
            } catch (IOException error) {
                throw new ClassNotFoundException(activity, error);
            }
        }
        return super.instantiateActivity(engineLoader, activity, intent);
    }

    private void setPal3Directory(Intent intent) {
        String directory = intent.getStringExtra(EXTRA_PAL3_DIRECTORY);
        EngineApplication application = EngineApplication.instance;
        // Pal3.Unity checks GameDataFolderPath in Android PlayerPrefs before searching elsewhere.
        if (directory == null || !application.getSharedPreferences(
                application.getPackageName() + ".v2.playerprefs", Context.MODE_PRIVATE)
                .edit().putString("GameDataFolderPath", directory).commit()) {
            throw new IllegalStateException("Could not pass the game library directory to Pal3.Unity");
        }
    }

    private ClassLoader createLoader(String engine, ClassLoader parent) throws IOException {
        EngineApplication application = EngineApplication.instance;
        File code = new File(application.getCodeCacheDir(), engine + ".jar");
        if (!code.isFile()) {
            File staging = File.createTempFile(engine, ".jar", application.getCodeCacheDir());
            try {
                try (InputStream input = application.getAssets().open("engines/" + engine + ".jar");
                     FileOutputStream output = new FileOutputStream(staging)) {
                    if (!staging.setReadOnly()) {
                        throw new IOException("Could not make engine code read-only");
                    }
                    byte[] buffer = new byte[64 * 1024];
                    int count;
                    while ((count = input.read(buffer)) != -1) {
                        output.write(buffer, 0, count);
                    }
                }
                if (!staging.renameTo(code)) {
                    throw new IOException("Could not stage engine code");
                }
            } finally {
                staging.delete();
            }
        }
        return new DelegateLastClassLoader(code.getAbsolutePath(),
                application.getApplicationInfo().nativeLibraryDir, parent);
    }
}
