package android.os;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class FileUtils {
    private static final Pattern SAFE_FILENAME_PATTERN = Pattern.compile("[\\w%+,./=_-]+");
    public static final int S_IRGRP = 32;
    public static final int S_IROTH = 4;
    public static final int S_IRUSR = 256;
    public static final int S_IRWXG = 56;
    public static final int S_IRWXO = 7;
    public static final int S_IRWXU = 448;
    public static final int S_IWGRP = 16;
    public static final int S_IWOTH = 2;
    public static final int S_IWUSR = 128;
    public static final int S_IXGRP = 8;
    public static final int S_IXOTH = 1;
    public static final int S_IXUSR = 64;

    public static final class FileStatus {
        public long atime;
        public int blksize;
        public long blocks;
        public long ctime;
        public int dev;
        public int gid;
        public int ino;
        public int mode;
        public long mtime;
        public int nlink;
        public int rdev;
        public long size;
        public int uid;
    }

    public static native int getFatVolumeId(String str);

    public static native boolean getFileStatus(String str, FileStatus fileStatus);

    public static native int getPermissions(String str, int[] iArr);

    public static native int setPermissions(String str, int i, int i2, int i3);

    public static boolean sync(FileOutputStream stream) {
        if (stream != null) {
            try {
                stream.getFD().sync();
            } catch (IOException e) {
                return false;
            }
        }
        return true;
    }

    public static boolean copyFile(File srcFile, File destFile) {
        try {
            InputStream in = new FileInputStream(srcFile);
            try {
                boolean result = copyToFile(in, destFile);
                return result;
            } finally {
                in.close();
            }
        } catch (IOException e) {
            return false;
        }
    }

    public static boolean copyToFile(InputStream inputStream, File destFile) {
        try {
            if (destFile.exists()) {
                destFile.delete();
            }
            FileOutputStream out = new FileOutputStream(destFile);
            try {
                byte[] buffer = new byte[4096];
                while (true) {
                    int bytesRead = inputStream.read(buffer);
                    if (bytesRead < 0) {
                        break;
                    }
                    out.write(buffer, 0, bytesRead);
                }
                out.flush();
                try {
                    out.getFD().sync();
                } catch (IOException e) {
                }
                out.close();
                return true;
            } catch (Throwable th) {
                out.flush();
                try {
                    out.getFD().sync();
                } catch (IOException e2) {
                }
                out.close();
                throw th;
            }
        } catch (IOException e3) {
            return false;
        }
    }

    public static boolean isFilenameSafe(File file) {
        return SAFE_FILENAME_PATTERN.matcher(file.getPath()).matches();
    }

    public static String readTextFile(File file, int max, String ellipsis) throws IOException {
        int len;
        int len2;
        InputStream input = new FileInputStream(file);
        try {
            long size = file.length();
            if (max > 0 || (size > 0 && max == 0)) {
                if (size > 0 && (max == 0 || size < max)) {
                    max = (int) size;
                }
                byte[] data = new byte[max + 1];
                int length = input.read(data);
                if (length <= 0) {
                    input.close();
                    return "";
                }
                if (length <= max) {
                    String str = new String(data, 0, length);
                    input.close();
                    return str;
                }
                if (ellipsis == null) {
                    String str2 = new String(data, 0, max);
                    input.close();
                    return str2;
                }
                String str3 = String.valueOf(new String(data, 0, max)) + ellipsis;
                input.close();
                return str3;
            }
            if (max >= 0) {
                ByteArrayOutputStream contents = new ByteArrayOutputStream();
                byte[] data2 = new byte[1024];
                do {
                    len = input.read(data2);
                    if (len > 0) {
                        contents.write(data2, 0, len);
                    }
                } while (len == data2.length);
                String string = contents.toString();
                input.close();
                return string;
            }
            boolean rolled = false;
            byte[] last = null;
            byte[] data3 = null;
            do {
                if (last != null) {
                    rolled = true;
                }
                byte[] tmp = last;
                last = data3;
                data3 = tmp;
                if (data3 == null) {
                    data3 = new byte[-max];
                }
                len2 = input.read(data3);
            } while (len2 == data3.length);
            if (last == null && len2 <= 0) {
                input.close();
                return "";
            }
            if (last == null) {
                String str4 = new String(data3, 0, len2);
                input.close();
                return str4;
            }
            if (len2 > 0) {
                rolled = true;
                System.arraycopy(last, len2, last, 0, last.length - len2);
                System.arraycopy(data3, 0, last, last.length - len2, len2);
            }
            if (ellipsis == null || !rolled) {
                String str5 = new String(last);
                input.close();
                return str5;
            }
            String str6 = String.valueOf(ellipsis) + new String(last);
            input.close();
            return str6;
        } catch (Throwable th) {
            input.close();
            throw th;
        }
    }
}
