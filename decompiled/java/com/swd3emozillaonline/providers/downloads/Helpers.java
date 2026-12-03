package com.swd3emozillaonline.providers.downloads;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Environment;
import android.os.StatFs;
import android.os.SystemClock;
import android.util.Log;
import android.webkit.MimeTypeMap;
import java.io.File;
import java.util.Random;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class Helpers {
    public static Random sRandom = new Random(SystemClock.uptimeMillis());
    private static final Pattern CONTENT_DISPOSITION_PATTERN = Pattern.compile("attachment;\\s*filename\\s*=\\s*\"([^\"]*)\"");

    private Helpers() {
    }

    private static String parseContentDisposition(String contentDisposition) {
        try {
            Matcher m = CONTENT_DISPOSITION_PATTERN.matcher(contentDisposition);
            if (m.find()) {
                return m.group(1);
            }
        } catch (IllegalStateException e) {
        }
        return null;
    }

    public static class GenerateSaveFileError extends Exception {
        private static final long serialVersionUID = 4293675292408637112L;
        String mMessage;
        int mStatus;

        public GenerateSaveFileError(int status, String message) {
            this.mStatus = status;
            this.mMessage = message;
        }
    }

    public static String generateSaveFile(Context context, String url, String hint, String contentDisposition, String contentLocation, String mimeType, int destination, long contentLength, boolean isPublicApi) throws GenerateSaveFileError {
        checkCanHandleDownload(context, mimeType, destination, isPublicApi);
        return destination == 4 ? getPathForFileUri(url, hint, contentDisposition, contentLocation, mimeType, destination, contentLength) : chooseFullPath(context, url, hint, contentDisposition, contentLocation, mimeType, destination, contentLength);
    }

    private static String getPathForFileUri(String url, String hint, String contentDisposition, String contentLocation, String mimeType, int destination, long contentLength) throws GenerateSaveFileError {
        if (!isExternalMediaMounted()) {
            throw new GenerateSaveFileError(499, "external media not mounted");
        }
        String path = Uri.parse(hint).getPath();
        if (path.endsWith("/")) {
            String basePath = path.substring(0, path.length() - 1);
            path = generateFilePath(basePath, url, contentDisposition, contentLocation, mimeType, destination, contentLength);
        } else if (new File(path).exists()) {
            Log.d(Constants.TAG, "File already exists: " + path);
            throw new GenerateSaveFileError(488, "requested destination file already exists");
        }
        if (getAvailableBytes(getFilesystemRoot(path)) < contentLength) {
            throw new GenerateSaveFileError(498, "insufficient space on external storage");
        }
        return path;
    }

    public static File getFilesystemRoot(String path) {
        File cache = Environment.getDownloadCacheDirectory();
        if (!path.startsWith(cache.getPath())) {
            File external = Environment.getExternalStorageDirectory();
            if (path.startsWith(external.getPath())) {
                return external;
            }
            throw new IllegalArgumentException("Cannot determine filesystem root for " + path);
        }
        return cache;
    }

    private static String generateFilePath(String basePath, String url, String contentDisposition, String contentLocation, String mimeType, int destination, long contentLength) throws GenerateSaveFileError {
        String extension;
        String filename = chooseFilename(url, null, contentDisposition, contentLocation, destination);
        int dotIndex = filename.indexOf(46);
        if (dotIndex < 0) {
            extension = chooseExtensionFromMimeType(mimeType, true);
        } else {
            extension = chooseExtensionFromFilename(mimeType, destination, filename, dotIndex);
            filename = filename.substring(0, dotIndex);
        }
        boolean recoveryDir = Constants.RECOVERY_DIRECTORY.equalsIgnoreCase(String.valueOf(filename) + extension);
        String filename2 = String.valueOf(basePath) + File.separator + filename;
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "target file: " + filename2 + extension);
        }
        return chooseUniqueFilename(destination, filename2, extension, recoveryDir);
    }

    private static String chooseFullPath(Context context, String url, String hint, String contentDisposition, String contentLocation, String mimeType, int destination, long contentLength) throws GenerateSaveFileError {
        File base = locateDestinationDirectory(context, mimeType, destination, contentLength);
        return generateFilePath(base.getPath(), url, contentDisposition, contentLocation, mimeType, destination, contentLength);
    }

    private static void checkCanHandleDownload(Context context, String mimeType, int destination, boolean isPublicApi) throws GenerateSaveFileError {
        if (!isPublicApi && destination == 0) {
            if (mimeType == null) {
                throw new GenerateSaveFileError(406, "external download with no mime type not allowed");
            }
            Intent intent = new Intent("android.intent.action.VIEW");
            PackageManager pm = context.getPackageManager();
            intent.setDataAndType(Uri.fromParts("file", "", null), mimeType);
            ResolveInfo ri = pm.resolveActivity(intent, 65536);
            if (ri == null) {
                if (Constants.LOGV) {
                    Log.v(Constants.TAG, "no handler found for type " + mimeType);
                }
                throw new GenerateSaveFileError(406, "no handler found for this download type");
            }
        }
    }

    private static File locateDestinationDirectory(Context context, String mimeType, int destination, long contentLength) throws GenerateSaveFileError {
        return getExternalDestination(contentLength);
    }

    private static File getExternalDestination(long contentLength) throws GenerateSaveFileError {
        if (!isExternalMediaMounted()) {
            throw new GenerateSaveFileError(499, "external media not mounted");
        }
        File root = Environment.getExternalStorageDirectory();
        if (getAvailableBytes(root) < contentLength) {
            Log.d(Constants.TAG, "download aborted - not enough free space");
            throw new GenerateSaveFileError(498, "insufficient space on external media");
        }
        File base = new File(String.valueOf(root.getPath()) + Constants.DEFAULT_DL_SUBDIR);
        if (!base.isDirectory() && !base.mkdir()) {
            throw new GenerateSaveFileError(492, "unable to create external downloads directory " + base.getPath());
        }
        return base;
    }

    public static boolean isExternalMediaMounted() {
        if (Environment.getExternalStorageState().equals("mounted")) {
            return true;
        }
        Log.d(Constants.TAG, "no external storage");
        return false;
    }

    public static long getAvailableBytes(File root) {
        StatFs stat = new StatFs(root.getPath());
        long availableBlocks = ((long) stat.getAvailableBlocks()) - 4;
        return ((long) stat.getBlockSize()) * availableBlocks;
    }

    private static String chooseFilename(String url, String hint, String contentDisposition, String contentLocation, int destination) {
        String decodedUrl;
        int index;
        String decodedContentLocation;
        String filename = null;
        if (0 == 0 && hint != null && !hint.endsWith("/")) {
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "getting filename from hint");
            }
            int index2 = hint.lastIndexOf(47) + 1;
            filename = index2 > 0 ? hint.substring(index2) : hint;
        }
        if (filename == null && contentDisposition != null && (filename = parseContentDisposition(contentDisposition)) != null) {
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "getting filename from content-disposition");
            }
            int index3 = filename.lastIndexOf(47) + 1;
            if (index3 > 0) {
                filename = filename.substring(index3);
            }
        }
        if (filename == null && contentLocation != null && (decodedContentLocation = Uri.decode(contentLocation)) != null && !decodedContentLocation.endsWith("/") && decodedContentLocation.indexOf(63) < 0) {
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "getting filename from content-location");
            }
            int index4 = decodedContentLocation.lastIndexOf(47) + 1;
            if (index4 > 0) {
                filename = decodedContentLocation.substring(index4);
            } else {
                filename = decodedContentLocation;
            }
        }
        if (filename == null && (decodedUrl = Uri.decode(url)) != null && !decodedUrl.endsWith("/") && decodedUrl.indexOf(63) < 0 && (index = decodedUrl.lastIndexOf(47) + 1) > 0) {
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "getting filename from uri");
            }
            filename = decodedUrl.substring(index);
        }
        if (filename == null) {
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "using default filename");
            }
            filename = Constants.DEFAULT_DL_FILENAME;
        }
        return filename.replaceAll("[^a-zA-Z0-9\\.\\-_]+", "_");
    }

    private static String chooseExtensionFromMimeType(String mimeType, boolean useDefaults) {
        String extension = null;
        if (mimeType != null) {
            extension = MimeTypeMap.getSingleton().getExtensionFromMimeType(mimeType);
            if (extension != null) {
                if (Constants.LOGVV) {
                    Log.v(Constants.TAG, "adding extension from type");
                }
                extension = "." + extension;
            } else if (Constants.LOGVV) {
                Log.v(Constants.TAG, "couldn't find extension for " + mimeType);
            }
        }
        if (extension == null) {
            if (mimeType == null || !mimeType.toLowerCase().startsWith("text/")) {
                if (useDefaults) {
                    if (Constants.LOGVV) {
                        Log.v(Constants.TAG, "adding default binary extension");
                    }
                    return Constants.DEFAULT_DL_BINARY_EXTENSION;
                }
                return extension;
            }
            if (mimeType.equalsIgnoreCase("text/html")) {
                if (Constants.LOGVV) {
                    Log.v(Constants.TAG, "adding default html extension");
                }
                return Constants.DEFAULT_DL_HTML_EXTENSION;
            }
            if (useDefaults) {
                if (Constants.LOGVV) {
                    Log.v(Constants.TAG, "adding default text extension");
                }
                return Constants.DEFAULT_DL_TEXT_EXTENSION;
            }
            return extension;
        }
        return extension;
    }

    private static String chooseExtensionFromFilename(String mimeType, int destination, String filename, int dotIndex) {
        String extension = null;
        if (mimeType != null) {
            int lastDotIndex = filename.lastIndexOf(46);
            String typeFromExt = MimeTypeMap.getSingleton().getMimeTypeFromExtension(filename.substring(lastDotIndex + 1));
            if (typeFromExt == null || !typeFromExt.equalsIgnoreCase(mimeType)) {
                extension = chooseExtensionFromMimeType(mimeType, false);
                if (extension != null) {
                    if (Constants.LOGVV) {
                        Log.v(Constants.TAG, "substituting extension from type");
                    }
                } else if (Constants.LOGVV) {
                    Log.v(Constants.TAG, "couldn't find extension for " + mimeType);
                }
            }
        }
        if (extension == null) {
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "keeping extension");
            }
            return filename.substring(dotIndex);
        }
        return extension;
    }

    private static String chooseUniqueFilename(int destination, String filename, String extension, boolean recoveryDir) throws GenerateSaveFileError {
        String fullFilename = String.valueOf(filename) + extension;
        if (!new File(fullFilename).exists() && !recoveryDir) {
            return fullFilename;
        }
        String filename2 = String.valueOf(filename) + "-";
        int sequence = 1;
        for (int magnitude = 1; magnitude < 1000000000; magnitude *= 10) {
            for (int iteration = 0; iteration < 9; iteration++) {
                String fullFilename2 = String.valueOf(filename2) + sequence + extension;
                if (!new File(fullFilename2).exists()) {
                    return fullFilename2;
                }
                if (Constants.LOGVV) {
                    Log.v(Constants.TAG, "file with sequence number " + sequence + " exists");
                }
                sequence += sRandom.nextInt(magnitude) + 1;
            }
        }
        throw new GenerateSaveFileError(492, "failed to generate an unused filename on internal download storage");
    }

    public static boolean isNetworkAvailable(SystemFacade system) {
        return system.getActiveNetworkType() != null;
    }

    public static boolean isFilenameValid(String filename) {
        String filename2 = filename.replaceFirst("/+", "/");
        return filename2.startsWith(Environment.getDownloadCacheDirectory().toString()) || filename2.startsWith(Environment.getExternalStorageDirectory().toString());
    }

    public static void validateSelection(String selection, Set<String> allowedColumns) {
        if (selection != null) {
            try {
                if (selection.length() != 0) {
                    Lexer lexer = new Lexer(selection, allowedColumns);
                    parseExpression(lexer);
                    if (lexer.currentToken() != 9) {
                        throw new IllegalArgumentException("syntax error");
                    }
                }
            } catch (RuntimeException ex) {
                if (Constants.LOGV) {
                    Log.d(Constants.TAG, "invalid selection [" + selection + "] triggered " + ex);
                } else {
                    Log.d(Constants.TAG, "invalid selection triggered " + ex);
                }
                throw ex;
            }
        }
    }

    private static void parseExpression(Lexer lexer) {
        while (true) {
            if (lexer.currentToken() == 1) {
                lexer.advance();
                parseExpression(lexer);
                if (lexer.currentToken() != 2) {
                    throw new IllegalArgumentException("syntax error, unmatched parenthese");
                }
                lexer.advance();
            } else {
                parseStatement(lexer);
            }
            if (lexer.currentToken() == 3) {
                lexer.advance();
            } else {
                return;
            }
        }
    }

    private static void parseStatement(Lexer lexer) {
        if (lexer.currentToken() != 4) {
            throw new IllegalArgumentException("syntax error, expected column name");
        }
        lexer.advance();
        if (lexer.currentToken() == 5) {
            lexer.advance();
            if (lexer.currentToken() != 6) {
                throw new IllegalArgumentException("syntax error, expected quoted string");
            }
            lexer.advance();
            return;
        }
        if (lexer.currentToken() == 7) {
            lexer.advance();
            if (lexer.currentToken() != 8) {
                throw new IllegalArgumentException("syntax error, expected NULL");
            }
            lexer.advance();
            return;
        }
        throw new IllegalArgumentException("syntax error after column name");
    }

    private static class Lexer {
        public static final int TOKEN_AND_OR = 3;
        public static final int TOKEN_CLOSE_PAREN = 2;
        public static final int TOKEN_COLUMN = 4;
        public static final int TOKEN_COMPARE = 5;
        public static final int TOKEN_END = 9;
        public static final int TOKEN_IS = 7;
        public static final int TOKEN_NULL = 8;
        public static final int TOKEN_OPEN_PAREN = 1;
        public static final int TOKEN_START = 0;
        public static final int TOKEN_VALUE = 6;
        private final Set<String> mAllowedColumns;
        private final char[] mChars;
        private final String mSelection;
        private int mOffset = 0;
        private int mCurrentToken = 0;

        public Lexer(String selection, Set<String> allowedColumns) {
            this.mSelection = selection;
            this.mAllowedColumns = allowedColumns;
            this.mChars = new char[this.mSelection.length()];
            this.mSelection.getChars(0, this.mChars.length, this.mChars, 0);
            advance();
        }

        public int currentToken() {
            return this.mCurrentToken;
        }

        public void advance() {
            char[] chars = this.mChars;
            while (this.mOffset < chars.length && chars[this.mOffset] == ' ') {
                this.mOffset++;
            }
            if (this.mOffset == chars.length) {
                this.mCurrentToken = 9;
                return;
            }
            if (chars[this.mOffset] == '(') {
                this.mOffset++;
                this.mCurrentToken = 1;
                return;
            }
            if (chars[this.mOffset] == ')') {
                this.mOffset++;
                this.mCurrentToken = 2;
                return;
            }
            if (chars[this.mOffset] == '?') {
                this.mOffset++;
                this.mCurrentToken = 6;
                return;
            }
            if (chars[this.mOffset] == '=') {
                this.mOffset++;
                this.mCurrentToken = 5;
                if (this.mOffset < chars.length && chars[this.mOffset] == '=') {
                    this.mOffset++;
                    return;
                }
                return;
            }
            if (chars[this.mOffset] == '>') {
                this.mOffset++;
                this.mCurrentToken = 5;
                if (this.mOffset < chars.length && chars[this.mOffset] == '=') {
                    this.mOffset++;
                    return;
                }
                return;
            }
            if (chars[this.mOffset] == '<') {
                this.mOffset++;
                this.mCurrentToken = 5;
                if (this.mOffset < chars.length) {
                    if (chars[this.mOffset] == '=' || chars[this.mOffset] == '>') {
                        this.mOffset++;
                        return;
                    }
                    return;
                }
                return;
            }
            if (chars[this.mOffset] == '!') {
                this.mOffset++;
                this.mCurrentToken = 5;
                if (this.mOffset < chars.length && chars[this.mOffset] == '=') {
                    this.mOffset++;
                    return;
                }
                throw new IllegalArgumentException("Unexpected character after !");
            }
            if (isIdentifierStart(chars[this.mOffset])) {
                int startOffset = this.mOffset;
                this.mOffset++;
                while (this.mOffset < chars.length && isIdentifierChar(chars[this.mOffset])) {
                    this.mOffset++;
                }
                String word = this.mSelection.substring(startOffset, this.mOffset);
                if (this.mOffset - startOffset <= 4) {
                    if (word.equals("IS")) {
                        this.mCurrentToken = 7;
                        return;
                    } else if (word.equals("OR") || word.equals("AND")) {
                        this.mCurrentToken = 3;
                        return;
                    } else if (word.equals("NULL")) {
                        this.mCurrentToken = 8;
                        return;
                    }
                }
                if (this.mAllowedColumns.contains(word)) {
                    this.mCurrentToken = 4;
                    return;
                }
                throw new IllegalArgumentException("unrecognized column or keyword");
            }
            if (chars[this.mOffset] == '\'') {
                this.mOffset++;
                while (this.mOffset < chars.length) {
                    if (chars[this.mOffset] == '\'') {
                        if (this.mOffset + 1 >= chars.length || chars[this.mOffset + 1] != '\'') {
                            break;
                        } else {
                            this.mOffset++;
                        }
                    }
                    this.mOffset++;
                }
                if (this.mOffset == chars.length) {
                    throw new IllegalArgumentException("unterminated string");
                }
                this.mOffset++;
                this.mCurrentToken = 6;
                return;
            }
            throw new IllegalArgumentException("illegal character: " + chars[this.mOffset]);
        }

        private static final boolean isIdentifierStart(char c) {
            return c == '_' || (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z');
        }

        private static final boolean isIdentifierChar(char c) {
            return c == '_' || (c >= 'A' && c <= 'Z') || ((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9'));
        }
    }

    static void deleteFile(ContentResolver resolver, long id, String path, String mimeType) {
        try {
            File file = new File(path);
            file.delete();
        } catch (Exception e) {
            Log.w(Constants.TAG, "file: '" + path + "' couldn't be deleted", e);
        }
        resolver.delete(Downloads.ALL_DOWNLOADS_CONTENT_URI, "_id = ? ", new String[]{String.valueOf(id)});
    }
}
