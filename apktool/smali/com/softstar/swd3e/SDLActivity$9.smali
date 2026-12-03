.class Lcom/softstar/swd3e/SDLActivity$9;
.super Ljava/lang/Object;
.source "SDLActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/SDLActivity;->onCreateDialog(ILandroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/softstar/swd3e/SDLActivity;


# direct methods
.method constructor <init>(Lcom/softstar/swd3e/SDLActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/softstar/swd3e/SDLActivity$9;->this$0:Lcom/softstar/swd3e/SDLActivity;

    .line 1406
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "unused"    # Landroid/content/DialogInterface;

    .prologue
    .line 1409
    iget-object v0, p0, Lcom/softstar/swd3e/SDLActivity$9;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iget-object v1, v0, Lcom/softstar/swd3e/SDLActivity;->messageboxSelection:[I

    monitor-enter v1

    .line 1410
    :try_start_0
    iget-object v0, p0, Lcom/softstar/swd3e/SDLActivity$9;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iget-object v0, v0, Lcom/softstar/swd3e/SDLActivity;->messageboxSelection:[I

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 1409
    monitor-exit v1

    .line 1412
    return-void

    .line 1409
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
