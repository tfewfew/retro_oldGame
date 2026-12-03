.class final Lcom/chartboost/sdk/impl/et$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/eh;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/et;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "a"
.end annotation


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/dr;

.field private final b:Z

.field private final c:Lcom/chartboost/sdk/impl/ep;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/dr;Z)V
    .locals 2

    .prologue
    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput-object p1, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    .line 118
    new-instance v0, Lcom/chartboost/sdk/impl/ep;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/ep;-><init>(Lcom/chartboost/sdk/impl/dr;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->c:Lcom/chartboost/sdk/impl/ep;

    .line 119
    iput-boolean p2, p0, Lcom/chartboost/sdk/impl/et$a;->b:Z

    .line 120
    return-void
.end method

.method private static varargs a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 284
    new-instance v0, Ljava/io/IOException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private a(Lcom/chartboost/sdk/impl/eh$a;II)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const v6, 0x7fffffff

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 197
    iget-object v2, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v2}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v2

    .line 198
    iget-object v3, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v3}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v4

    .line 199
    iget-object v3, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v3}, Lcom/chartboost/sdk/impl/dr;->g()S

    move-result v5

    .line 200
    and-int v3, v2, v6

    .line 201
    and-int/2addr v4, v6

    .line 202
    const v2, 0xe000

    and-int/2addr v2, v5

    ushr-int/lit8 v5, v2, 0xd

    .line 204
    iget-object v2, p0, Lcom/chartboost/sdk/impl/et$a;->c:Lcom/chartboost/sdk/impl/ep;

    add-int/lit8 v6, p3, -0xa

    invoke-virtual {v2, v6}, Lcom/chartboost/sdk/impl/ep;->a(I)Ljava/util/List;

    move-result-object v6

    .line 206
    and-int/lit8 v2, p2, 0x1

    if-eqz v2, :cond_0

    move v2, v1

    .line 207
    :goto_0
    and-int/lit8 v7, p2, 0x2

    if-eqz v7, :cond_1

    .line 208
    :goto_1
    sget-object v7, Lcom/chartboost/sdk/impl/ek;->a:Lcom/chartboost/sdk/impl/ek;

    move-object v0, p1

    invoke-interface/range {v0 .. v7}, Lcom/chartboost/sdk/impl/eh$a;->a(ZZIIILjava/util/List;Lcom/chartboost/sdk/impl/ek;)V

    .line 210
    return-void

    :cond_0
    move v2, v0

    .line 206
    goto :goto_0

    :cond_1
    move v1, v0

    .line 207
    goto :goto_1
.end method

.method private b(Lcom/chartboost/sdk/impl/eh$a;II)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v4, -0x1

    .line 213
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v0

    .line 214
    const v2, 0x7fffffff

    and-int v3, v0, v2

    .line 215
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->c:Lcom/chartboost/sdk/impl/ep;

    add-int/lit8 v2, p3, -0x4

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ep;->a(I)Ljava/util/List;

    move-result-object v6

    .line 216
    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    .line 217
    :goto_0
    sget-object v7, Lcom/chartboost/sdk/impl/ek;->b:Lcom/chartboost/sdk/impl/ek;

    move-object v0, p1

    move v5, v4

    invoke-interface/range {v0 .. v7}, Lcom/chartboost/sdk/impl/eh$a;->a(ZZIIILjava/util/List;Lcom/chartboost/sdk/impl/ek;)V

    .line 218
    return-void

    :cond_0
    move v2, v1

    .line 216
    goto :goto_0
.end method

.method private c(Lcom/chartboost/sdk/impl/eh$a;II)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 221
    const/16 v0, 0x8

    if-eq p3, v0, :cond_0

    const-string v0, "TYPE_RST_STREAM length: %d != 8"

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/et$a;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 222
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    .line 223
    iget-object v1, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v1

    .line 224
    invoke-static {v1}, Lcom/chartboost/sdk/impl/eg;->a(I)Lcom/chartboost/sdk/impl/eg;

    move-result-object v2

    .line 225
    if-nez v2, :cond_1

    .line 226
    const-string v0, "TYPE_RST_STREAM unexpected error code: %d"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v3

    invoke-static {v0, v2}, Lcom/chartboost/sdk/impl/et$a;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 228
    :cond_1
    invoke-interface {p1, v0, v2}, Lcom/chartboost/sdk/impl/eh$a;->a(ILcom/chartboost/sdk/impl/eg;)V

    .line 229
    return-void
.end method

