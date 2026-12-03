.class public final Lcom/chartboost/sdk/impl/dv;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ee;


# instance fields
.field private a:I

.field private final b:Lcom/chartboost/sdk/impl/dr;

.field private final c:Ljava/util/zip/Inflater;

.field private final d:Lcom/chartboost/sdk/impl/dw;

.field private final e:Ljava/util/zip/CRC32;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/ee;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/dv;->a:I

    .line 53
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dv;->e:Ljava/util/zip/CRC32;

    .line 56
    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dv;->c:Ljava/util/zip/Inflater;

    .line 57
    invoke-static {p1}, Lcom/chartboost/sdk/impl/dy;->a(Lcom/chartboost/sdk/impl/ee;)Lcom/chartboost/sdk/impl/dr;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    .line 58
    new-instance v0, Lcom/chartboost/sdk/impl/dw;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dv;->c:Ljava/util/zip/Inflater;

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/dw;-><init>(Lcom/chartboost/sdk/impl/dr;Ljava/util/zip/Inflater;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dv;->d:Lcom/chartboost/sdk/impl/dw;

    .line 59
    return-void
.end method

.method private a()V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v10, 0x2

    const/4 v8, 0x0

    const-wide/16 v12, 0x1

    const-wide/16 v2, 0x0

    const/4 v7, 0x1

    .line 108
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    const-wide/16 v4, 0xa

    invoke-interface {v0, v4, v5}, Lcom/chartboost/sdk/impl/dr;->a(J)V

    .line 109
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v0

    const-wide/16 v4, 0x3

    invoke-virtual {v0, v4, v5}, Lcom/chartboost/sdk/impl/dx;->d(J)B

    move-result v9

    .line 110
    shr-int/lit8 v0, v9, 0x1

    and-int/lit8 v0, v0, 0x1

    if-ne v0, v7, :cond_9

    move v6, v7

    .line 111
    :goto_0
    if-eqz v6, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v1

    const-wide/16 v4, 0xa

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/dv;->a(Lcom/chartboost/sdk/impl/dx;JJ)V

    .line 113
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->g()S

    move-result v0

    .line 114
    const-string v1, "ID1ID2"

    const/16 v4, 0x1f8b

    invoke-direct {p0, v1, v4, v0}, Lcom/chartboost/sdk/impl/dv;->a(Ljava/lang/String;II)V

    .line 115
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    const-wide/16 v4, 0x8

    invoke-interface {v0, v4, v5}, Lcom/chartboost/sdk/impl/dr;->b(J)V

    .line 121
    shr-int/lit8 v0, v9, 0x2

    and-int/lit8 v0, v0, 0x1

    if-ne v0, v7, :cond_3

    .line 122
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0, v10, v11}, Lcom/chartboost/sdk/impl/dr;->a(J)V

    .line 123
    if-eqz v6, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v1

    move-object v0, p0

    move-wide v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/dv;->a(Lcom/chartboost/sdk/impl/dx;JJ)V

    .line 124
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dx;->h()I

    move-result v0

    const v1, 0xffff

    and-int v10, v0, v1

    .line 125
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    int-to-long v4, v10

    invoke-interface {v0, v4, v5}, Lcom/chartboost/sdk/impl/dr;->a(J)V

    .line 126
    if-eqz v6, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v1

    int-to-long v4, v10

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/dv;->a(Lcom/chartboost/sdk/impl/dx;JJ)V

    .line 127
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    int-to-long v4, v10

    invoke-interface {v0, v4, v5}, Lcom/chartboost/sdk/impl/dr;->b(J)V

    .line 134
    :cond_3
    shr-int/lit8 v0, v9, 0x3

    and-int/lit8 v0, v0, 0x1

    if-ne v0, v7, :cond_5

    .line 135
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0, v8}, Lcom/chartboost/sdk/impl/dr;->a(B)J

    move-result-wide v10

    .line 136
    if-eqz v6, :cond_4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v1

    add-long v4, v10, v12

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/dv;->a(Lcom/chartboost/sdk/impl/dx;JJ)V

    .line 137
    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    add-long v4, v10, v12

    invoke-interface {v0, v4, v5}, Lcom/chartboost/sdk/impl/dr;->b(J)V

    .line 144
    :cond_5
    shr-int/lit8 v0, v9, 0x4

    and-int/lit8 v0, v0, 0x1

    if-ne v0, v7, :cond_7

    .line 145
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0, v8}, Lcom/chartboost/sdk/impl/dr;->a(B)J

    move-result-wide v8

    .line 146
    if-eqz v6, :cond_6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/dr;->b()Lcom/chartboost/sdk/impl/dx;

    move-result-object v1

    add-long v4, v8, v12

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/dv;->a(Lcom/chartboost/sdk/impl/dx;JJ)V

    .line 147
    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    add-long v2, v8, v12

    invoke-interface {v0, v2, v3}, Lcom/chartboost/sdk/impl/dr;->b(J)V

    .line 154
    :cond_7
    if-eqz v6, :cond_8

    .line 155
    const-string v0, "FHCRC"

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/dr;->h()I

    move-result v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dv;->e:Ljava/util/zip/CRC32;

    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    long-to-int v2, v2

    int-to-short v2, v2

    invoke-direct {p0, v0, v1, v2}, Lcom/chartboost/sdk/impl/dv;->a(Ljava/lang/String;II)V

    .line 156
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->e:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 158
    :cond_8
    return-void

    :cond_9
    move v6, v8

    .line 110
    goto/16 :goto_0
