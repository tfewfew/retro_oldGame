package retro.build;

import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.dexlib2.writer.io.MemoryDataStore;
import com.android.tools.smali.dexlib2.writer.pool.DexPool;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.HashSet;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;

public final class DexOverlay {
    private static final String APP_PREFIX = "Lcom/softstar/swd3e/";

    public static void main(String[] args) throws IOException {
        if (args.length != 3) {
            throw new IllegalArgumentException("Expected baseline APK, compiled APK, and output APK");
        }
        File baseline = new File(args[0]);
        File compiled = new File(args[1]);
        File output = new File(args[2]);
        byte[] dex = combineDex(baseline, compiled);
        writeApk(baseline, dex, output);
    }

    private static byte[] combineDex(File baseline, File compiled) throws IOException {
        Opcodes opcodes = Opcodes.forApi(13);
        var originals = DexFileFactory.loadDexFile(baseline, opcodes).getClasses();
        var rebuilt = DexFileFactory.loadDexFile(compiled, opcodes).getClasses();
        var pool = new DexPool(opcodes);
        Set<String> rebuiltFamilies = new HashSet<>();
        for (ClassDef type : rebuilt) {
            String family = familyOf(type.getType());
            if (family.startsWith(APP_PREFIX)
                    && !family.equals(APP_PREFIX + "R;")
                    && !family.equals(APP_PREFIX + "BuildConfig;")) {
                pool.internClass(type);
                rebuiltFamilies.add(family);
            }
        }
        if (!rebuiltFamilies.contains(APP_PREFIX + "SDLSurface;")) {
            throw new IOException("Gradle APK does not contain the recovered SDL input class");
        }

        for (ClassDef type : originals) {
            if (!rebuiltFamilies.contains(familyOf(type.getType()))) {
                pool.internClass(type);
            }
        }
        var data = new MemoryDataStore();
        try {
            pool.writeTo(data);
            System.out.printf("Merged %d Java class families into the legacy DEX%n", rebuiltFamilies.size());
            return data.getData();
        } finally {
            data.close();
        }
    }

    private static String familyOf(String descriptor) {
        int innerClass = descriptor.indexOf('$');
        return innerClass < 0 ? descriptor : descriptor.substring(0, innerClass) + ';';
    }

    private static void writeApk(File baseline, byte[] dex, File output) throws IOException {
        try (var archive = new ZipFile(baseline);
             var result = new ZipOutputStream(Files.newOutputStream(output.toPath()))) {
            var entries = archive.entries();
            while (entries.hasMoreElements()) {
                ZipEntry source = entries.nextElement();
                ZipEntry target = new ZipEntry(source.getName());
                target.setTime(source.getTime());
                boolean replaceDex = source.getName().equals("classes.dex");
                if (!replaceDex && source.getMethod() == ZipEntry.STORED) {
                    target.setMethod(ZipEntry.STORED);
                    target.setSize(source.getSize());
                    target.setCrc(source.getCrc());
                }
                result.putNextEntry(target);
                if (replaceDex) {
                    result.write(dex);
                } else {
                    try (var contents = archive.getInputStream(source)) {
                        contents.transferTo(result);
                    }
                }
                result.closeEntry();
            }
        }
    }
}
