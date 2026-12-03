package com.chartboost.sdk.impl;

import java.io.Closeable;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface ed extends Closeable {
    void a() throws IOException;

    void a(dx dxVar, long j) throws IOException;

    @Override // java.io.Closeable, java.lang.AutoCloseable
    void close() throws IOException;
}
