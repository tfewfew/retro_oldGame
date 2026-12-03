.class Lcom/softstar/swd3e/SDLActivity$7;
.super Ljava/lang/Object;
.source "SDLActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/SDLActivity;->getSystemServiceFromUiThread(Ljava/lang/String;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/softstar/swd3e/SDLActivity;

.field private final synthetic val$lock:Ljava/lang/Object;

.field private final synthetic val$name:Ljava/lang/String;

.field private final synthetic val$results:[Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/softstar/swd3e/SDLActivity;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/softstar/swd3e/SDLActivity$7;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iput-object p2, p0, Lcom/softstar/swd3e/SDLActivity$7;->val$lock:Ljava/lang/Object;

    iput-object p3, p0, Lcom/softstar/swd3e/SDLActivity$7;->val$results:[Ljava/lang/Object;

    iput-object p4, p0, Lcom/softstar/swd3e/SDLActivity$7;->val$name:Ljava/lang/String;

    .line 1055
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 1058
    iget-object v1, p0, Lcom/softstar/swd3e/SDLActivity$7;->val$lock:Ljava/lang/Object;

    monitor-enter v1

    .line 1059
    :try_start_0
    iget-object v0, p0, Lcom/softstar/swd3e/SDLActivity$7;->val$results:[Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/softstar/swd3e/SDLActivity$7;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iget-object v4, p0, Lcom/softstar/swd3e/SDLActivity$7;->val$name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/softstar/swd3e/SDLActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v0, v2

    .line 1060
    iget-object v0, p0, Lcom/softstar/swd3e/SDLActivity$7;->val$results:[Ljava/lang/Object;

    const/4 v2, 0x1

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v3, v0, v2

    .line 1061
    iget-object v0, p0, Lcom/softstar/swd3e/SDLActivity$7;->val$lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 1058
    monitor-exit v1

    .line 1063
    return-void

    .line 1058
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
