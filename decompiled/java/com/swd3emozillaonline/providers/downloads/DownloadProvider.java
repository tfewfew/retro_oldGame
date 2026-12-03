package com.swd3emozillaonline.providers.downloads;

import android.content.ContentProvider;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.UriMatcher;
import android.content.pm.PackageManager;
import android.database.CrossProcessCursor;
import android.database.Cursor;
import android.database.CursorWindow;
import android.database.CursorWrapper;
import android.database.SQLException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.net.Uri;
import android.os.Binder;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.os.Process;
import android.util.Log;
import com.google.android.gms.drive.DriveFile;
import com.google.android.gms.location.LocationRequest;
import java.io.File;
import java.io.FileNotFoundException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class DownloadProvider extends ContentProvider {
    private static final int ALL_DOWNLOADS = 3;
    private static final int ALL_DOWNLOADS_ID = 4;
    private static final Uri[] BASE_URIS;
    private static final String DB_NAME = "downloads.db";
    private static final String DB_TABLE = "downloads";
    private static final int DB_VERSION = 106;
    private static final String DOWNLOAD_LIST_TYPE = "vnd.android.cursor.dir/download";
    private static final String DOWNLOAD_TYPE = "vnd.android.cursor.item/download";
    private static final int MY_DOWNLOADS = 1;
    private static final int MY_DOWNLOADS_ID = 2;
    private static final int REQUEST_HEADERS_URI = 5;
    private static final String[] sAppReadableColumnsArray;
    private static HashSet<String> sAppReadableColumnsSet;
    private static final UriMatcher sURIMatcher = new UriMatcher(-1);
    private SQLiteOpenHelper mOpenHelper = null;
    SystemFacade mSystemFacade;

    static {
        sURIMatcher.addURI(Downloads.AUTHORITY, "my_downloads", 1);
        sURIMatcher.addURI(Downloads.AUTHORITY, "my_downloads/#", 2);
        sURIMatcher.addURI(Downloads.AUTHORITY, "all_downloads", 3);
        sURIMatcher.addURI(Downloads.AUTHORITY, "all_downloads/#", 4);
        sURIMatcher.addURI(Downloads.AUTHORITY, "my_downloads/#/headers", 5);
        sURIMatcher.addURI(Downloads.AUTHORITY, "all_downloads/#/headers", 5);
        BASE_URIS = new Uri[]{Downloads.CONTENT_URI, Downloads.ALL_DOWNLOADS_CONTENT_URI};
        sAppReadableColumnsArray = new String[]{"_id", Downloads.COLUMN_APP_DATA, Downloads._DATA, Downloads.COLUMN_MIME_TYPE, Downloads.COLUMN_VISIBILITY, Downloads.COLUMN_DESTINATION, Downloads.COLUMN_CONTROL, "status", Downloads.COLUMN_LAST_MODIFICATION, Downloads.COLUMN_NOTIFICATION_PACKAGE, Downloads.COLUMN_NOTIFICATION_CLASS, Downloads.COLUMN_TOTAL_BYTES, Downloads.COLUMN_CURRENT_BYTES, "title", "description", "uri", Downloads.COLUMN_IS_VISIBLE_IN_DOWNLOADS_UI, Downloads.COLUMN_FILE_NAME_HINT, Downloads.COLUMN_DELETED};
        sAppReadableColumnsSet = new HashSet<>();
        for (int i = 0; i < sAppReadableColumnsArray.length; i++) {
            sAppReadableColumnsSet.add(sAppReadableColumnsArray[i]);
        }
    }

    private static class SqlSelection {
        public List<String> mParameters;
        public StringBuilder mWhereClause;

        private SqlSelection() {
            this.mWhereClause = new StringBuilder();
            this.mParameters = new ArrayList();
        }

        /* synthetic */ SqlSelection(SqlSelection sqlSelection) {
            this();
        }

        public <T> void appendClause(String newClause, T... tArr) {
            if (newClause != null && newClause.length() != 0) {
                if (this.mWhereClause.length() != 0) {
                    this.mWhereClause.append(" AND ");
                }
                this.mWhereClause.append("(");
                this.mWhereClause.append(newClause);
                this.mWhereClause.append(")");
                if (tArr != null) {
                    for (T t : tArr) {
                        this.mParameters.add(t.toString());
                    }
                }
            }
        }

        public String getSelection() {
            return this.mWhereClause.toString();
        }

        public String[] getParameters() {
            String[] array = new String[this.mParameters.size()];
            return (String[]) this.mParameters.toArray(array);
        }
    }

    private final class DatabaseHelper extends SQLiteOpenHelper {
        public DatabaseHelper(Context context) {
            super(context, DownloadProvider.DB_NAME, (SQLiteDatabase.CursorFactory) null, DownloadProvider.DB_VERSION);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase db) {
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "populating new database");
            }
            onUpgrade(db, 0, DownloadProvider.DB_VERSION);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase db, int oldV, int newV) {
            if (oldV == 31) {
                oldV = 100;
            } else if (oldV < 100) {
                Log.i(Constants.TAG, "Upgrading downloads database from version " + oldV + " to version " + newV + ", which will destroy all old data");
                oldV = 99;
            } else if (oldV > newV) {
                Log.i(Constants.TAG, "Downgrading downloads database from version " + oldV + " (current version is " + newV + "), destroying all old data");
                oldV = 99;
            }
            for (int version = oldV + 1; version <= newV; version++) {
                upgradeTo(db, version);
            }
        }

        private void upgradeTo(SQLiteDatabase db, int version) {
            switch (version) {
                case 100:
                    createDownloadsTable(db);
                    return;
                case 101:
                    createHeadersTable(db);
                    return;
                case LocationRequest.PRIORITY_BALANCED_POWER_ACCURACY /* 102 */:
                    addColumn(db, DownloadProvider.DB_TABLE, Downloads.COLUMN_IS_PUBLIC_API, "INTEGER NOT NULL DEFAULT 0");
                    addColumn(db, DownloadProvider.DB_TABLE, Downloads.COLUMN_ALLOW_ROAMING, "INTEGER NOT NULL DEFAULT 0");
                    addColumn(db, DownloadProvider.DB_TABLE, Downloads.COLUMN_ALLOWED_NETWORK_TYPES, "INTEGER NOT NULL DEFAULT 0");
                    return;
                case 103:
                    addColumn(db, DownloadProvider.DB_TABLE, Downloads.COLUMN_IS_VISIBLE_IN_DOWNLOADS_UI, "INTEGER NOT NULL DEFAULT 1");
                    makeCacheDownloadsInvisible(db);
                    return;
                case LocationRequest.PRIORITY_LOW_POWER /* 104 */:
                    addColumn(db, DownloadProvider.DB_TABLE, Downloads.COLUMN_BYPASS_RECOMMENDED_SIZE_LIMIT, "INTEGER NOT NULL DEFAULT 0");
                    return;
                case LocationRequest.PRIORITY_NO_POWER /* 105 */:
                    fillNullValues(db);
                    return;
                case DownloadProvider.DB_VERSION /* 106 */:
                    addColumn(db, DownloadProvider.DB_TABLE, Downloads.COLUMN_DELETED, "BOOLEAN NOT NULL DEFAULT 0");
                    return;
                default:
                    throw new IllegalStateException("Don't know how to upgrade to " + version);
            }
        }

        private void fillNullValues(SQLiteDatabase db) {
            ContentValues values = new ContentValues();
            values.put(Downloads.COLUMN_CURRENT_BYTES, (Integer) 0);
            fillNullValuesForColumn(db, values);
            values.put(Downloads.COLUMN_TOTAL_BYTES, (Integer) (-1));
            fillNullValuesForColumn(db, values);
            values.put("title", "");
            fillNullValuesForColumn(db, values);
            values.put("description", "");
            fillNullValuesForColumn(db, values);
        }

        private void fillNullValuesForColumn(SQLiteDatabase db, ContentValues values) {
            String column = values.valueSet().iterator().next().getKey();
            db.update(DownloadProvider.DB_TABLE, values, String.valueOf(column) + " is null", null);
            values.clear();
        }

        private void makeCacheDownloadsInvisible(SQLiteDatabase db) {
            ContentValues values = new ContentValues();
            values.put(Downloads.COLUMN_IS_VISIBLE_IN_DOWNLOADS_UI, (Boolean) false);
            db.update(DownloadProvider.DB_TABLE, values, "destination != 0", null);
        }

        private void addColumn(SQLiteDatabase db, String dbTable, String columnName, String columnDefinition) {
            db.execSQL("ALTER TABLE " + dbTable + " ADD COLUMN " + columnName + " " + columnDefinition);
        }

        private void createDownloadsTable(SQLiteDatabase db) {
            try {
                db.execSQL("DROP TABLE IF EXISTS downloads");
                db.execSQL("CREATE TABLE downloads(_id INTEGER PRIMARY KEY AUTOINCREMENT,uri TEXT, method INTEGER, entity TEXT, no_integrity BOOLEAN, hint TEXT, otaupdate BOOLEAN, _data TEXT, mimetype TEXT, destination INTEGER, no_system BOOLEAN, visibility INTEGER, control INTEGER, status INTEGER, numfailed INTEGER, lastmod BIGINT, notificationpackage TEXT, notificationclass TEXT, notificationextras TEXT, cookiedata TEXT, useragent TEXT, referer TEXT, total_bytes INTEGER, current_bytes INTEGER, etag TEXT, uid INTEGER, otheruid INTEGER, title TEXT, description TEXT); ");
            } catch (SQLException ex) {
                Log.e(Constants.TAG, "couldn't create table in downloads database");
                throw ex;
            }
        }

        private void createHeadersTable(SQLiteDatabase db) {
            db.execSQL("DROP TABLE IF EXISTS request_headers");
            db.execSQL("CREATE TABLE request_headers(id INTEGER PRIMARY KEY AUTOINCREMENT,download_id INTEGER NOT NULL,header TEXT NOT NULL,value TEXT NOT NULL);");
        }
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        if (this.mSystemFacade == null) {
            this.mSystemFacade = new RealSystemFacade(getContext());
        }
        this.mOpenHelper = new DatabaseHelper(getContext());
        return true;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        int match = sURIMatcher.match(uri);
        switch (match) {
            case 1:
                return DOWNLOAD_LIST_TYPE;
            case 2:
                return DOWNLOAD_TYPE;
            default:
                if (Constants.LOGV) {
                    Log.v(Constants.TAG, "calling getType on an unknown URI: " + uri);
                }
                throw new IllegalArgumentException("Unknown URI: " + uri);
        }
    }

    /* JADX WARN: Code duplicated, block: B:37:0x014e A[Catch: NameNotFoundException -> 0x02b2, TryCatch #0 {NameNotFoundException -> 0x02b2, blocks: (B:35:0x0144, B:37:0x014e, B:39:0x0155), top: B:71:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:39:0x0155 A[Catch: NameNotFoundException -> 0x02b2, TRY_LEAVE, TryCatch #0 {NameNotFoundException -> 0x02b2, blocks: (B:35:0x0144, B:37:0x014e, B:39:0x0155), top: B:71:0x0144 }] */
    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues values) {
        checkInsertPermissions(values);
        SQLiteDatabase db = this.mOpenHelper.getWritableDatabase();
        int match = sURIMatcher.match(uri);
        if (match != 1) {
            Log.d(Constants.TAG, "calling insert on an unknown/invalid URI: " + uri);
            throw new IllegalArgumentException("Unknown/Invalid URI " + uri);
        }
        ContentValues filteredValues = new ContentValues();
        copyString("uri", values, filteredValues);
        copyString(Downloads.COLUMN_APP_DATA, values, filteredValues);
        copyBoolean(Downloads.COLUMN_NO_INTEGRITY, values, filteredValues);
        copyString(Downloads.COLUMN_FILE_NAME_HINT, values, filteredValues);
        copyString(Downloads.COLUMN_MIME_TYPE, values, filteredValues);
        copyBoolean(Downloads.COLUMN_IS_PUBLIC_API, values, filteredValues);
        boolean isPublicApi = values.getAsBoolean(Downloads.COLUMN_IS_PUBLIC_API) == Boolean.TRUE;
        Integer dest = values.getAsInteger(Downloads.COLUMN_DESTINATION);
        if (dest != null) {
            if (getContext().checkCallingPermission("com.swd3emozillaonline.permission.ACCESS_DOWNLOAD_MANAGER_ADVANCED") != 0 && dest.intValue() != 0 && dest.intValue() != 4) {
                throw new SecurityException("unauthorized destination code");
            }
            if (dest.intValue() == 4) {
                getContext().enforcePermission("android.permission.WRITE_EXTERNAL_STORAGE", Binder.getCallingPid(), Binder.getCallingUid(), "need WRITE_EXTERNAL_STORAGE permission to use DESTINATION_FILE_URI");
                checkFileUriDestination(values);
            }
            filteredValues.put(Downloads.COLUMN_DESTINATION, dest);
        }
        Integer vis = values.getAsInteger(Downloads.COLUMN_VISIBILITY);
        if (vis == null) {
            if (dest.intValue() == 0) {
                filteredValues.put(Downloads.COLUMN_VISIBILITY, (Integer) 1);
            } else {
                filteredValues.put(Downloads.COLUMN_VISIBILITY, (Integer) 2);
            }
        } else {
            filteredValues.put(Downloads.COLUMN_VISIBILITY, vis);
        }
        copyInteger(Downloads.COLUMN_CONTROL, values, filteredValues);
        filteredValues.put("status", (Integer) 190);
        filteredValues.put(Downloads.COLUMN_LAST_MODIFICATION, Long.valueOf(this.mSystemFacade.currentTimeMillis()));
        String pckg = values.getAsString(Downloads.COLUMN_NOTIFICATION_PACKAGE);
        String clazz = values.getAsString(Downloads.COLUMN_NOTIFICATION_CLASS);
        if (pckg != null && (clazz != null || isPublicApi)) {
            int uid = Binder.getCallingUid();
            if (uid != 0) {
                try {
                    if (this.mSystemFacade.userOwnsPackage(uid, pckg)) {
                        filteredValues.put(Downloads.COLUMN_NOTIFICATION_PACKAGE, pckg);
                        if (clazz != null) {
                            filteredValues.put(Downloads.COLUMN_NOTIFICATION_CLASS, clazz);
                        }
                    }
                } catch (PackageManager.NameNotFoundException e) {
                }
            } else {
                filteredValues.put(Downloads.COLUMN_NOTIFICATION_PACKAGE, pckg);
                if (clazz != null) {
                    filteredValues.put(Downloads.COLUMN_NOTIFICATION_CLASS, clazz);
                }
            }
        }
        copyString(Downloads.COLUMN_NOTIFICATION_EXTRAS, values, filteredValues);
        copyString(Downloads.COLUMN_COOKIE_DATA, values, filteredValues);
        copyString(Downloads.COLUMN_USER_AGENT, values, filteredValues);
        copyString(Downloads.COLUMN_REFERER, values, filteredValues);
        if (getContext().checkCallingPermission("com.swd3emozillaonline.permission.ACCESS_DOWNLOAD_MANAGER_ADVANCED") == 0) {
            copyInteger(Downloads.COLUMN_OTHER_UID, values, filteredValues);
        }
        filteredValues.put(Constants.UID, Integer.valueOf(Binder.getCallingUid()));
        if (Binder.getCallingUid() == 0) {
            copyInteger(Constants.UID, values, filteredValues);
        }
        copyStringWithDefault("title", values, filteredValues, "");
        copyStringWithDefault("description", values, filteredValues, "");
        filteredValues.put(Downloads.COLUMN_TOTAL_BYTES, (Integer) (-1));
        filteredValues.put(Downloads.COLUMN_CURRENT_BYTES, (Integer) 0);
        if (values.containsKey(Downloads.COLUMN_IS_VISIBLE_IN_DOWNLOADS_UI)) {
            copyBoolean(Downloads.COLUMN_IS_VISIBLE_IN_DOWNLOADS_UI, values, filteredValues);
        } else {
            boolean isExternal = dest == null || dest.intValue() == 0;
            filteredValues.put(Downloads.COLUMN_IS_VISIBLE_IN_DOWNLOADS_UI, Boolean.valueOf(isExternal));
        }
        if (isPublicApi) {
            copyInteger(Downloads.COLUMN_ALLOWED_NETWORK_TYPES, values, filteredValues);
            copyBoolean(Downloads.COLUMN_ALLOW_ROAMING, values, filteredValues);
        }
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "initiating download with UID " + filteredValues.getAsInteger(Constants.UID));
            if (filteredValues.containsKey(Downloads.COLUMN_OTHER_UID)) {
                Log.v(Constants.TAG, "other UID " + filteredValues.getAsInteger(Downloads.COLUMN_OTHER_UID));
            }
        }
        Context context = getContext();
        context.startService(new Intent(context, (Class<?>) DownloadService.class));
        long rowID = db.insert(DB_TABLE, null, filteredValues);
        if (rowID == -1) {
            Log.d(Constants.TAG, "couldn't insert into downloads database");
            return null;
        }
        insertRequestHeaders(db, rowID, values);
        context.startService(new Intent(context, (Class<?>) DownloadService.class));
        notifyContentChanged(uri, match);
        return ContentUris.withAppendedId(Downloads.CONTENT_URI, rowID);
    }

    private void checkFileUriDestination(ContentValues values) {
        String fileUri = values.getAsString(Downloads.COLUMN_FILE_NAME_HINT);
        if (fileUri == null) {
            throw new IllegalArgumentException("DESTINATION_FILE_URI must include a file URI under COLUMN_FILE_NAME_HINT");
        }
        Uri uri = Uri.parse(fileUri);
        String scheme = uri.getScheme();
        if (scheme == null || !scheme.equals("file")) {
            throw new IllegalArgumentException("Not a file URI: " + uri);
        }
        String path = uri.getPath();
        if (path == null) {
            throw new IllegalArgumentException("Invalid file URI: " + uri);
        }
        String externalPath = Environment.getExternalStorageDirectory().getAbsolutePath();
        if (!path.startsWith(externalPath)) {
            throw new SecurityException("Destination must be on external storage: " + uri);
        }
    }

    private void checkInsertPermissions(ContentValues values) {
        if (getContext().checkCallingOrSelfPermission("com.swd3emozillaonline.permission.ACCESS_DOWNLOAD_MANAGER") != 0) {
            getContext().enforceCallingOrSelfPermission("android.permission.INTERNET", "INTERNET permission is required to use the download manager");
            ContentValues values2 = new ContentValues(values);
            enforceAllowedValues(values2, Downloads.COLUMN_IS_PUBLIC_API, Boolean.TRUE);
            enforceAllowedValues(values2, Downloads.COLUMN_DESTINATION, 4);
            if (getContext().checkCallingOrSelfPermission(Downloads.PERMISSION_NO_NOTIFICATION) == 0) {
                enforceAllowedValues(values2, Downloads.COLUMN_VISIBILITY, 2, 0);
            } else {
                enforceAllowedValues(values2, Downloads.COLUMN_VISIBILITY, 0);
            }
            values2.remove("uri");
            values2.remove("title");
            values2.remove("description");
            values2.remove(Downloads.COLUMN_MIME_TYPE);
            values2.remove(Downloads.COLUMN_FILE_NAME_HINT);
            values2.remove(Downloads.COLUMN_NOTIFICATION_PACKAGE);
            values2.remove(Downloads.COLUMN_ALLOWED_NETWORK_TYPES);
            values2.remove(Downloads.COLUMN_ALLOW_ROAMING);
            values2.remove(Downloads.COLUMN_IS_VISIBLE_IN_DOWNLOADS_UI);
            Iterator<Map.Entry<String, Object>> iterator = values2.valueSet().iterator();
            while (iterator.hasNext()) {
                String key = iterator.next().getKey();
                if (key.startsWith(Downloads.RequestHeaders.INSERT_KEY_PREFIX)) {
                    iterator.remove();
                }
            }
            if (values2.size() > 0) {
                StringBuilder error = new StringBuilder("Invalid columns in request: ");
                for (Map.Entry<String, Object> entry : values2.valueSet()) {
                    if (1 == 0) {
                        error.append(", ");
                    }
                    error.append(entry.getKey());
                }
                throw new SecurityException(error.toString());
            }
        }
    }

    private void enforceAllowedValues(ContentValues values, String column, Object... allowedValues) {
        Object value = values.get(column);
        values.remove(column);
        for (Object allowedValue : allowedValues) {
            if (value != null || allowedValue != null) {
                if (value != null && value.equals(allowedValue)) {
                    return;
                }
            } else {
                return;
            }
        }
        throw new SecurityException("Invalid value for " + column + ": " + value);
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs, String sort) {
        Helpers.validateSelection(selection, sAppReadableColumnsSet);
        SQLiteDatabase db = this.mOpenHelper.getReadableDatabase();
        int match = sURIMatcher.match(uri);
        if (match == -1) {
            if (Constants.LOGV) {
                Log.v(Constants.TAG, "querying unknown URI: " + uri);
            }
            throw new IllegalArgumentException("Unknown URI: " + uri);
        }
        if (match == 5) {
            if (projection != null || selection != null || sort != null) {
                throw new UnsupportedOperationException("Request header queries do not support projections, selections or sorting");
            }
            return queryRequestHeaders(db, uri);
        }
        SqlSelection fullSelection = getWhereClause(uri, selection, selectionArgs, match);
        if (Constants.LOGVV) {
            logVerboseQueryInfo(projection, selection, selectionArgs, sort, db);
        }
        Cursor ret = db.query(DB_TABLE, projection, fullSelection.getSelection(), fullSelection.getParameters(), null, null, sort);
        if (ret != null) {
            ret = new ReadOnlyCursorWrapper(ret);
        }
        if (ret != null) {
            ret.setNotificationUri(getContext().getContentResolver(), uri);
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "created cursor " + ret + " on behalf of " + Binder.getCallingPid());
                return ret;
            }
            return ret;
        }
        if (Constants.LOGV) {
            Log.v(Constants.TAG, "query failed in downloads database");
            return ret;
        }
        return ret;
    }

    private void logVerboseQueryInfo(String[] projection, String selection, String[] selectionArgs, String sort, SQLiteDatabase db) {
        StringBuilder sb = new StringBuilder();
        sb.append("starting query, database is ");
        if (db != null) {
            sb.append("not ");
        }
        sb.append("null; ");
        if (projection == null) {
            sb.append("projection is null; ");
        } else if (projection.length == 0) {
            sb.append("projection is empty; ");
        } else {
            for (int i = 0; i < projection.length; i++) {
                sb.append("projection[");
                sb.append(i);
                sb.append("] is ");
                sb.append(projection[i]);
                sb.append("; ");
            }
        }
        sb.append("selection is ");
        sb.append(selection);
        sb.append("; ");
        if (selectionArgs == null) {
            sb.append("selectionArgs is null; ");
        } else if (selectionArgs.length == 0) {
            sb.append("selectionArgs is empty; ");
        } else {
            for (int i2 = 0; i2 < selectionArgs.length; i2++) {
                sb.append("selectionArgs[");
                sb.append(i2);
                sb.append("] is ");
                sb.append(selectionArgs[i2]);
                sb.append("; ");
            }
        }
        sb.append("sort is ");
        sb.append(sort);
        sb.append(".");
        Log.v(Constants.TAG, sb.toString());
    }

    private String getDownloadIdFromUri(Uri uri) {
        return uri.getPathSegments().get(1);
    }

    private void insertRequestHeaders(SQLiteDatabase db, long downloadId, ContentValues values) {
        ContentValues rowValues = new ContentValues();
        rowValues.put(Downloads.RequestHeaders.COLUMN_DOWNLOAD_ID, Long.valueOf(downloadId));
        for (Map.Entry<String, Object> entry : values.valueSet()) {
            String key = entry.getKey();
            if (key.startsWith(Downloads.RequestHeaders.INSERT_KEY_PREFIX)) {
                String headerLine = entry.getValue().toString();
                if (!headerLine.contains(":")) {
                    throw new IllegalArgumentException("Invalid HTTP header line: " + headerLine);
                }
                String[] parts = headerLine.split(":", 2);
                rowValues.put(Downloads.RequestHeaders.COLUMN_HEADER, parts[0].trim());
                rowValues.put(Downloads.RequestHeaders.COLUMN_VALUE, parts[1].trim());
                db.insert(Downloads.RequestHeaders.HEADERS_DB_TABLE, null, rowValues);
            }
        }
    }

    private Cursor queryRequestHeaders(SQLiteDatabase db, Uri uri) {
        String where = "download_id=" + getDownloadIdFromUri(uri);
        String[] projection = {Downloads.RequestHeaders.COLUMN_HEADER, Downloads.RequestHeaders.COLUMN_VALUE};
        Cursor cursor = db.query(Downloads.RequestHeaders.HEADERS_DB_TABLE, projection, where, null, null, null, null);
        return new ReadOnlyCursorWrapper(cursor);
    }

    private void deleteRequestHeaders(SQLiteDatabase db, String where, String[] whereArgs) {
        String[] projection = {"_id"};
        Cursor cursor = db.query(DB_TABLE, projection, where, whereArgs, null, null, null, null);
        try {
            cursor.moveToFirst();
            while (!cursor.isAfterLast()) {
                long id = cursor.getLong(0);
                String idWhere = "download_id=" + id;
                db.delete(Downloads.RequestHeaders.HEADERS_DB_TABLE, idWhere, null);
                cursor.moveToNext();
            }
            cursor.close();
        } catch (Throwable th) {
            cursor.close();
            throw th;
        }
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues values, String where, String[] whereArgs) {
        ContentValues filteredValues;
        int count;
        Helpers.validateSelection(where, sAppReadableColumnsSet);
        SQLiteDatabase db = this.mOpenHelper.getWritableDatabase();
        boolean startService = false;
        if (values.containsKey(Downloads.COLUMN_DELETED) && values.getAsInteger(Downloads.COLUMN_DELETED).intValue() == 1) {
            startService = true;
        }
        if (Binder.getCallingPid() != Process.myPid()) {
            filteredValues = new ContentValues();
            copyString(Downloads.COLUMN_APP_DATA, values, filteredValues);
            copyInteger(Downloads.COLUMN_VISIBILITY, values, filteredValues);
            Integer i = values.getAsInteger(Downloads.COLUMN_CONTROL);
            if (i != null) {
                filteredValues.put(Downloads.COLUMN_CONTROL, i);
                startService = true;
            }
            copyInteger(Downloads.COLUMN_CONTROL, values, filteredValues);
            copyString("title", values, filteredValues);
            copyString("description", values, filteredValues);
            copyInteger(Downloads.COLUMN_DELETED, values, filteredValues);
        } else {
            filteredValues = values;
            String filename = values.getAsString(Downloads._DATA);
            if (filename != null) {
                Cursor c = query(uri, new String[]{"title"}, null, null, null);
                if (!c.moveToFirst() || c.getString(0).length() == 0) {
                    values.put("title", new File(filename).getName());
                }
                c.close();
            }
            Integer status = values.getAsInteger("status");
            boolean isRestart = status != null && status.intValue() == 190;
            boolean isUserBypassingSizeLimit = values.containsKey(Downloads.COLUMN_BYPASS_RECOMMENDED_SIZE_LIMIT);
            if (isRestart || isUserBypassingSizeLimit) {
                startService = true;
            }
        }
        int match = sURIMatcher.match(uri);
        switch (match) {
            case 1:
            case 2:
            case 3:
            case 4:
                SqlSelection selection = getWhereClause(uri, where, whereArgs, match);
                if (filteredValues.size() > 0) {
                    count = db.update(DB_TABLE, filteredValues, selection.getSelection(), selection.getParameters());
                } else {
                    count = 0;
                }
                notifyContentChanged(uri, match);
                if (startService) {
                    Context context = getContext();
                    context.startService(new Intent(context, (Class<?>) DownloadService.class));
                }
                return count;
            default:
                Log.d(Constants.TAG, "updating unknown/invalid URI: " + uri);
                throw new UnsupportedOperationException("Cannot update URI: " + uri);
        }
    }

    private void notifyContentChanged(Uri uri, int uriMatch) {
        Long downloadId = null;
        if (uriMatch == 2 || uriMatch == 4) {
            downloadId = Long.valueOf(Long.parseLong(getDownloadIdFromUri(uri)));
        }
        for (Uri uriToNotify : BASE_URIS) {
            if (downloadId != null) {
                uriToNotify = ContentUris.withAppendedId(uriToNotify, downloadId.longValue());
            }
            getContext().getContentResolver().notifyChange(uriToNotify, null);
        }
    }

    private SqlSelection getWhereClause(Uri uri, String where, String[] whereArgs, int uriMatch) {
        SqlSelection selection = new SqlSelection(null);
        selection.appendClause(where, whereArgs);
        if (uriMatch == 2 || uriMatch == 4) {
            selection.appendClause("_id = ?", getDownloadIdFromUri(uri));
        }
        if ((uriMatch == 1 || uriMatch == 2) && getContext().checkCallingPermission(Downloads.PERMISSION_ACCESS_ALL) != 0) {
            selection.appendClause("uid= ? OR otheruid= ?", Integer.valueOf(Binder.getCallingUid()), Integer.valueOf(Binder.getCallingPid()));
        }
        return selection;
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String where, String[] whereArgs) {
        Helpers.validateSelection(where, sAppReadableColumnsSet);
        SQLiteDatabase db = this.mOpenHelper.getWritableDatabase();
        int match = sURIMatcher.match(uri);
        switch (match) {
            case 1:
            case 2:
            case 3:
            case 4:
                SqlSelection selection = getWhereClause(uri, where, whereArgs, match);
                deleteRequestHeaders(db, selection.getSelection(), selection.getParameters());
                int count = db.delete(DB_TABLE, selection.getSelection(), selection.getParameters());
                notifyContentChanged(uri, match);
                return count;
            default:
                Log.d(Constants.TAG, "deleting unknown/invalid URI: " + uri);
                throw new UnsupportedOperationException("Cannot delete URI: " + uri);
        }
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        int count = 0;
        if (Constants.LOGVV) {
            logVerboseOpenFileInfo(uri, mode);
        }
        Cursor cursor = query(uri, new String[]{Downloads._DATA}, null, null, null);
        if (cursor != null) {
            try {
                count = cursor.getCount();
            } catch (Throwable th) {
                if (cursor != null) {
                    cursor.close();
                }
                throw th;
            }
        }
        if (count != 1) {
            if (count == 0) {
                throw new FileNotFoundException("No entry for " + uri);
            }
            throw new FileNotFoundException("Multiple items at " + uri);
        }
        cursor.moveToFirst();
        String path = cursor.getString(0);
        if (cursor != null) {
            cursor.close();
        }
        if (path == null) {
            throw new FileNotFoundException("No filename found.");
        }
        if (!Helpers.isFilenameValid(path)) {
            throw new FileNotFoundException("Invalid filename.");
        }
        if (!"r".equals(mode)) {
            throw new FileNotFoundException("Bad mode for " + uri + ": " + mode);
        }
        ParcelFileDescriptor ret = ParcelFileDescriptor.open(new File(path), DriveFile.MODE_READ_ONLY);
        if (ret == null) {
            if (Constants.LOGV) {
                Log.v(Constants.TAG, "couldn't open file");
            }
            throw new FileNotFoundException("couldn't open file");
        }
        return ret;
    }

    private void logVerboseOpenFileInfo(Uri uri, String mode) {
        Log.v(Constants.TAG, "openFile uri: " + uri + ", mode: " + mode + ", uid: " + Binder.getCallingUid());
        Cursor cursor = query(Downloads.CONTENT_URI, new String[]{"_id"}, null, null, "_id");
        if (cursor == null) {
            Log.v(Constants.TAG, "null cursor in openFile");
        } else {
            if (!cursor.moveToFirst()) {
                Log.v(Constants.TAG, "empty cursor in openFile");
            } else {
                do {
                    Log.v(Constants.TAG, "row " + cursor.getInt(0) + " available");
                } while (cursor.moveToNext());
            }
            cursor.close();
        }
        Cursor cursor2 = query(uri, new String[]{Downloads._DATA}, null, null, null);
        if (cursor2 == null) {
            Log.v(Constants.TAG, "null cursor in openFile");
            return;
        }
        if (!cursor2.moveToFirst()) {
            Log.v(Constants.TAG, "empty cursor in openFile");
        } else {
            String filename = cursor2.getString(0);
            Log.v(Constants.TAG, "filename in openFile: " + filename);
            if (new File(filename).isFile()) {
                Log.v(Constants.TAG, "file exists in openFile");
            }
        }
        cursor2.close();
    }

    private static final void copyInteger(String key, ContentValues from, ContentValues to) {
        Integer i = from.getAsInteger(key);
        if (i != null) {
            to.put(key, i);
        }
    }

    private static final void copyBoolean(String key, ContentValues from, ContentValues to) {
        Boolean b = from.getAsBoolean(key);
        if (b != null) {
            to.put(key, b);
        }
    }

    private static final void copyString(String key, ContentValues from, ContentValues to) {
        String s = from.getAsString(key);
        if (s != null) {
            to.put(key, s);
        }
    }

    private static final void copyStringWithDefault(String key, ContentValues from, ContentValues to, String defaultValue) {
        copyString(key, from, to);
        if (!to.containsKey(key)) {
            to.put(key, defaultValue);
        }
    }

    private class ReadOnlyCursorWrapper extends CursorWrapper implements CrossProcessCursor {
        private CrossProcessCursor mCursor;

        public ReadOnlyCursorWrapper(Cursor cursor) {
            super(cursor);
            this.mCursor = (CrossProcessCursor) cursor;
        }

        public boolean deleteRow() {
            throw new SecurityException("Download manager cursors are read-only");
        }

        public boolean commitUpdates() {
            throw new SecurityException("Download manager cursors are read-only");
        }

        @Override // android.database.CrossProcessCursor
        public void fillWindow(int pos, CursorWindow window) {
            this.mCursor.fillWindow(pos, window);
        }

        @Override // android.database.CrossProcessCursor
        public CursorWindow getWindow() {
            return this.mCursor.getWindow();
        }

        @Override // android.database.CrossProcessCursor
        public boolean onMove(int oldPosition, int newPosition) {
            return this.mCursor.onMove(oldPosition, newPosition);
        }
    }
}