.end method

.method private a(Lcom/chartboost/sdk/impl/dx;JJ)V
    .locals 10

    .prologue
    .line 180
    iget-object v0, p1, Lcom/chartboost/sdk/impl/dx;->a:Lcom/chartboost/sdk/impl/eb;

    move-object v2, v0

    move-wide v0, p4

    :goto_0
    const-wide/16 v4, 0x0

    cmp-long v3, v0, v4

    if-lez v3, :cond_1

    .line 181
    iget v3, v2, Lcom/chartboost/sdk/impl/eb;->c:I

    iget v4, v2, Lcom/chartboost/sdk/impl/eb;->b:I

    sub-int/2addr v3, v4

    .line 182
    int-to-long v4, v3

    cmp-long v4, p2, v4

    if-gez v4, :cond_0

    .line 183
    int-to-long v4, v3

    sub-long/2addr v4, p2

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    .line 184
    iget-object v5, p0, Lcom/chartboost/sdk/impl/dv;->e:Ljava/util/zip/CRC32;

    iget-object v6, v2, Lcom/chartboost/sdk/impl/eb;->a:[B

    iget v7, v2, Lcom/chartboost/sdk/impl/eb;->b:I

    int-to-long v8, v7

    add-long/2addr v8, p2

    long-to-int v7, v8

    invoke-virtual {v5, v6, v7, v4}, Ljava/util/zip/CRC32;->update([BII)V

    .line 185
    int-to-long v4, v4

    sub-long/2addr v0, v4

    .line 187
    :cond_0
    int-to-long v4, v3

    sub-long/2addr p2, v4

    .line 180
    iget-object v2, v2, Lcom/chartboost/sdk/impl/eb;->d:Lcom/chartboost/sdk/impl/eb;

    goto :goto_0

    .line 189
    :cond_1
    return-void
.end method

.method private a(Ljava/lang/String;II)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 192
    if-eq p3, p2, :cond_0

    .line 193
    new-instance v0, Ljava/io/IOException;

    const-string v1, "%s: actual 0x%08x != expected 0x%08x"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 196
    :cond_0
    return-void
.end method

.method private b()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 165
    const-string v0, "CRC"

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/dr;->j()I

    move-result v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dv;->e:Ljava/util/zip/CRC32;

    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-direct {p0, v0, v1, v2}, Lcom/chartboost/sdk/impl/dv;->a(Ljava/lang/String;II)V

    .line 166
    const-string v0, "ISIZE"

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/dr;->j()I

    move-result v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/dv;->c:Ljava/util/zip/Inflater;

    invoke-virtual {v2}, Ljava/util/zip/Inflater;->getTotalOut()I

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lcom/chartboost/sdk/impl/dv;->a(Ljava/lang/String;II)V

    .line 167
    return-void
.end method


# virtual methods
.method public b(Lcom/chartboost/sdk/impl/dx;J)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v0, -0x1

    const/4 v7, 0x2

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    .line 62
    cmp-long v2, p2, v4

    if-gez v2, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "byteCount < 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :cond_0
    cmp-long v2, p2, v4

    if-nez v2, :cond_1

    .line 98
    :goto_0
    return-wide v4

    .line 66
    :cond_1
    iget v2, p0, Lcom/chartboost/sdk/impl/dv;->a:I

    if-nez v2, :cond_2

    .line 67
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dv;->a()V

    .line 68
    iput v3, p0, Lcom/chartboost/sdk/impl/dv;->a:I

    .line 72
    :cond_2
    iget v2, p0, Lcom/chartboost/sdk/impl/dv;->a:I

    if-ne v2, v3, :cond_4

    .line 73
    iget-wide v2, p1, Lcom/chartboost/sdk/impl/dx;->b:J

    .line 74
    iget-object v4, p0, Lcom/chartboost/sdk/impl/dv;->d:Lcom/chartboost/sdk/impl/dw;

    invoke-virtual {v4, p1, p2, p3}, Lcom/chartboost/sdk/impl/dw;->b(Lcom/chartboost/sdk/impl/dx;J)J

    move-result-wide v4

    .line 75
    cmp-long v6, v4, v0

    if-eqz v6, :cond_3

    move-object v0, p0

    move-object v1, p1

    .line 76
    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/dv;->a(Lcom/chartboost/sdk/impl/dx;JJ)V

    goto :goto_0

    .line 79
    :cond_3
    iput v7, p0, Lcom/chartboost/sdk/impl/dv;->a:I

    .line 85
    :cond_4
    iget v2, p0, Lcom/chartboost/sdk/impl/dv;->a:I

    if-ne v2, v7, :cond_5

    .line 86
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/dv;->b()V

    .line 87
    const/4 v2, 0x3

    iput v2, p0, Lcom/chartboost/sdk/impl/dv;->a:I

    .line 93
    iget-object v2, p0, Lcom/chartboost/sdk/impl/dv;->b:Lcom/chartboost/sdk/impl/dr;

    invoke-interface {v2}, Lcom/chartboost/sdk/impl/dr;->e()Z

    move-result v2

    if-nez v2, :cond_5

    .line 94
    new-instance v0, Ljava/io/IOException;

    const-string v1, "gzip finished without exhausting source"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move-wide v4, v0

    .line 98
    goto :goto_0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 175
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dv;->d:Lcom/chartboost/sdk/impl/dw;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dw;->close()V

    .line 176
    return-void
.end method
