.class Lcom/chartboost/sdk/impl/at$a$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/at$a;->a(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

.field final synthetic b:Lcom/chartboost/sdk/impl/at$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/at$a;Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;)V
    .locals 0

    .prologue
    .line 240
    iput-object p1, p0, Lcom/chartboost/sdk/impl/at$a$2;->b:Lcom/chartboost/sdk/impl/at$a;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/at$a$2;->a:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 242
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->b:Lcom/chartboost/sdk/impl/at$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at$a;->a(Lcom/chartboost/sdk/impl/at$a;)Lcom/chartboost/sdk/impl/bl;

    move-result-object v0

    if-nez v0, :cond_1

    .line 252
    :cond_0
    :goto_0
    return-void

    .line 244
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->b:Lcom/chartboost/sdk/impl/at$a;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/at$a;->a(Lcom/chartboost/sdk/impl/at$a;Z)Z

    .line 245
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->b:Lcom/chartboost/sdk/impl/at$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/at$a;->requestLayout()V

    .line 246
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->b:Lcom/chartboost/sdk/impl/at$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at$a;->a(Lcom/chartboost/sdk/impl/at$a;)Lcom/chartboost/sdk/impl/bl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->a()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->requestLayout()V

    .line 247
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->b:Lcom/chartboost/sdk/impl/at$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at$a;->a(Lcom/chartboost/sdk/impl/at$a;)Lcom/chartboost/sdk/impl/bl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->b()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 248
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->b:Lcom/chartboost/sdk/impl/at$a;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/at$a;->b(Lcom/chartboost/sdk/impl/at$a;Z)Z

    .line 250
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->a:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_180:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->a:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    sget-object v1, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ANGLE_90:Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    if-ne v0, v1, :cond_0

    .line 251
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/at$a$2;->b:Lcom/chartboost/sdk/impl/at$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/at$a;->a(Lcom/chartboost/sdk/impl/at$a;)Lcom/chartboost/sdk/impl/bl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bl;->c()V

    goto :goto_0
.end method
