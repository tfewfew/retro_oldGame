package com.winlator.core;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.Arrays;

public final class Box64Loader {
    private static final int ELF_PROGRAM_HEADER_SIZE = 56;
    private static final int PT_INTERP = 3;

    private Box64Loader() {
    }

    public static void setInterpreter(File box64, File loader) throws IOException {
        byte[] interpreter = (loader.getPath() + "\u0000").getBytes(StandardCharsets.UTF_8);
        long headerOffset;
        byte[] segment = new byte[ELF_PROGRAM_HEADER_SIZE];
        try (RandomAccessFile elf = new RandomAccessFile(box64, "r")) {
            headerOffset = findInterpreter(elf, segment);
            ByteBuffer header = ByteBuffer.wrap(segment).order(ByteOrder.LITTLE_ENDIAN);
            long pathOffset = header.getLong(8);
            long pathSize = header.getLong(32);
            if (pathSize <= 0 || pathSize > 512 || pathOffset < 0 || pathOffset > elf.length() - pathSize) {
                throw new IOException("Invalid Box64 interpreter segment");
            }
            byte[] current = new byte[(int) pathSize];
            elf.seek(pathOffset);
            elf.readFully(current);
            if (Arrays.equals(current, interpreter)) {
                return;
            }
        }
        if (!loader.canRead() || interpreter.length > 512) {
            throw new IOException("Box64 runtime loader is unavailable");
        }
        File staging = File.createTempFile("box64-", ".tmp", box64.getParentFile());
        try {
            Files.copy(box64.toPath(), staging.toPath(), StandardCopyOption.REPLACE_EXISTING);
            try (RandomAccessFile elf = new RandomAccessFile(staging, "rw")) {
                // The kernel reads PT_INTERP from the file. The new path can sit outside PT_LOAD.
                long offset = elf.length();
                elf.seek(offset);
                elf.write(interpreter);
                ByteBuffer.wrap(segment).order(ByteOrder.LITTLE_ENDIAN)
                        .putLong(8, offset).putLong(32, interpreter.length).putLong(40, interpreter.length);
                elf.seek(headerOffset);
                elf.write(segment);
            }
            if (!staging.setExecutable(true, true)) {
                throw new IOException("Could not enable Box64 execution");
            }
            Files.move(staging.toPath(), box64.toPath(),
                    StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
        } finally {
            staging.delete();
        }
    }

    private static long findInterpreter(RandomAccessFile elf, byte[] segment) throws IOException {
        byte[] bytes = new byte[64];
        elf.readFully(bytes);
        ByteBuffer header = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN);
        if (header.getInt(0) != 0x464c457f || bytes[4] != 2 || bytes[5] != 1
                || header.getShort(18) != 183) {
            throw new IOException("Invalid ARM64 Box64 executable");
        }
        long offset = header.getLong(32);
        int size = Short.toUnsignedInt(header.getShort(54));
        int count = Short.toUnsignedInt(header.getShort(56));
        if (offset < 64 || size < segment.length || offset > elf.length() - (long) size * count) {
            throw new IOException("Invalid Box64 program header table");
        }
        for (int index = 0; index < count; index++) {
            long current = offset + (long) index * size;
            elf.seek(current);
            elf.readFully(segment);
            if (ByteBuffer.wrap(segment).order(ByteOrder.LITTLE_ENDIAN).getInt() == PT_INTERP) {
                return current;
            }
        }
        throw new IOException("Box64 interpreter entry missing");
    }
}
