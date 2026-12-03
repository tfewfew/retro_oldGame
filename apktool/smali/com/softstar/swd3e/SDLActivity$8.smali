.class Lcom/softstar/swd3e/SDLActivity$8;
.super Ljava/lang/Object;
.source "SDLActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/SDLActivity;->messageboxShowMessageBox(ILjava/lang/String;Ljava/lang/String;[I[I[Ljava/lang/String;[I)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/softstar/swd3e/SDLActivity;

.field private final synthetic val$args:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Lcom/softstar/swd3e/SDLActivity;Landroid/os/Bundle;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/softstar/swd3e/SDLActivity$8;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iput-object p2, p0, Lcom/softstar/swd3e/SDLActivity$8;->val$args:Landroid/os/Bundle;

    .line 1350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 1353
    iget-object v0, p0, Lcom/softstar/swd3e/SDLActivity$8;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iget-object v1, p0, Lcom/softstar/swd3e/SDLActivity$8;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iget v2, v1, Lcom/softstar/swd3e/SDLActivity;->dialogs:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v1, Lcom/softstar/swd3e/SDLActivity;->dialogs:I

    iget-object v1, p0, Lcom/softstar/swd3e/SDLActivity$8;->val$args:Landroid/os/Bundle;

    invoke-virtual {v0, v2, v1}, Lcom/softstar/swd3e/SDLActivity;->showDialog(ILandroid/os/Bundle;)Z

    .line 1354
    return-void
.end method
