.class public final Lcom/chartboost/sdk/impl/dm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/do;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/dm$a;
    }
.end annotation


# instance fields
.field private final a:Lcom/chartboost/sdk/impl/da;

.field private final b:Lcom/chartboost/sdk/impl/eu;

.field private c:Lcom/chartboost/sdk/impl/ev;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/da;Lcom/chartboost/sdk/impl/eu;)V
    .locals 0

    .prologue
    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/chartboost/sdk/impl/dm;->a:Lcom/chartboost/sdk/impl/da;

    .line 56
    iput-object p2, p0, Lcom/chartboost/sdk/impl/dm;->b:Lcom/chartboost/sdk/impl/eu;

    .line 57
    return-void
.end method

.method public static a(Ljava/util/List;Lcom/chartboost/sdk/impl/cj;)Lcom/chartboost/sdk/impl/di$b;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;",
            "Lcom/chartboost/sdk/impl/cj;",
            ")",
            "Lcom/chartboost/sdk/impl/di$b;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 157
    const/4 v2, 0x0

    .line 158
    const-string v1, "HTTP/1.1"

    .line 160
    new-instance v6, Lcom/chartboost/sdk/impl/cw$a;

    invoke-direct {v6}, Lcom/chartboost/sdk/impl/cw$a;-><init>()V

    .line 161
    sget-object v0, Lcom/chartboost/sdk/impl/df;->e:Ljava/lang/String;

    iget-object v4, p1, Lcom/chartboost/sdk/impl/cj;->d:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/ds;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v0, v4}, Lcom/chartboost/sdk/impl/cw$a;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    move v5, v3

    .line 162
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_5

    .line 163
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ej;

    iget-object v7, v0, Lcom/chartboost/sdk/impl/ej;->h:Lcom/chartboost/sdk/impl/ds;

    .line 164
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ej;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ej;->i:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ds;->a()Ljava/lang/String;

    move-result-object v8

    move-object v0, v1

    move v1, v3

    .line 165
    :goto_1
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_4

    .line 166
    invoke-virtual {v8, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 167
    const/4 v9, -0x1

    if-ne v4, v9, :cond_0

    .line 168
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v4

    .line 170
    :cond_0
    invoke-virtual {v8, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 171
    sget-object v9, Lcom/chartboost/sdk/impl/ej;->a:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v7, v9}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 178
    :goto_2
    add-int/lit8 v2, v4, 0x1

    move v10, v2

    move-object v2, v1

    move v1, v10

    .line 179
    goto :goto_1

    .line 173
    :cond_1
    sget-object v9, Lcom/chartboost/sdk/impl/ej;->g:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v7, v9}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move-object v0, v1

    move-object v1, v2

    .line 174
    goto :goto_2

    .line 175
    :cond_2
    invoke-static {p1, v7}, Lcom/chartboost/sdk/impl/dm;->a(Lcom/chartboost/sdk/impl/cj;Lcom/chartboost/sdk/impl/ds;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 176
    invoke-virtual {v7}, Lcom/chartboost/sdk/impl/ds;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9, v1}, Lcom/chartboost/sdk/impl/cw$a;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/chartboost/sdk/impl/cw$a;

    :cond_3
    move-object v1, v2

    goto :goto_2

    .line 162
    :cond_4
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    move-object v1, v0

    goto :goto_0

    .line 181
    :cond_5
    if-nez v2, :cond_6

    new-instance v0, Ljava/net/ProtocolException;

    const-string v1, "Expected \':status\' header not present"

    invoke-direct {v0, v1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 182
    :cond_6
    if-nez v1, :cond_7

    new-instance v0, Ljava/net/ProtocolException;

    const-string v1, "Expected \':version\' header not present"

    invoke-direct {v0, v1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 184
    :cond_7
    new-instance v0, Lcom/chartboost/sdk/impl/di$b;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/di$b;-><init>()V

    new-instance v3, Lcom/chartboost/sdk/impl/dn;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/chartboost/sdk/impl/dn;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/dn;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    invoke-virtual {v6}, Lcom/chartboost/sdk/impl/cw$a;->a()Lcom/chartboost/sdk/impl/cw;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/di$b;->a(Lcom/chartboost/sdk/impl/cw;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    return-object v0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static a(Lcom/chartboost/sdk/impl/dg;Lcom/chartboost/sdk/impl/cj;Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/dg;",
            "Lcom/chartboost/sdk/impl/cj;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 97
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dg;->d()Lcom/chartboost/sdk/impl/cw;

    move-result-object v4

    .line 99
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/cw;->a()I

    move-result v0

    add-int/lit8 v0, v0, 0xa

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 100
    new-instance v0, Lcom/chartboost/sdk/impl/ej;

    sget-object v1, Lcom/chartboost/sdk/impl/ej;->b:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dg;->c()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/impl/ej;-><init>(Lcom/chartboost/sdk/impl/ds;Ljava/lang/String;)V

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    new-instance v0, Lcom/chartboost/sdk/impl/ej;

    sget-object v1, Lcom/chartboost/sdk/impl/ej;->c:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v3

    invoke-static {v3}, Lcom/chartboost/sdk/impl/dh;->a(Ljava/net/URL;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/impl/ej;-><init>(Lcom/chartboost/sdk/impl/ds;Ljava/lang/String;)V

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->a(Ljava/net/URL;)Ljava/lang/String;

    move-result-object v0

    .line 103
    sget-object v1, Lcom/chartboost/sdk/impl/cj;->b:Lcom/chartboost/sdk/impl/cj;

    if-ne v1, p1, :cond_1

    .line 104
    new-instance v1, Lcom/chartboost/sdk/impl/ej;

    sget-object v3, Lcom/chartboost/sdk/impl/ej;->g:Lcom/chartboost/sdk/impl/ds;

    invoke-direct {v1, v3, p2}, Lcom/chartboost/sdk/impl/ej;-><init>(Lcom/chartboost/sdk/impl/ds;Ljava/lang/String;)V

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    new-instance v1, Lcom/chartboost/sdk/impl/ej;

    sget-object v3, Lcom/chartboost/sdk/impl/ej;->f:Lcom/chartboost/sdk/impl/ds;

    invoke-direct {v1, v3, v0}, Lcom/chartboost/sdk/impl/ej;-><init>(Lcom/chartboost/sdk/impl/ds;Ljava/lang/String;)V

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    :goto_0
    new-instance v0, Lcom/chartboost/sdk/impl/ej;

    sget-object v1, Lcom/chartboost/sdk/impl/ej;->d:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/dg;->a()Ljava/net/URL;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/impl/ej;-><init>(Lcom/chartboost/sdk/impl/ds;Ljava/lang/String;)V

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    move v1, v2

    .line 114
    :goto_1
    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/cw;->a()I

    move-result v0

    if-ge v1, v0, :cond_6

    .line 116
    invoke-virtual {v4, v1}, Lcom/chartboost/sdk/impl/cw;->a(I)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ds;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ds;

    move-result-object v7

    .line 117
    invoke-virtual {v4, v1}, Lcom/chartboost/sdk/impl/cw;->b(I)Ljava/lang/String;

    move-result-object v8

    .line 120
    invoke-static {p1, v7}, Lcom/chartboost/sdk/impl/dm;->a(Lcom/chartboost/sdk/impl/cj;Lcom/chartboost/sdk/impl/ds;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 114
    :cond_0
    :goto_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    .line 106
    :cond_1
    sget-object v1, Lcom/chartboost/sdk/impl/cj;->a:Lcom/chartboost/sdk/impl/cj;

    if-ne v1, p1, :cond_2

    .line 107
    new-instance v1, Lcom/chartboost/sdk/impl/ej;

    sget-object v3, Lcom/chartboost/sdk/impl/ej;->e:Lcom/chartboost/sdk/impl/ds;

    invoke-direct {v1, v3, v0}, Lcom/chartboost/sdk/impl/ej;-><init>(Lcom/chartboost/sdk/impl/ds;Ljava/lang/String;)V

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 109
    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 123
    :cond_3
    sget-object v0, Lcom/chartboost/sdk/impl/ej;->b:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v7, v0}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ej;->c:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v7, v0}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ej;->d:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v7, v0}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ej;->e:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v7, v0}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ej;->f:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v7, v0}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ej;->g:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v7, v0}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 133
    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 134
    new-instance v0, Lcom/chartboost/sdk/impl/ej;

    invoke-direct {v0, v7, v8}, Lcom/chartboost/sdk/impl/ej;-><init>(Lcom/chartboost/sdk/impl/ds;Ljava/lang/String;)V

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    move v3, v2

    .line 139
    :goto_3
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_0

    .line 140
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ej;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ej;->h:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v0, v7}, Lcom/chartboost/sdk/impl/ds;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 141
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ej;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ej;->i:Lcom/chartboost/sdk/impl/ds;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ds;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Lcom/chartboost/sdk/impl/dm;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 142
    new-instance v8, Lcom/chartboost/sdk/impl/ej;

    invoke-direct {v8, v7, v0}, Lcom/chartboost/sdk/impl/ej;-><init>(Lcom/chartboost/sdk/impl/ds;Ljava/lang/String;)V

    invoke-interface {v5, v3, v8}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2

    .line 139
    :cond_5
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    .line 147
    :cond_6
    return-object v5
