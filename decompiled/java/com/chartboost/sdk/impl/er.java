package com.chartboost.sdk.impl;

import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface er {
    public static final er a = new er() { // from class: com.chartboost.sdk.impl.er.1
        @Override // com.chartboost.sdk.impl.er
        public boolean a(int i, List<ej> list) {
            return true;
        }

        @Override // com.chartboost.sdk.impl.er
        public boolean a(int i, List<ej> list, boolean z) {
            return true;
        }

        @Override // com.chartboost.sdk.impl.er
        public boolean a(int i, dr drVar, int i2, boolean z) throws IOException {
            drVar.b(i2);
            return true;
        }

        @Override // com.chartboost.sdk.impl.er
        public void a(int i, eg egVar) {
        }
    };

    void a(int i, eg egVar);

    boolean a(int i, dr drVar, int i2, boolean z) throws IOException;

    boolean a(int i, List<ej> list);

    boolean a(int i, List<ej> list, boolean z);
}
