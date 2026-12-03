package com.chartboost.sdk.impl;

import java.net.InetAddress;
import java.net.UnknownHostException;

/* JADX INFO: loaded from: classes.dex */
public interface cp {
    public static final cp a = new cp() { // from class: com.chartboost.sdk.impl.cp.1
        @Override // com.chartboost.sdk.impl.cp
        public InetAddress[] a(String str) throws UnknownHostException {
            if (str == null) {
                throw new UnknownHostException("host == null");
            }
            return InetAddress.getAllByName(str);
        }
    };

    InetAddress[] a(String str) throws UnknownHostException;
}
