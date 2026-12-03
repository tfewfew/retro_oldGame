package com.chartboost.sdk.impl;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface co {
    void a();

    void a(int i);

    void b(int i);

    boolean c(int i);

    void d(int i);

    public static final class a implements co {
        long a = 0;

        @Override // com.chartboost.sdk.impl.co
        public void a() {
            this.a = 0L;
        }

        @Override // com.chartboost.sdk.impl.co
        public void a(int i) {
            this.a |= 1 << e(i);
        }

        @Override // com.chartboost.sdk.impl.co
        public void b(int i) {
            this.a ^= 1 << e(i);
        }

        @Override // com.chartboost.sdk.impl.co
        public boolean c(int i) {
            return ((this.a >> e(i)) & 1) == 1;
        }

        @Override // com.chartboost.sdk.impl.co
        public void d(int i) {
            this.a <<= e(i);
        }

        public String toString() {
            return Long.toBinaryString(this.a);
        }

        public co b() {
            return new b(this);
        }

        private static int e(int i) {
            if (i < 0 || i > 63) {
                throw new IllegalArgumentException(String.format("input must be between 0 and 63: %s", Integer.valueOf(i)));
            }
            return i;
        }
    }

    public static final class b implements co {
        long[] a;
        private int b;

        public b() {
            this.a = new long[1];
        }

        private b(a aVar) {
            this.a = new long[]{aVar.a, 0};
        }

        private void e(int i) {
            long[] jArr = new long[i];
            if (this.a != null) {
                System.arraycopy(this.a, 0, jArr, 0, this.a.length);
            }
            this.a = jArr;
        }

        private int f(int i) {
            int i2 = (this.b + i) / 64;
            if (i2 > this.a.length - 1) {
                e(i2 + 1);
            }
            return i2;
        }

        private int g(int i) {
            return (this.b + i) % 64;
        }

        @Override // com.chartboost.sdk.impl.co
        public void a() {
            Arrays.fill(this.a, 0L);
        }

        @Override // com.chartboost.sdk.impl.co
        public void a(int i) {
            h(i);
            int iF = f(i);
            long[] jArr = this.a;
            jArr[iF] = jArr[iF] | (1 << g(i));
        }

        @Override // com.chartboost.sdk.impl.co
        public void b(int i) {
            h(i);
            int iF = f(i);
            long[] jArr = this.a;
            jArr[iF] = jArr[iF] ^ (1 << g(i));
        }

        @Override // com.chartboost.sdk.impl.co
        public boolean c(int i) {
            h(i);
            return (this.a[f(i)] & (1 << g(i))) != 0;
        }

        @Override // com.chartboost.sdk.impl.co
        public void d(int i) {
            this.b -= h(i);
            if (this.b < 0) {
                int i2 = (this.b / (-64)) + 1;
                long[] jArr = new long[this.a.length + i2];
                System.arraycopy(this.a, 0, jArr, i2, this.a.length);
                this.a = jArr;
                this.b = (this.b % 64) + 64;
            }
        }

        public String toString() {
            StringBuilder sb = new StringBuilder("{");
            List<Integer> listB = b();
            int size = listB.size();
            for (int i = 0; i < size; i++) {
                if (i > 0) {
                    sb.append(',');
                }
                sb.append(listB.get(i));
            }
            return sb.append('}').toString();
        }

        List<Integer> b() {
            ArrayList arrayList = new ArrayList();
            int length = (this.a.length * 64) - this.b;
            for (int i = 0; i < length; i++) {
                if (c(i)) {
                    arrayList.add(Integer.valueOf(i));
                }
            }
            return arrayList;
        }

        private static int h(int i) {
            if (i < 0) {
                throw new IllegalArgumentException(String.format("input must be a positive number: %s", Integer.valueOf(i)));
            }
            return i;
        }
    }
}
