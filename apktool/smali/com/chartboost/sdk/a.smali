.class public final Lcom/chartboost/sdk/a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/a$5;
    }
.end annotation


# static fields
.field private static final b:Ljava/lang/String;

.field private static c:Lcom/chartboost/sdk/a;


# instance fields
.field public a:Lcom/chartboost/sdk/Model/a$a;

.field private d:Lcom/chartboost/sdk/impl/ba;

.field private e:Lcom/chartboost/sdk/Chartboost;

.field private f:Lcom/chartboost/sdk/CBPreferences;

.field private g:Lcom/chartboost/sdk/impl/ba$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 29
    const-class v0, Lcom/chartboost/sdk/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/a;->b:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    new-instance v0, Lcom/chartboost/sdk/a$3;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/a$3;-><init>(Lcom/chartboost/sdk/a;)V

    iput-object v0, p0, Lcom/chartboost/sdk/a;->a:Lcom/chartboost/sdk/Model/a$a;

    .line 274
    new-instance v0, Lcom/chartboost/sdk/a$4;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/a$4;-><init>(Lcom/chartboost/sdk/a;)V

    iput-object v0, p0, Lcom/chartboost/sdk/a;->g:Lcom/chartboost/sdk/impl/ba$a;

    .line 43
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    .line 44
    iget-object v0, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getPreferences()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/a;->f:Lcom/chartboost/sdk/CBPreferences;

    .line 45
    iget-object v0, p0, Lcom/chartboost/sdk/a;->g:Lcom/chartboost/sdk/impl/ba$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/ba$a;)Lcom/chartboost/sdk/impl/ba;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/a;->d:Lcom/chartboost/sdk/impl/ba;

    .line 46
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/Chartboost;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    return-object v0
.end method

.method public static a()Lcom/chartboost/sdk/a;
    .locals 1

    .prologue
    .line 53
    sget-object v0, Lcom/chartboost/sdk/a;->c:Lcom/chartboost/sdk/a;

    if-nez v0, :cond_0

    .line 54
    new-instance v0, Lcom/chartboost/sdk/a;

    invoke-direct {v0}, Lcom/chartboost/sdk/a;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/a;->c:Lcom/chartboost/sdk/a;

    .line 56
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/a;->c:Lcom/chartboost/sdk/a;

    return-object v0
.end method

.method private final a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 64
    new-instance v0, Lcom/chartboost/sdk/a$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/chartboost/sdk/a$1;-><init>(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V

    .line 71
    iget-object v1, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v1

    .line 72
    if-eqz v1, :cond_0

    iget-boolean v1, v1, Lcom/chartboost/sdk/c;->a:Z

    if-eqz v1, :cond_0

    .line 73
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Model/a;->a(Ljava/lang/Runnable;)V

    .line 78
    :goto_0
    return-void

    .line 76
    :cond_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0
.end method

.method static synthetic a(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/impl/ba;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/a;->d:Lcom/chartboost/sdk/impl/ba;

    return-object v0
.end method

.method private final b(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 88
    new-instance v0, Lcom/chartboost/sdk/a$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/chartboost/sdk/a$2;-><init>(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V

    .line 106
    iget-object v1, p0, Lcom/chartboost/sdk/a;->f:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v1}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/a;->f:Lcom/chartboost/sdk/CBPreferences;

    invoke-virtual {v1}, Lcom/chartboost/sdk/CBPreferences;->getDelegate()Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/chartboost/sdk/ChartboostDelegate;->shouldPauseClickForConfirmation(Lcom/chartboost/sdk/Chartboost$CBAgeGateConfirmation;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 107
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/a;->a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V

    .line 115
    :cond_1
    :goto_0
    return-void

    .line 111
    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v0

    .line 112
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/c;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 113
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/c;->a(Z)V

    goto :goto_0
.end method

.method static synthetic b(Lcom/chartboost/sdk/a;Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/a;->b(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/impl/ba$a;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/a;->g:Lcom/chartboost/sdk/impl/ba$a;

    return-object v0
.end method

.method static synthetic d(Lcom/chartboost/sdk/a;)Lcom/chartboost/sdk/CBPreferences;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/chartboost/sdk/a;->f:Lcom/chartboost/sdk/CBPreferences;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/app/Activity;Lcom/chartboost/sdk/Model/a;)V
    .locals 4

    .prologue
    .line 324
    .line 325
    if-eqz p2, :cond_0

    .line 326
    sget-object v0, Lcom/chartboost/sdk/a$5;->a:[I

    iget-object v1, p2, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a$b;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 350
    :cond_0
    :goto_0
    return-void

    .line 328
    :pswitch_0
    iget-boolean v0, p2, Lcom/chartboost/sdk/Model/a;->j:Z

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0, p2}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    .line 334
    :pswitch_1
    iget-object v0, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0, p2}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    .line 337
    :pswitch_2
    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/a;->e()Z

    move-result v0

    if-nez v0, :cond_0

    .line 339
    iget-object v0, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v0

    .line 340
    if-eqz v0, :cond_0

    .line 341
    sget-object v1, Lcom/chartboost/sdk/a;->b:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error onActivityStart "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p2, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    invoke-virtual {v3}, Lcom/chartboost/sdk/Model/a$b;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 342
    invoke-virtual {v0, p2}, Lcom/chartboost/sdk/c;->c(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    .line 326
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method protected final b()Z
    .locals 2

    .prologue
    .line 302
    invoke-virtual {p0}, Lcom/chartboost/sdk/a;->c()Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    if-nez v0, :cond_0

    .line 303
    const/4 v0, 0x0

    .line 305
    :goto_0
    return v0

    .line 304
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/a;->a:Lcom/chartboost/sdk/Model/a$a;

    invoke-virtual {p0}, Lcom/chartboost/sdk/a;->c()Lcom/chartboost/sdk/Model/a;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/Model/a$a;->b(Lcom/chartboost/sdk/Model/a;)V

    .line 305
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected final c()Lcom/chartboost/sdk/Model/a;
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 314
    iget-object v1, p0, Lcom/chartboost/sdk/a;->e:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost;->a()Lcom/chartboost/sdk/c;

    move-result-object v1

    .line 315
    if-nez v1, :cond_0

    move-object v1, v0

    .line 316
    :goto_0
    if-nez v1, :cond_1

    :goto_1
    return-object v0

    .line 315
    :cond_0
    invoke-virtual {v1}, Lcom/chartboost/sdk/c;->c()Lcom/chartboost/sdk/impl/bn;

    move-result-object v1

    goto :goto_0

    .line 316
    :cond_1
    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bn;->h()Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    goto :goto_1
.end method
