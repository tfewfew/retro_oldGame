.class final Lcom/chartboost/sdk/impl/en$b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/en;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation


# instance fields
.field private final a:[Lcom/chartboost/sdk/impl/en$b;

.field private final b:I

.field private final c:I


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    const/16 v0, 0x100

    new-array v0, v0, [Lcom/chartboost/sdk/impl/en$b;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/en$b;->a:[Lcom/chartboost/sdk/impl/en$b;

    .line 176
    iput v1, p0, Lcom/chartboost/sdk/impl/en$b;->b:I

    .line 177
    iput v1, p0, Lcom/chartboost/sdk/impl/en$b;->c:I

    .line 178
    return-void
.end method

.method constructor <init>(II)V
    .locals 1

    .prologue
    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/en$b;->a:[Lcom/chartboost/sdk/impl/en$b;

    .line 188
    iput p1, p0, Lcom/chartboost/sdk/impl/en$b;->b:I

    .line 189
    and-int/lit8 v0, p2, 0x7

    .line 190
    if-nez v0, :cond_0

    const/16 v0, 0x8

    :cond_0
    iput v0, p0, Lcom/chartboost/sdk/impl/en$b;->c:I

    .line 191
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/en$b;)[Lcom/chartboost/sdk/impl/en$b;
    .locals 1

    .prologue
    .line 162
    iget-object v0, p0, Lcom/chartboost/sdk/impl/en$b;->a:[Lcom/chartboost/sdk/impl/en$b;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/en$b;)I
    .locals 1

    .prologue
    .line 162
    iget v0, p0, Lcom/chartboost/sdk/impl/en$b;->b:I

    return v0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/en$b;)I
    .locals 1

    .prologue
    .line 162
    iget v0, p0, Lcom/chartboost/sdk/impl/en$b;->c:I

    return v0
.end method
