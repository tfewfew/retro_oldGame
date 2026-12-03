.class Lcom/chartboost/sdk/Libraries/f$p;
.super Lcom/chartboost/sdk/Libraries/f$a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Libraries/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "p"
.end annotation


# instance fields
.field protected a:Ljava/lang/String;

.field private b:[Lcom/chartboost/sdk/Libraries/f$a;


# direct methods
.method public constructor <init>([Lcom/chartboost/sdk/Libraries/f$a;)V
    .locals 1

    .prologue
    .line 306
    invoke-direct {p0}, Lcom/chartboost/sdk/Libraries/f$a;-><init>()V

    .line 305
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Libraries/f$p;->a:Ljava/lang/String;

    .line 307
    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/f$p;->b:[Lcom/chartboost/sdk/Libraries/f$a;

    .line 308
    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 3

    .prologue
    .line 319
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/f$p;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/f$p;->a:Ljava/lang/String;

    .line 330
    :goto_0
    return-object v0

    .line 321
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 322
    const-string v0, "object must match ALL of the following: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    const/4 v0, 0x0

    :goto_1
    iget-object v2, p0, Lcom/chartboost/sdk/Libraries/f$p;->b:[Lcom/chartboost/sdk/Libraries/f$a;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    .line 324
    const-string v2, "<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 325
    iget-object v2, p0, Lcom/chartboost/sdk/Libraries/f$p;->b:[Lcom/chartboost/sdk/Libraries/f$a;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/f$a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    const-string v2, ">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    iget-object v2, p0, Lcom/chartboost/sdk/Libraries/f$p;->b:[Lcom/chartboost/sdk/Libraries/f$a;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_1

    .line 328
    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 330
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public a(Ljava/lang/Object;)Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 310
    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/chartboost/sdk/Libraries/f$p;->b:[Lcom/chartboost/sdk/Libraries/f$a;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    .line 311
    iget-object v2, p0, Lcom/chartboost/sdk/Libraries/f$p;->b:[Lcom/chartboost/sdk/Libraries/f$a;

    aget-object v2, v2, v0

    invoke-virtual {v2, p1}, Lcom/chartboost/sdk/Libraries/f$a;->a(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 312
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "object failed to match: <"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chartboost/sdk/Libraries/f$p;->b:[Lcom/chartboost/sdk/Libraries/f$a;

    aget-object v0, v3, v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f$a;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ">"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/Libraries/f$p;->a:Ljava/lang/String;

    .line 316
    :goto_1
    return v1

    .line 310
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 316
    :cond_1
    const/4 v1, 0x1

    goto :goto_1
.end method
