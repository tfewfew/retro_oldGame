.class Lcom/chartboost/sdk/impl/bl$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/bl;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bl;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bl;)V
    .locals 0

    .prologue
    .line 67
    iput-object p1, p0, Lcom/chartboost/sdk/impl/bl$1;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "view"    # Landroid/view/View;
    .param p2, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v3, 0x0

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$1;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    .line 72
    if-eqz v1, :cond_0

    .line 73
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$1;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 76
    invoke-virtual {v1}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    :cond_0
    :goto_0
    return v3

    .line 78
    :catch_0
    move-exception v0

    goto :goto_0
.end method
