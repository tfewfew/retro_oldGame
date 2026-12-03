.class Lcom/softstar/swd3e/SDLMain;
.super Ljava/lang/Object;
.source "SDLActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 1511
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 1515
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    invoke-virtual {v0}, Lcom/softstar/swd3e/SDLActivity;->getArguments()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/softstar/swd3e/SDLActivity;->nativeInit(Ljava/lang/Object;)I

    .line 1518
    return-void
.end method
