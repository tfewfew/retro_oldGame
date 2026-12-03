package com.chartboost.sdk.impl;

import android.app.AlertDialog;
import android.content.DialogInterface;
import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Model.CBError;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public class ac extends ab {
    private static ac d;

    private ac() {
    }

    public static ac f() {
        if (d == null) {
            d = new ac();
        }
        return d;
    }

    @Override // com.chartboost.sdk.impl.ab, com.chartboost.sdk.b
    protected com.chartboost.sdk.Model.a a(String str, boolean z) {
        return new com.chartboost.sdk.Model.a(com.chartboost.sdk.Model.a.c.REWARDED_VIDEO, z, str, false);
    }

    @Override // com.chartboost.sdk.impl.ab, com.chartboost.sdk.b
    protected av d(com.chartboost.sdk.Model.a aVar) {
        av avVar = new av("/reward/get", null, "main");
        avVar.a(k.a.HIGH);
        avVar.a(com.chartboost.sdk.Model.b.b);
        bd bdVarA = bd.a();
        JSONArray jSONArray = new JSONArray();
        String[] strArrC = bdVarA.c();
        if (strArrC != null) {
            for (String str : strArrC) {
                jSONArray.put(str);
            }
        }
        return avVar;
    }

    @Override // com.chartboost.sdk.b
    protected void h(com.chartboost.sdk.Model.a aVar) {
    }

    @Override // com.chartboost.sdk.b
    public void f(com.chartboost.sdk.Model.a aVar) {
        if (!b(aVar.a, aVar)) {
            a(aVar, CBError.CBImpressionError.INTERNAL);
        } else {
            super.f(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chartboost.sdk.b
    public void g(final com.chartboost.sdk.Model.a aVar) {
        com.chartboost.sdk.Libraries.e.a aVarA = aVar.a.a("ux").a("pre-popup");
        if (aVarA.c() && aVarA.a("title").d() && aVarA.a("text").d() && aVarA.a("confirm").d() && aVarA.a("cancel").d()) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this.a.getContext());
            builder.setTitle(aVarA.e("title"));
            builder.setMessage(aVarA.e("text")).setCancelable(false).setPositiveButton(aVarA.e("confirm"), new DialogInterface.OnClickListener() { // from class: com.chartboost.sdk.impl.ac.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialog, int id) {
                    ac.super.g(aVar);
                }
            }).setNegativeButton(aVarA.e("cancel"), new DialogInterface.OnClickListener() { // from class: com.chartboost.sdk.impl.ac.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialog, int id) {
                    dialog.cancel();
                    ac.this.a(aVar, CBError.CBImpressionError.USER_CANCELLATION);
                }
            });
            builder.create().show();
        }
        super.g(aVar);
    }

    @Override // com.chartboost.sdk.impl.ab, com.chartboost.sdk.b
    protected com.chartboost.sdk.b.a c() {
        return new com.chartboost.sdk.b.a() { // from class: com.chartboost.sdk.impl.ac.3
            private CBPreferences b = CBPreferences.getInstance();

            @Override // com.chartboost.sdk.b.a
            public void a(com.chartboost.sdk.Model.a aVar) {
            }

            @Override // com.chartboost.sdk.b.a
            public void b(com.chartboost.sdk.Model.a aVar) {
            }

            @Override // com.chartboost.sdk.b.a
            public void c(com.chartboost.sdk.Model.a aVar) {
            }

            @Override // com.chartboost.sdk.b.a
            public void d(com.chartboost.sdk.Model.a aVar) {
            }

            @Override // com.chartboost.sdk.b.a
            public void a(com.chartboost.sdk.Model.a aVar, CBError.CBImpressionError cBImpressionError) {
            }

            @Override // com.chartboost.sdk.b.a
            public void e(com.chartboost.sdk.Model.a aVar) {
            }

            @Override // com.chartboost.sdk.b.a
            public boolean f(com.chartboost.sdk.Model.a aVar) {
                return true;
            }

            @Override // com.chartboost.sdk.b.a
            public boolean h(com.chartboost.sdk.Model.a aVar) {
                return true;
            }

            @Override // com.chartboost.sdk.b.a
            public boolean g(com.chartboost.sdk.Model.a aVar) {
                return false;
            }

            @Override // com.chartboost.sdk.b.a
            public boolean i(com.chartboost.sdk.Model.a aVar) {
                if (this.b.getDelegate() != null) {
                    return this.b.getDelegate().shouldRequestInterstitialsInFirstSession();
                }
                return true;
            }
        };
    }
}