.method private d(Lcom/chartboost/sdk/impl/eh$a;II)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v4, -0x1

    .line 232
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v0

    .line 233
    const v2, 0x7fffffff

    and-int v3, v0, v2

    .line 234
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->c:Lcom/chartboost/sdk/impl/ep;

    add-int/lit8 v2, p3, -0x4

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/ep;->a(I)Ljava/util/List;

    move-result-object v6

    .line 235
    sget-object v7, Lcom/chartboost/sdk/impl/ek;->c:Lcom/chartboost/sdk/impl/ek;

    move-object v0, p1

    move v2, v1

    move v5, v4

    invoke-interface/range {v0 .. v7}, Lcom/chartboost/sdk/impl/eh$a;->a(ZZIIILjava/util/List;Lcom/chartboost/sdk/impl/ek;)V

    .line 236
    return-void
.end method

.method private e(Lcom/chartboost/sdk/impl/eh$a;II)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const v2, 0x7fffffff

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 239
    const/16 v0, 0x8

    if-eq p3, v0, :cond_0

    const-string v0, "TYPE_WINDOW_UPDATE length: %d != 8"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/et$a;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 240
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v0

    .line 241
    iget-object v1, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v1

    .line 242
    and-int/2addr v0, v2

    .line 243
    and-int/2addr v1, v2

    int-to-long v2, v1

    .line 244
    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-nez v1, :cond_1

    const-string v0, "windowSizeIncrement was 0"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/et$a;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 245
    :cond_1
    invoke-interface {p1, v0, v2, v3}, Lcom/chartboost/sdk/impl/eh$a;->a(IJ)V

    .line 246
    return-void
.end method

.method private f(Lcom/chartboost/sdk/impl/eh$a;II)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 249
    const/4 v2, 0x4

    if-eq p3, v2, :cond_0

    const-string v2, "TYPE_PING length: %d != 4"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    invoke-static {v2, v0}, Lcom/chartboost/sdk/impl/et$a;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 250
    :cond_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v2}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v3

    .line 251
    iget-boolean v4, p0, Lcom/chartboost/sdk/impl/et$a;->b:Z

    and-int/lit8 v2, v3, 0x1

    if-ne v2, v0, :cond_1

    move v2, v0

    :goto_0
    if-ne v4, v2, :cond_2

    .line 252
    :goto_1
    invoke-interface {p1, v0, v3, v1}, Lcom/chartboost/sdk/impl/eh$a;->a(ZII)V

    .line 253
    return-void

    :cond_1
    move v2, v1

    .line 251
    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1
.end method

.method private g(Lcom/chartboost/sdk/impl/eh$a;II)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 256
    const/16 v0, 0x8

    if-eq p3, v0, :cond_0

    const-string v0, "TYPE_GOAWAY length: %d != 8"

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/et$a;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    .line 258
    iget-object v1, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v1

    .line 259
    invoke-static {v1}, Lcom/chartboost/sdk/impl/eg;->c(I)Lcom/chartboost/sdk/impl/eg;

    move-result-object v2

    .line 260
    if-nez v2, :cond_1

    .line 261
    const-string v0, "TYPE_GOAWAY unexpected error code: %d"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v3

    invoke-static {v0, v2}, Lcom/chartboost/sdk/impl/et$a;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 263
    :cond_1
    sget-object v1, Lcom/chartboost/sdk/impl/ds;->a:Lcom/chartboost/sdk/impl/ds;

    invoke-interface {p1, v0, v2, v1}, Lcom/chartboost/sdk/impl/eh$a;->a(ILcom/chartboost/sdk/impl/eg;Lcom/chartboost/sdk/impl/ds;)V

    .line 264
    return-void
.end method

.method private h(Lcom/chartboost/sdk/impl/eh$a;II)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 267
    iget-object v2, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v2}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v3

    .line 268
    mul-int/lit8 v2, v3, 0x8

    add-int/lit8 v2, v2, 0x4

    if-eq p3, v2, :cond_0

    .line 269
    const-string v2, "TYPE_SETTINGS length: %d != 4 + 8 * %d"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v0

    invoke-static {v2, v4}, Lcom/chartboost/sdk/impl/et$a;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 271
    :cond_0
    new-instance v4, Lcom/chartboost/sdk/impl/es;

    invoke-direct {v4}, Lcom/chartboost/sdk/impl/es;-><init>()V

    move v2, v1

    .line 272
    :goto_0
    if-ge v2, v3, :cond_1

    .line 273
    iget-object v5, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v5}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v5

    .line 274
    iget-object v6, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v6}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v6

    .line 275
    const/high16 v7, -0x1000000

    and-int/2addr v7, v5

    ushr-int/lit8 v7, v7, 0x18

    .line 276
    const v8, 0xffffff

    and-int/2addr v5, v8

    .line 277
    invoke-virtual {v4, v5, v7, v6}, Lcom/chartboost/sdk/impl/es;->a(III)Lcom/chartboost/sdk/impl/es;

    .line 272
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 279
    :cond_1
    and-int/lit8 v2, p2, 0x1

    if-eqz v2, :cond_2

    .line 280
    :goto_1
    invoke-interface {p1, v0, v4}, Lcom/chartboost/sdk/impl/eh$a;->a(ZLcom/chartboost/sdk/impl/es;)V

    .line 281
    return-void

    :cond_2
    move v0, v1

    .line 279
    goto :goto_1
