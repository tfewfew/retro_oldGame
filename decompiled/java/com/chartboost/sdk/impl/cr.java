package com.chartboost.sdk.impl;

import java.io.IOException;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.SocketException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.net.ssl.SSLSocket;

/* JADX INFO: loaded from: classes.dex */
public class cr {
    private static final cr a = c();

    public static cr a() {
        return a;
    }

    public String b() {
        return "OkHttp";
    }

    public void a(String str) {
        System.out.println(str);
    }

    public void a(Socket socket) throws SocketException {
    }

    public void b(Socket socket) throws SocketException {
    }

    public URI a(URL url) throws URISyntaxException {
        return url.toURI();
    }

    public void a(SSLSocket sSLSocket, String str) {
    }

    public void a(SSLSocket sSLSocket) {
        sSLSocket.setEnabledProtocols(new String[]{"SSLv3"});
    }

    public ds b(SSLSocket sSLSocket) {
        return null;
    }

    public void a(SSLSocket sSLSocket, List<cj> list) {
    }

    public void a(Socket socket, InetSocketAddress inetSocketAddress, int i) throws IOException {
        socket.connect(inetSocketAddress, i);
    }

    private static cr c() {
        Class<?> cls;
        Method method;
        Method method2;
        Method method3;
        Method method4;
        Method method5;
        Method method6 = null;
        try {
            try {
                cls = Class.forName("com.android.org.conscrypt.OpenSSLSocketImpl");
            } catch (NoSuchMethodException e) {
                try {
                    Class<?> cls2 = Class.forName("org.eclipse.jetty.npn.NextProtoNego");
                    return new b(cls2.getMethod("put", SSLSocket.class, Class.forName("org.eclipse.jetty.npn.NextProtoNego$Provider")), cls2.getMethod("get", SSLSocket.class), Class.forName("org.eclipse.jetty.npn.NextProtoNego$ClientProvider"), Class.forName("org.eclipse.jetty.npn.NextProtoNego$ServerProvider"));
                } catch (ClassNotFoundException | NoSuchMethodException e2) {
                    return new cr();
                }
            }
        } catch (ClassNotFoundException e3) {
            try {
                cls = Class.forName("org.apache.harmony.xnet.provider.jsse.OpenSSLSocketImpl");
            } catch (ClassNotFoundException e4) {
                Class<?> cls3 = Class.forName("org.eclipse.jetty.npn.NextProtoNego");
                return new b(cls3.getMethod("put", SSLSocket.class, Class.forName("org.eclipse.jetty.npn.NextProtoNego$Provider")), cls3.getMethod("get", SSLSocket.class), Class.forName("org.eclipse.jetty.npn.NextProtoNego$ClientProvider"), Class.forName("org.eclipse.jetty.npn.NextProtoNego$ServerProvider"));
            }
        }
        Method method7 = cls.getMethod("setUseSessionTickets", Boolean.TYPE);
        Method method8 = cls.getMethod("setHostname", String.class);
        try {
            Method method9 = cls.getMethod("setNpnProtocols", byte[].class);
            try {
                Method method10 = cls.getMethod("getNpnSelectedProtocol", new Class[0]);
                try {
                    method5 = cls.getMethod("setAlpnProtocols", byte[].class);
                    try {
                        method6 = cls.getMethod("getAlpnSelectedProtocol", new Class[0]);
                    } catch (NoSuchMethodException e5) {
                    }
                } catch (NoSuchMethodException e6) {
                    method5 = null;
                }
                method2 = method6;
                Method method11 = method5;
                method = method9;
                method4 = method10;
                method3 = method11;
            } catch (NoSuchMethodException e7) {
                method = method9;
                method2 = null;
                method3 = null;
                method4 = null;
            }
        } catch (NoSuchMethodException e8) {
            method = null;
        }
        return new a(cls, method7, method8, method, method4, method3, method2);
    }

    private static class a extends cr {
        protected final Class<?> a;
        private final Method b;
        private final Method c;
        private final Method d;
        private final Method e;
        private final Method f;
        private final Method g;

        private a(Class<?> cls, Method method, Method method2, Method method3, Method method4, Method method5, Method method6) {
            this.a = cls;
            this.b = method;
            this.c = method2;
            this.d = method3;
            this.e = method4;
            this.f = method5;
            this.g = method6;
        }

        @Override // com.chartboost.sdk.impl.cr
        public void a(Socket socket, InetSocketAddress inetSocketAddress, int i) throws IOException {
            try {
                socket.connect(inetSocketAddress, i);
            } catch (SecurityException e) {
                IOException iOException = new IOException("Exception in connect");
                iOException.initCause(e);
                throw iOException;
            }
        }

        @Override // com.chartboost.sdk.impl.cr
        public void a(SSLSocket sSLSocket, String str) {
            super.a(sSLSocket, str);
            if (this.a.isInstance(sSLSocket)) {
                try {
                    this.b.invoke(sSLSocket, true);
                    this.c.invoke(sSLSocket, str);
                } catch (IllegalAccessException e) {
                    throw new AssertionError(e);
                } catch (InvocationTargetException e2) {
                    throw new RuntimeException(e2);
                }
            }
        }

