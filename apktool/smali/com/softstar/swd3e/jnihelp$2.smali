.class Lcom/softstar/swd3e/jnihelp$2;
.super Ljava/lang/Object;
.source "jnihelp.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/softstar/swd3e/jnihelp;->OpenGameOptionMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "indexSelected"    # I

    .prologue
    .line 416
    invoke-static {p2}, Lcom/softstar/swd3e/jnihelp;->access$0(I)V

    .line 418
    return-void
.end method
