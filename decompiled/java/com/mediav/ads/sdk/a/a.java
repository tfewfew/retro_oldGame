package com.mediav.ads.sdk.a;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

/* JADX INFO: loaded from: classes.dex */
public final class a extends SQLiteOpenHelper {
    private static final String G = "mv_addb.db";
    private final String H;
    private final String I;

    private a(Context context) {
        super(context, G, (SQLiteDatabase.CursorFactory) null, 1);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onCreate(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.execSQL("CREATE TABLE info(path varchar(1024),thid integer,done integer,primary key(path,thid))");
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        if (i <= 0) {
            sQLiteDatabase.execSQL("DROP TABLE IF EXISTS downloadinfo");
        }
        sQLiteDatabase.execSQL("CREATE TABLE info(path varchar(1024),thid integer,done integer,primary key(path,thid))");
    }
}