.end method

.method private static a(Lcom/chartboost/sdk/impl/cj;Lcom/chartboost/sdk/impl/ds;)Z
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 206
    const/4 v0, 0x0

    .line 207
    sget-object v2, Lcom/chartboost/sdk/impl/cj;->b:Lcom/chartboost/sdk/impl/cj;

    if-ne p0, v2, :cond_2

    .line 209
    const-string v2, "connection"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "host"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "keep-alive"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "proxy-connection"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "transfer-encoding"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    move v0, v1

    .line 231
    :cond_1
    :goto_0
    return v0

    .line 216
    :cond_2
    sget-object v2, Lcom/chartboost/sdk/impl/cj;->a:Lcom/chartboost/sdk/impl/cj;

    if-ne p0, v2, :cond_4

    .line 218
    const-string v2, "connection"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "host"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "keep-alive"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "proxy-connection"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "te"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "transfer-encoding"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "encoding"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "upgrade"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/ds;->b(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_3
    move v0, v1

    .line 226
    goto :goto_0

    .line 229
    :cond_4
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/dg;)Lcom/chartboost/sdk/impl/ed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 61
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/dm;->b(Lcom/chartboost/sdk/impl/dg;)V

    .line 62
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm;->c:Lcom/chartboost/sdk/impl/ev;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ev;->f()Lcom/chartboost/sdk/impl/ed;

    move-result-object v0

    return-object v0
