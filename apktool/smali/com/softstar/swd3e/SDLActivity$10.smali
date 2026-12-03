.class Lcom/softstar/swd3e/SDLActivity$10;
.super Ljava/lang/Object;
.source "SDLActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field private final synthetic val$dialog:Landroid/app/Dialog;

.field private final synthetic val$id:I


# direct methods
.method constructor <init>(Lcom/softstar/swd3e/SDLActivity;ILandroid/app/Dialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/softstar/swd3e/SDLActivity$10;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iput p2, p0, Lcom/softstar/swd3e/SDLActivity$10;->val$id:I

    iput-object p3, p0, Lcom/softstar/swd3e/SDLActivity$10;->val$dialog:Landroid/app/Dialog;

    .line 1438
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 1441
    iget-object v0, p0, Lcom/softstar/swd3e/SDLActivity$10;->this$0:Lcom/softstar/swd3e/SDLActivity;

    iget-object v0, v0, Lcom/softstar/swd3e/SDLActivity;->messageboxSelection:[I

    const/4 v1, 0x0

    iget v2, p0, Lcom/softstar/swd3e/SDLActivity$10;->val$id:I

    aput v2, v0, v1

    .line 1442
    iget-object v0, p0, Lcom/softstar/swd3e/SDLActivity$10;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1443
    return-void
.end method
