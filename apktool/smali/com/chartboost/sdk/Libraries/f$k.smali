.class public Lcom/chartboost/sdk/Libraries/f$k;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Libraries/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "k"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lcom/chartboost/sdk/Libraries/f$a;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/f$a;)V
    .locals 0

    .prologue
    .line 375
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 376
    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/f$k;->a:Ljava/lang/String;

    .line 377
    iput-object p2, p0, Lcom/chartboost/sdk/Libraries/f$k;->b:Lcom/chartboost/sdk/Libraries/f$a;

    .line 378
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Libraries/f$k;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 372
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/f$k;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/Libraries/f$k;)Lcom/chartboost/sdk/Libraries/f$a;
    .locals 1

    .prologue
    .line 372
    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/f$k;->b:Lcom/chartboost/sdk/Libraries/f$a;

    return-object v0
.end method
