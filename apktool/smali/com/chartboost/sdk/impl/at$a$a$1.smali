.class Lcom/chartboost/sdk/impl/at$a$a$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/at$a$a;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Libraries/e$a;

.field final synthetic b:I

.field final synthetic c:Lcom/chartboost/sdk/impl/at$a$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/at$a$a;Lcom/chartboost/sdk/Libraries/e$a;I)V
    .locals 0

    .prologue
    .line 308
    iput-object p1, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->c:Lcom/chartboost/sdk/impl/at$a$a;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->a:Lcom/chartboost/sdk/Libraries/e$a;

    iput p3, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 311
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "deep-link"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 312
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 313
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "link"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 314
    :cond_0
    const-string v1, "more-apps"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "location"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v4, "ad_id"

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->b:I

    invoke-static {v1, v2, v3, v4}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 315
    iget-object v1, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->c:Lcom/chartboost/sdk/impl/at$a$a;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/at$a$a;->a:Lcom/chartboost/sdk/impl/at$a;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/at$a;->c:Lcom/chartboost/sdk/impl/at;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/at$a$a$1;->a:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v1, v0, v2}, Lcom/chartboost/sdk/impl/at;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    .line 316
    return-void
.end method
