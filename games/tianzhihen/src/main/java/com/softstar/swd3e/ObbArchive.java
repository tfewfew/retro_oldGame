package com.softstar.swd3e;

import android.content.res.AssetFileDescriptor;
import android.os.ParcelFileDescriptor;
import java.io.Closeable;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

final class ObbArchive implements Closeable {
    private static final int END_SIGNATURE = 0x06054b50;
    private static final int DIRECTORY_SIGNATURE = 0x02014b50;
    private static final int LOCAL_SIGNATURE = 0x04034b50;
    private static final int END_SIZE = 22;
    private static final int DIRECTORY_HEADER_SIZE = 46;
    private static final int LOCAL_HEADER_SIZE = 30;
    private static final int MAX_COMMENT_SIZE = 65535;

    private final File file;
    private final ZipFile zip;
    private final Map<String, StoredEntry> storedEntries;

    ObbArchive(File file) throws IOException {
        this.file = file;
        this.storedEntries = readStoredEntries(file);
        this.zip = new ZipFile(file);
    }

    AssetFileDescriptor getAssetFileDescriptor(String name) {
        StoredEntry entry = storedEntries.get(name);
        if (entry == null) {
            return null;
        }
        try {
            ParcelFileDescriptor descriptor = ParcelFileDescriptor.open(
                    file, ParcelFileDescriptor.MODE_READ_ONLY);
            return new AssetFileDescriptor(descriptor, entry.offset, entry.length);
        } catch (FileNotFoundException error) {
            return null;
        }
    }

    InputStream openStream(String name) throws IOException {
        ZipEntry entry = zip.getEntry(name);
        if (entry == null) {
            throw new FileNotFoundException(name);
        }
        return zip.getInputStream(entry);
    }

    @Override
    public void close() throws IOException {
        zip.close();
    }

    static void verify(File file) throws IOException {
        byte[] buffer = new byte[256 * 1024];
        CRC32 crc = new CRC32();
        try (ZipFile zip = new ZipFile(file)) {
            if (zip.size() == 0) {
                throw new IOException("Empty OBB");
            }
            Enumeration<? extends ZipEntry> entries = zip.entries();
            while (entries.hasMoreElements()) {
                ZipEntry entry = entries.nextElement();
                crc.reset();
                long length = 0;
                try (InputStream stream = zip.getInputStream(entry)) {
                    for (int count; (count = stream.read(buffer)) != -1; ) {
                        if (Thread.currentThread().isInterrupted()) {
                            throw new IOException("OBB verification cancelled");
                        }
                        crc.update(buffer, 0, count);
                        length += count;
                    }
                }
                if (length != entry.getSize() || crc.getValue() != entry.getCrc()) {
                    throw new IOException("Invalid OBB entry: " + entry.getName());
                }
            }
        }
    }

    // The native engine needs the physical offset of stored entries inside the OBB.
    private static Map<String, StoredEntry> readStoredEntries(File file) throws IOException {
        Map<String, StoredEntry> entries = new HashMap<>();
        try (RandomAccessFile input = new RandomAccessFile(file, "r")) {
            long fileSize = input.length();
            int tailSize = (int) Math.min(fileSize, END_SIZE + MAX_COMMENT_SIZE);
            ByteBuffer tail = littleEndian(tailSize);
            input.seek(fileSize - tailSize);
            input.readFully(tail.array());
            int end = tailSize - END_SIZE;
            while (end >= 0 && (tail.getInt(end) != END_SIGNATURE
                    || end + END_SIZE + unsignedShort(tail, end + 20) != tailSize)) {
                end--;
            }
            if (end < 0) {
                throw new IOException("Missing OBB directory");
            }
            int entryCount = unsignedShort(tail, end + 10);
            long directorySize = unsignedInt(tail, end + 12);
            long directoryStart = unsignedInt(tail, end + 16);
            long directoryEnd = directoryStart + directorySize;
            if (entryCount == 0 || directoryEnd > fileSize - tailSize + end) {
                throw new IOException("Invalid OBB directory");
            }

            ByteBuffer central = littleEndian(DIRECTORY_HEADER_SIZE);
            ByteBuffer local = littleEndian(LOCAL_HEADER_SIZE);
            long position = directoryStart;
            for (int i = 0; i < entryCount; i++) {
                if (position + DIRECTORY_HEADER_SIZE > directoryEnd) {
                    throw new IOException("Truncated OBB directory");
                }
                input.seek(position);
                input.readFully(central.array());
                if (central.getInt(0) != DIRECTORY_SIGNATURE) {
                    throw new IOException("Invalid OBB entry header");
                }
                int nameSize = unsignedShort(central, 28);
                position += DIRECTORY_HEADER_SIZE + nameSize
                        + unsignedShort(central, 30) + unsignedShort(central, 32);
                if (position > directoryEnd) {
                    throw new IOException("Truncated OBB entry header");
                }
                if (unsignedShort(central, 10) != ZipEntry.STORED) {
                    continue;
                }
                byte[] name = new byte[nameSize];
                input.readFully(name);
                long headerOffset = unsignedInt(central, 42);
                if (headerOffset + LOCAL_HEADER_SIZE > directoryStart) {
                    throw new IOException("Invalid OBB entry offset");
                }
                input.seek(headerOffset);
                input.readFully(local.array());
                long dataOffset = headerOffset + LOCAL_HEADER_SIZE
                        + unsignedShort(local, 26) + unsignedShort(local, 28);
                long length = unsignedInt(central, 24);
                if (local.getInt(0) != LOCAL_SIGNATURE || dataOffset + length > directoryStart) {
                    throw new IOException("Invalid OBB entry data");
                }
                entries.put(new String(name, "UTF-8"), new StoredEntry(dataOffset, length));
            }
        }
        return entries;
    }

    private static ByteBuffer littleEndian(int size) {
        return ByteBuffer.allocate(size).order(ByteOrder.LITTLE_ENDIAN);
    }

    private static int unsignedShort(ByteBuffer buffer, int offset) {
        return buffer.getShort(offset) & 0xffff;
    }

    private static long unsignedInt(ByteBuffer buffer, int offset) {
        return buffer.getInt(offset) & 0xffffffffL;
    }

    private static final class StoredEntry {
        final long offset;
        final long length;

        StoredEntry(long offset, long length) {
            this.offset = offset;
            this.length = length;
        }
    }
}