.end method


# virtual methods
.method public a()V
    .locals 0

    .prologue
    .line 123
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/eh$a;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 133
    :try_start_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v2}, Lcom/chartboost/sdk/impl/dr;->i()I

    move-result v3

    .line 134
    iget-object v2, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v2}, Lcom/chartboost/sdk/impl/dr;->i()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v4

    .line 139
    const/high16 v2, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    move v2, v1

    .line 140
    :goto_0
    const/high16 v5, -0x1000000

    and-int/2addr v5, v4

    ushr-int/lit8 v5, v5, 0x18

    .line 141
    const v6, 0xffffff

    and-int/2addr v4, v6

    .line 143
    if-eqz v2, :cond_2

    .line 144
    const/high16 v0, 0x7fff0000

    and-int/2addr v0, v3

    ushr-int/lit8 v0, v0, 0x10

    .line 145
    const v2, 0xffff

    and-int/2addr v2, v3

    .line 147
    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    .line 148
    new-instance v1, Ljava/net/ProtocolException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "version != 3: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 135
    :catch_0
    move-exception v1

    move v1, v0

    .line 192
    :goto_1
    return v1

    :cond_0
    move v2, v0

    .line 139
    goto :goto_0

    .line 151
    :cond_1
    packed-switch v2, :pswitch_data_0

    .line 185
    :pswitch_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    int-to-long v2, v4

    invoke-interface {v0, v2, v3}, Lcom/chartboost/sdk/impl/dr;->b(J)V

    goto :goto_1

    .line 153
    :pswitch_1
    invoke-direct {p0, p1, v5, v4}, Lcom/chartboost/sdk/impl/et$a;->a(Lcom/chartboost/sdk/impl/eh$a;II)V

    goto :goto_1

    .line 157
    :pswitch_2
    invoke-direct {p0, p1, v5, v4}, Lcom/chartboost/sdk/impl/et$a;->b(Lcom/chartboost/sdk/impl/eh$a;II)V

    goto :goto_1

    .line 161
    :pswitch_3
    invoke-direct {p0, p1, v5, v4}, Lcom/chartboost/sdk/impl/et$a;->c(Lcom/chartboost/sdk/impl/eh$a;II)V

    goto :goto_1

    .line 165
    :pswitch_4
    invoke-direct {p0, p1, v5, v4}, Lcom/chartboost/sdk/impl/et$a;->h(Lcom/chartboost/sdk/impl/eh$a;II)V

    goto :goto_1

    .line 169
    :pswitch_5
    invoke-direct {p0, p1, v5, v4}, Lcom/chartboost/sdk/impl/et$a;->f(Lcom/chartboost/sdk/impl/eh$a;II)V

    goto :goto_1

    .line 173
    :pswitch_6
    invoke-direct {p0, p1, v5, v4}, Lcom/chartboost/sdk/impl/et$a;->g(Lcom/chartboost/sdk/impl/eh$a;II)V

    goto :goto_1

    .line 177
    :pswitch_7
    invoke-direct {p0, p1, v5, v4}, Lcom/chartboost/sdk/impl/et$a;->d(Lcom/chartboost/sdk/impl/eh$a;II)V

    goto :goto_1

    .line 181
    :pswitch_8
    invoke-direct {p0, p1, v5, v4}, Lcom/chartboost/sdk/impl/et$a;->e(Lcom/chartboost/sdk/impl/eh$a;II)V

    goto :goto_1

    .line 189
    :cond_2
    const v2, 0x7fffffff

    and-int/2addr v2, v3

    .line 190
    and-int/lit8 v3, v5, 0x1

    if-eqz v3, :cond_3

    move v0, v1

    .line 191
    :cond_3
    iget-object v3, p0, Lcom/chartboost/sdk/impl/et$a;->a:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {p1, v0, v2, v3, v4}, Lcom/chartboost/sdk/impl/eh$a;->a(ZILcom/chartboost/sdk/impl/dr;I)V

    goto :goto_1

    .line 151
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 288
    iget-object v0, p0, Lcom/chartboost/sdk/impl/et$a;->c:Lcom/chartboost/sdk/impl/ep;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ep;->a()V

    .line 289
    return-void
.end method
