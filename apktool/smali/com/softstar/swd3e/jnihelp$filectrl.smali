.class public Lcom/softstar/swd3e/jnihelp$filectrl;
.super Ljava/lang/Object;
.source "jnihelp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softstar/swd3e/jnihelp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "filectrl"
.end annotation


# instance fields
.field public file:Landroid/content/res/AssetFileDescriptor;

.field final synthetic this$0:Lcom/softstar/swd3e/jnihelp;


# direct methods
.method public constructor <init>(Lcom/softstar/swd3e/jnihelp;)V
    .locals 0

    .prologue
    .line 57
    iput-object p1, p0, Lcom/softstar/swd3e/jnihelp$filectrl;->this$0:Lcom/softstar/swd3e/jnihelp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
