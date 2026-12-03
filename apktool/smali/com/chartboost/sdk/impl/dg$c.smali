.class Lcom/chartboost/sdk/impl/dg$c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/dg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/cw;)V
    .locals 4

    .prologue
    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cw;->a()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 139
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cw;->a(I)Ljava/lang/String;

    move-result-object v1

    .line 140
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cw;->b(I)Ljava/lang/String;

    move-result-object v2

    .line 141
    const-string v3, "User-Agent"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 142
    iput-object v2, p0, Lcom/chartboost/sdk/impl/dg$c;->a:Ljava/lang/String;

    .line 138
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 143
    :cond_1
    const-string v3, "Proxy-Authorization"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 144
    iput-object v2, p0, Lcom/chartboost/sdk/impl/dg$c;->b:Ljava/lang/String;

    goto :goto_1

    .line 147
    :cond_2
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/dg$c;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 133
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg$c;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/dg$c;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 133
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dg$c;->b:Ljava/lang/String;

    return-object v0
.end method