        @Override // com.chartboost.sdk.impl.cr
        public void a(SSLSocket sSLSocket, List<cj> list) {
            if (this.d != null && this.a.isInstance(sSLSocket)) {
                try {
                    Object[] objArr = {a(list)};
                    if (this.f != null) {
                        this.f.invoke(sSLSocket, objArr);
                    }
                    this.d.invoke(sSLSocket, objArr);
                } catch (IllegalAccessException e) {
                    throw new AssertionError(e);
                } catch (InvocationTargetException e2) {
                    throw new RuntimeException(e2);
                }
            }
        }

        @Override // com.chartboost.sdk.impl.cr
        public ds b(SSLSocket sSLSocket) {
            ds dsVarA;
            byte[] bArr;
            if (this.e != null && this.a.isInstance(sSLSocket)) {
                try {
                    if (this.g == null || (bArr = (byte[]) this.g.invoke(sSLSocket, new Object[0])) == null) {
                        byte[] bArr2 = (byte[]) this.e.invoke(sSLSocket, new Object[0]);
                        dsVarA = bArr2 == null ? null : ds.a(bArr2);
                    } else {
                        dsVarA = ds.a(bArr);
                    }
                    return dsVarA;
                } catch (IllegalAccessException e) {
                    throw new AssertionError(e);
                } catch (InvocationTargetException e2) {
                    throw new RuntimeException(e2);
                }
            }
            return null;
        }
    }

    private static class b extends cr {
        private final Method a;
        private final Method b;
        private final Class<?> c;
        private final Class<?> d;

        public b(Method method, Method method2, Class<?> cls, Class<?> cls2) {
            this.b = method;
            this.a = method2;
            this.c = cls;
            this.d = cls2;
        }

        @Override // com.chartboost.sdk.impl.cr
        public void a(SSLSocket sSLSocket, List<cj> list) {
            try {
                ArrayList arrayList = new ArrayList(list.size());
                int size = list.size();
                for (int i = 0; i < size; i++) {
                    arrayList.add(list.get(i).d.a());
                }
                this.b.invoke(null, sSLSocket, Proxy.newProxyInstance(cr.class.getClassLoader(), new Class[]{this.c, this.d}, new c(arrayList)));
            } catch (IllegalAccessException e) {
                throw new AssertionError(e);
            } catch (InvocationTargetException e2) {
                throw new AssertionError(e2);
            }
        }

        @Override // com.chartboost.sdk.impl.cr
        public ds b(SSLSocket sSLSocket) {
            try {
                c cVar = (c) Proxy.getInvocationHandler(this.a.invoke(null, sSLSocket));
                if (!cVar.b && cVar.c == null) {
                    Logger.getLogger("com.squareup.okhttp.OkHttpClient").log(Level.INFO, "NPN callback dropped so SPDY is disabled. Is npn-boot on the boot class path?");
                    return null;
                }
                return cVar.b ? null : ds.a(cVar.c);
            } catch (IllegalAccessException e) {
                throw new AssertionError();
            } catch (InvocationTargetException e2) {
                throw new AssertionError();
            }
        }
    }

    private static class c implements InvocationHandler {
        private final List<String> a;
        private boolean b;
        private String c;

        public c(List<String> list) {
            this.a = list;
        }

        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
            String name = method.getName();
            Class<?> returnType = method.getReturnType();
            if (args == null) {
                args = cs.b;
            }
            if (name.equals("supports") && Boolean.TYPE == returnType) {
                return true;
            }
            if (name.equals("unsupported") && Void.TYPE == returnType) {
                this.b = true;
                return null;
            }
            if (name.equals("protocols") && args.length == 0) {
                return this.a;
            }
            if (name.equals("selectProtocol") && String.class == returnType && args.length == 1 && (args[0] == null || (args[0] instanceof List))) {
                List list = (List) args[0];
                int size = list.size();
                for (int i = 0; i < size; i++) {
                    if (this.a.contains(list.get(i))) {
                        String str = (String) list.get(i);
                        this.c = str;
                        return str;
                    }
                }
                String str2 = this.a.get(0);
                this.c = str2;
                return str2;
            }
            if (name.equals("protocolSelected") && args.length == 1) {
                this.c = (String) args[0];
                return null;
            }
            return method.invoke(this, args);
        }
    }

    static byte[] a(List<cj> list) {
        Iterator<cj> it = list.iterator();
        int iE = 0;
        while (it.hasNext()) {
            iE = it.next().d.e() + 1 + iE;
        }
        byte[] bArr = new byte[iE];
        int i = 0;
        for (cj cjVar : list) {
            int iE2 = cjVar.d.e();
            int i2 = i + 1;
            bArr[i] = (byte) iE2;
            System.arraycopy(cjVar.d.f(), 0, bArr, i2, iE2);
            i = i2 + iE2;
        }
        return bArr;
    }
}
