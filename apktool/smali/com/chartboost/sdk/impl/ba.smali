.class public final Lcom/chartboost/sdk/impl/ba;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ba$a;
    }
.end annotation


# static fields
.field private static c:Lcom/chartboost/sdk/impl/ba;


# instance fields
.field private a:Lcom/chartboost/sdk/impl/ba$a;

.field private b:Lcom/chartboost/sdk/Model/a;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/ba$a;)V
    .locals 0

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    .line 43
    return-void
.end method

.method public static a(Lcom/chartboost/sdk/impl/ba$a;)Lcom/chartboost/sdk/impl/ba;
    .locals 1

    .prologue
    .line 34
    sget-object v0, Lcom/chartboost/sdk/impl/ba;->c:Lcom/chartboost/sdk/impl/ba;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Lcom/chartboost/sdk/impl/ba;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ba;-><init>(Lcom/chartboost/sdk/impl/ba$a;)V

    sput-object v0, Lcom/chartboost/sdk/impl/ba;->c:Lcom/chartboost/sdk/impl/ba;

    .line 37
    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/ba;->c:Lcom/chartboost/sdk/impl/ba;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ba;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/ba;->a(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method private a(Ljava/lang/String;Landroid/content/Context;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 121
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/Model/a;

    iget-object v0, v0, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-eq v0, v1, :cond_0

    .line 122
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->g:Lcom/chartboost/sdk/Model/a$b;

    iput-object v1, v0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 128
    :cond_0
    if-nez p2, :cond_1

    .line 129
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 130
    :cond_1
    if-nez p2, :cond_3

    .line 131
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    if-eqz v0, :cond_2

    .line 132
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/Model/a;

    sget-object v2, Lcom/chartboost/sdk/Model/CBError$CBClickError;->NO_HOST_ACTIVITY:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    invoke-interface {v0, v1, v3, p1, v2}, Lcom/chartboost/sdk/impl/ba$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    .line 165
    :cond_2
    :goto_0
    return-void

    .line 137
    :cond_3
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 138
    instance-of v1, p2, Landroid/app/Activity;

    if-nez v1, :cond_4

    .line 139
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 140
    :cond_4
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 141
    invoke-virtual {p2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    if-eqz v0, :cond_2

    .line 164
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/Model/a;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, p1, v3}, Lcom/chartboost/sdk/impl/ba$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    goto :goto_0

    .line 142
    :catch_0
    move-exception v0

    .line 143
    const-string v0, "market://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 145
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://market.android.com/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 146
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 147
    instance-of v1, p2, Landroid/app/Activity;

    if-nez v1, :cond_6

    .line 148
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 149
    :cond_6
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 150
    invoke-virtual {p2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 151
    :catch_1
    move-exception v0

    .line 152
    const-string v1, "CBURLOpener"

    const-string v2, "Exception raised openeing an inavld playstore URL"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 153
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    if-eqz v0, :cond_2

    .line 154
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/Model/a;

    sget-object v2, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_UNRECOGNIZED:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    invoke-interface {v0, v1, v3, p1, v2}, Lcom/chartboost/sdk/impl/ba$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    goto :goto_0

    .line 158
    :cond_7
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    if-eqz v0, :cond_5

    .line 159
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/Model/a;

    sget-object v2, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_UNRECOGNIZED:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    invoke-interface {v0, v1, v3, p1, v2}, Lcom/chartboost/sdk/impl/ba$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    goto :goto_1
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 55
    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/Model/a;

    .line 58
    :try_start_0
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 66
    if-nez v0, :cond_1

    .line 67
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_INVALID:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    invoke-interface {v0, p1, v2, p2, v1}, Lcom/chartboost/sdk/impl/ba$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    .line 118
    :cond_0
    :goto_0
    return-void

    .line 59
    :catch_0
    move-exception v0

    .line 60
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ba$a;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_INVALID:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    invoke-interface {v0, p1, v2, p2, v1}, Lcom/chartboost/sdk/impl/ba$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V

    goto :goto_0

    .line 72
    :cond_1
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 73
    invoke-direct {p0, p2, p3}, Lcom/chartboost/sdk/impl/ba;->a(Ljava/lang/String;Landroid/content/Context;)V

    goto :goto_0

    .line 77
    :cond_2
    new-instance v0, Lcom/chartboost/sdk/impl/ba$1;

    invoke-direct {v0, p0, p2, p3}, Lcom/chartboost/sdk/impl/ba$1;-><init>(Lcom/chartboost/sdk/impl/ba;Ljava/lang/String;Landroid/app/Activity;)V

    .line 117
    invoke-static {}, Lcom/chartboost/sdk/impl/aw;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
