.class public final Lcom/chartboost/sdk/impl/em;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/ew;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/em$a;,
        Lcom/chartboost/sdk/impl/em$c;,
        Lcom/chartboost/sdk/impl/em$b;
    }
.end annotation


# static fields
.field private static final a:Lcom/chartboost/sdk/impl/ds;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 38
    const-string v0, "PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n"

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ds;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ds;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/em;->a:Lcom/chartboost/sdk/impl/ds;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 498
    return-void
.end method

.method static synthetic a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 32
    invoke-static {p0, p1}, Lcom/chartboost/sdk/impl/em;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;

    move-result-object v0

    return-object v0
.end method

.method static synthetic b()Lcom/chartboost/sdk/impl/ds;
    .locals 1

    .prologue
    .line 32
    sget-object v0, Lcom/chartboost/sdk/impl/em;->a:Lcom/chartboost/sdk/impl/ds;

    return-object v0
.end method

.method static synthetic b(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;
    .locals 1

    .prologue
    .line 32
    invoke-static {p0, p1}, Lcom/chartboost/sdk/impl/em;->c(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    return-object v0
.end method

.method private static varargs c(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;
    .locals 2

    .prologue
    .line 486
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static varargs d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/IOException;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 490
    new-instance v0, Ljava/io/IOException;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public a()I
    .locals 1

    .prologue
    .line 68
    const/16 v0, 0x3fff

    return v0
.end method

.method public a(Lcom/chartboost/sdk/impl/dr;Z)Lcom/chartboost/sdk/impl/eh;
    .locals 2

    .prologue
    .line 60
    new-instance v0, Lcom/chartboost/sdk/impl/em$b;

    const/16 v1, 0x1000

    invoke-direct {v0, p1, v1, p2}, Lcom/chartboost/sdk/impl/em$b;-><init>(Lcom/chartboost/sdk/impl/dr;IZ)V

    return-object v0
.end method

.method public a(Lcom/chartboost/sdk/impl/dq;Z)Lcom/chartboost/sdk/impl/ei;
    .locals 1

    .prologue
    .line 64
    new-instance v0, Lcom/chartboost/sdk/impl/em$c;

    invoke-direct {v0, p1, p2}, Lcom/chartboost/sdk/impl/em$c;-><init>(Lcom/chartboost/sdk/impl/dq;Z)V

    return-object v0
.end method
