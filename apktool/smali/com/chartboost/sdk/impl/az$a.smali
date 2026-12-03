.class Lcom/chartboost/sdk/impl/az$a;
.super Lcom/chartboost/sdk/impl/y;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/az;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/az;

.field private final b:Lcom/chartboost/sdk/impl/ch;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/az;)V
    .locals 1

    .prologue
    .line 125
    new-instance v0, Lcom/chartboost/sdk/impl/ch;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/ch;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/impl/az$a;-><init>(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/ch;)V

    .line 126
    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/ch;)V
    .locals 2

    .prologue
    .line 128
    iput-object p1, p0, Lcom/chartboost/sdk/impl/az$a;->a:Lcom/chartboost/sdk/impl/az;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/y;-><init>()V

    .line 129
    if-nez p2, :cond_0

    .line 130
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Client must not be null."

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 132
    :cond_0
    iput-object p2, p0, Lcom/chartboost/sdk/impl/az$a;->b:Lcom/chartboost/sdk/impl/ch;

    .line 133
    return-void
.end method


# virtual methods
.method protected a(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 137
    iget-object v0, p0, Lcom/chartboost/sdk/impl/az$a;->b:Lcom/chartboost/sdk/impl/ch;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/ch;->a(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object v0

    return-object v0
.end method
