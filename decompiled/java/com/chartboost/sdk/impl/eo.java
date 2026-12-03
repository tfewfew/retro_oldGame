package com.chartboost.sdk.impl;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface eo {
    public static final eo a = new eo() { // from class: com.chartboost.sdk.impl.eo.1
        @Override // com.chartboost.sdk.impl.eo
        public void a(ev evVar) throws IOException {
            evVar.a(eg.REFUSED_STREAM);
        }
    };

    void a(ev evVar) throws IOException;
}
