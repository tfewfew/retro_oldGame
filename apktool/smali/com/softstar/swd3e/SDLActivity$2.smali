.class Lcom/softstar/swd3e/SDLActivity$2;
.super Ljava/lang/Object;
.source "SDLActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/SDLActivity;->onCreate(Landroid/os/Bundle;)V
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
    iput-object p1, p0, Lcom/softstar/swd3e/SDLActivity$2;->this$0:Lcom/softstar/swd3e/SDLActivity;

    .line 516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .prologue
    .line 520
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    invoke-virtual {v0}, Lcom/softstar/swd3e/SDLActivity;->finish()V

    .line 521
    return-void
.end method
