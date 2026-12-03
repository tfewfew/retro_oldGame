.class public Lcom/softstar/swd3e/SDLActivity$SDLCommandHandler;
.super Landroid/os/Handler;
.source "SDLActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/softstar/swd3e/SDLActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "SDLCommandHandler"
.end annotation


# direct methods
.method protected constructor <init>()V
    .locals 0

    .prologue
    .line 925
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/16 v4, 0x80

    .line 928
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 929
    .local v0, "context":Landroid/content/Context;
    if-nez v0, :cond_1

    .line 930
    const-string v3, "SDL"

    const-string v4, "error handling message, getContext() returned null"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 966
    .end local v0    # "context":Landroid/content/Context;
    :cond_0
    :goto_0
    return-void

    .line 933
    .restart local v0    # "context":Landroid/content/Context;
    :cond_1
    iget v3, p1, Landroid/os/Message;->arg1:I

    packed-switch v3, :pswitch_data_0

    .line 962
    :pswitch_0
    instance-of v3, v0, Lcom/softstar/swd3e/SDLActivity;

    if-eqz v3, :cond_0

    check-cast v0, Lcom/softstar/swd3e/SDLActivity;

    .end local v0    # "context":Landroid/content/Context;
    iget v3, p1, Landroid/os/Message;->arg1:I

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Lcom/softstar/swd3e/SDLActivity;->onUnhandledMessage(ILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 963
    const-string v3, "SDL"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "error handling message, command is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 935
    .restart local v0    # "context":Landroid/content/Context;
    :pswitch_1
    instance-of v3, v0, Landroid/app/Activity;

    if-eqz v3, :cond_2

    .line 936
    check-cast v0, Landroid/app/Activity;

    .end local v0    # "context":Landroid/content/Context;
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 938
    .restart local v0    # "context":Landroid/content/Context;
    :cond_2
    const-string v3, "SDL"

    const-string v4, "error handling message, getContext() returned no Activity"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 942
    :pswitch_2
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->mTextEdit:Landroid/view/View;

    if-eqz v3, :cond_0

    .line 943
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->mTextEdit:Landroid/view/View;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 945
    const-string v3, "input_method"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 946
    .local v1, "imm":Landroid/view/inputmethod/InputMethodManager;
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->mTextEdit:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0

    .line 951
    .end local v1    # "imm":Landroid/view/inputmethod/InputMethodManager;
    :pswitch_3
    check-cast v0, Landroid/app/Activity;

    .end local v0    # "context":Landroid/content/Context;
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 952
    .local v2, "window":Landroid/view/Window;
    if-eqz v2, :cond_0

    .line 953
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v3, v3, Ljava/lang/Integer;

    if-eqz v3, :cond_3

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_3

    .line 954
    invoke-virtual {v2, v4}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 956
    :cond_3
    invoke-virtual {v2, v4}, Landroid/view/Window;->clearFlags(I)V

    goto :goto_0

    .line 933
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method
