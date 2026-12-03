.class Lcom/chartboost/sdk/c$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/c;->a(Lcom/chartboost/sdk/Model/a;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/chartboost/sdk/Model/a;

.field final synthetic c:Lcom/chartboost/sdk/c;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/c;ZLcom/chartboost/sdk/Model/a;)V
    .locals 0

    .prologue
    .line 131
    iput-object p1, p0, Lcom/chartboost/sdk/c$2;->c:Lcom/chartboost/sdk/c;

    iput-boolean p2, p0, Lcom/chartboost/sdk/c$2;->a:Z

    iput-object p3, p0, Lcom/chartboost/sdk/c$2;->b:Lcom/chartboost/sdk/Model/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 133
    iget-boolean v0, p0, Lcom/chartboost/sdk/c$2;->a:Z

    if-nez v0, :cond_0

    .line 134
    iget-object v0, p0, Lcom/chartboost/sdk/c$2;->c:Lcom/chartboost/sdk/c;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chartboost/sdk/c;->a:Z

    .line 136
    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/c$2;->b:Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->e:Lcom/chartboost/sdk/Model/a$b;

    iput-object v1, v0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$b;

    .line 138
    sget-object v0, Lcom/chartboost/sdk/impl/be$b;->a:Lcom/chartboost/sdk/impl/be$b;

    .line 139
    iget-object v1, p0, Lcom/chartboost/sdk/c$2;->b:Lcom/chartboost/sdk/Model/a;

    iget-object v1, v1, Lcom/chartboost/sdk/Model/a;->d:Lcom/chartboost/sdk/Model/a$c;

    sget-object v2, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    if-ne v1, v2, :cond_1

    .line 140
    sget-object v0, Lcom/chartboost/sdk/impl/be$b;->c:Lcom/chartboost/sdk/impl/be$b;

    .line 141
    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/c$2;->b:Lcom/chartboost/sdk/Model/a;

    iget-object v1, v1, Lcom/chartboost/sdk/Model/a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "animation"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/chartboost/sdk/impl/be$b;->a(I)Lcom/chartboost/sdk/impl/be$b;

    move-result-object v1

    .line 142
    if-eqz v1, :cond_2

    move-object v0, v1

    .line 144
    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/c$2;->c:Lcom/chartboost/sdk/c;

    invoke-static {v1}, Lcom/chartboost/sdk/c;->a(Lcom/chartboost/sdk/c;)Lcom/chartboost/sdk/CBPreferences;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/CBPreferences;->getAnimationsOff()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 145
    sget-object v0, Lcom/chartboost/sdk/impl/be$b;->g:Lcom/chartboost/sdk/impl/be$b;

    .line 147
    :cond_3
    iget-object v1, p0, Lcom/chartboost/sdk/c$2;->b:Lcom/chartboost/sdk/Model/a;

    new-instance v2, Lcom/chartboost/sdk/c$2$1;

    invoke-direct {v2, p0}, Lcom/chartboost/sdk/c$2$1;-><init>(Lcom/chartboost/sdk/c$2;)V

    invoke-static {v0, v1, v2}, Lcom/chartboost/sdk/impl/be;->b(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;)V

    .line 163
    return-void
.end method
