package com.chartboost.sdk.impl;

/* JADX INFO: loaded from: classes.dex */
public class fs extends fr {
    final fg b;

    public fg b() {
        return this.b;
    }

    @Override // com.chartboost.sdk.impl.fr
    public boolean equals(Object o) {
        if (!(o instanceof fs)) {
            return false;
        }
        fs fsVar = (fs) o;
        return this.a.equals(fsVar.a) && this.b.equals(fsVar.b);
    }

    @Override // com.chartboost.sdk.impl.fr
    public int hashCode() {
        return this.a.hashCode() ^ this.b.hashCode();
    }
}