.end method

.method public a(Ljava/net/CacheRequest;)Lcom/chartboost/sdk/impl/ee;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 194
    new-instance v0, Lcom/chartboost/sdk/impl/dm$a;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dm;->c:Lcom/chartboost/sdk/impl/ev;

    invoke-direct {v0, v1, p1}, Lcom/chartboost/sdk/impl/dm$a;-><init>(Lcom/chartboost/sdk/impl/ev;Ljava/net/CacheRequest;)V

    return-object v0
.end method

.method public a()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 83
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm;->c:Lcom/chartboost/sdk/impl/ev;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ev;->f()Lcom/chartboost/sdk/impl/ed;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/ed;->close()V

    .line 84
    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/dk;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 79
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public b()Lcom/chartboost/sdk/impl/di$b;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 87
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm;->c:Lcom/chartboost/sdk/impl/ev;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ev;->c()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dm;->b:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/eu;->a()Lcom/chartboost/sdk/impl/cj;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/dm;->a(Ljava/util/List;Lcom/chartboost/sdk/impl/cj;)Lcom/chartboost/sdk/impl/di$b;

    move-result-object v0

    return-object v0
.end method

.method public b(Lcom/chartboost/sdk/impl/dg;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 66
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm;->c:Lcom/chartboost/sdk/impl/ev;

    if-eqz v0, :cond_0

    .line 76
    :goto_0
    return-void

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->b()V

    .line 69
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->c()Z

    move-result v0

    .line 70
    const/4 v1, 0x1

    .line 71
    iget-object v2, p0, Lcom/chartboost/sdk/impl/dm;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/da;->k()Lcom/chartboost/sdk/impl/cd;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/cd;->k()I

    move-result v2

    invoke-static {v2}, Lcom/chartboost/sdk/impl/dh;->a(I)Ljava/lang/String;

    move-result-object v2

    .line 72
    iget-object v3, p0, Lcom/chartboost/sdk/impl/dm;->b:Lcom/chartboost/sdk/impl/eu;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/dm;->b:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/eu;->a()Lcom/chartboost/sdk/impl/cj;

    move-result-object v4

    invoke-static {p1, v4, v2}, Lcom/chartboost/sdk/impl/dm;->a(Lcom/chartboost/sdk/impl/dg;Lcom/chartboost/sdk/impl/cj;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v3, v2, v0, v1}, Lcom/chartboost/sdk/impl/eu;->a(Ljava/util/List;ZZ)Lcom/chartboost/sdk/impl/ev;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/dm;->c:Lcom/chartboost/sdk/impl/ev;

    .line 75
    iget-object v0, p0, Lcom/chartboost/sdk/impl/dm;->c:Lcom/chartboost/sdk/impl/ev;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/dm;->a:Lcom/chartboost/sdk/impl/da;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/da;->a:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ch;->b()I

    move-result v1

    int-to-long v2, v1

    invoke-virtual {v0, v2, v3}, Lcom/chartboost/sdk/impl/ev;->a(J)V

    goto :goto_0
.end method

.method public c()V
    .locals 0

    .prologue
    .line 198
    return-void
.end method

.method public d()Z
    .locals 1

    .prologue
    .line 201
    const/4 v0, 0x1

    return v0
.end method

.method public e()V
    .locals 0

    .prologue
    .line 191
    return-void
.end method
