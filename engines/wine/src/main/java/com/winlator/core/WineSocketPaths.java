package com.winlator.core;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.Arrays;

public final class WineSocketPaths {
    public static final String X11_SERVER_PATH = "/.X11/X0";
    private static final String UPSTREAM_SOCKET = "/data/data/com.winlator/files/rootfs/tmp/.wine-%u";
    private static final String SERVER_SUFFIX = "/server-%llx-%llx";

    private WineSocketPaths() {
    }

    public static void relocate(File files, File root) throws IOException {
        String socket = new File(files, ".wine-%u").getAbsolutePath();
        replace(new File(root, "opt/wine/bin/wineserver"), UPSTREAM_SOCKET, socket);
        replace(new File(root, "opt/wine/lib/wine/x86_64-unix/ntdll.so"),
                UPSTREAM_SOCKET + SERVER_SUFFIX, socket + SERVER_SUFFIX);
        File displayDirectory = new File(files, ".X11");
        Files.createDirectories(displayDirectory.toPath());
        String display = new File(displayDirectory, "X").getAbsolutePath();
        replace(new File(root, "usr/lib/libxcb.so.1.1.0"),
                "/data/data/com.winlator/files/rootfs/tmp/.X11-unix/X", display);
    }

    private static void replace(File library, String previous, String next) throws IOException {
        byte[] original = (previous + "\u0000").getBytes(StandardCharsets.UTF_8);
        byte[] replacement = (next + "\u0000").getBytes(StandardCharsets.UTF_8);
        byte[] contents = Files.readAllBytes(library.toPath());
        int offset = indexOf(contents, original);
        if (offset == -1 && indexOf(contents, replacement) != -1) {
            return;
        }
        if (offset == -1 || replacement.length > original.length) {
            throw new IOException("Unexpected Wine socket path in " + library.getName());
        }
        Arrays.fill(contents, offset, offset + original.length, (byte) 0);
        System.arraycopy(replacement, 0, contents, offset, replacement.length);
        File staging = File.createTempFile("wine-ipc-", ".tmp", library.getParentFile());
        try {
            Files.write(staging.toPath(), contents);
            if (library.canExecute() && !staging.setExecutable(true, true)) {
                throw new IOException("Could not preserve permissions for " + library.getName());
            }
            Files.move(staging.toPath(), library.toPath(),
                    StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
        } finally {
            staging.delete();
        }
    }

    private static int indexOf(byte[] contents, byte[] value) {
        for (int start = 0; start <= contents.length - value.length; start++) {
            int offset = 0;
            while (offset < value.length && contents[start + offset] == value[offset]) {
                offset++;
            }
            if (offset == value.length) {
                return start;
            }
        }
        return -1;
    }
}
