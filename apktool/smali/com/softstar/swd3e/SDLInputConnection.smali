.class Lcom/softstar/swd3e/SDLInputConnection;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "SDLActivity.java"


# instance fields
.field private toast_msg:Landroid/widget/Toast;


# direct methods
.method public constructor <init>(Landroid/view/View;Z)V
    .locals 1
    .param p1, "targetView"    # Landroid/view/View;
    .param p2, "fullEditor"    # Z

    .prologue
    .line 1910
    invoke-direct {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    .line 1914
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    .line 1912
    return-void
.end method


# virtual methods
.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 1
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "newCursorPosition"    # I

    .prologue
    .line 1977
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/softstar/swd3e/SDLInputConnection;->nativeCommitText(Ljava/lang/String;I)V

    .line 1979
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    move-result v0

    return v0
.end method

.method public deleteSurroundingText(II)Z
    .locals 4
    .param p1, "beforeLength"    # I
    .param p2, "afterLength"    # I

    .prologue
    const/16 v3, 0x43

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1997
    if-ne p1, v0, :cond_1

    if-nez p2, :cond_1

    .line 1999
    new-instance v2, Landroid/view/KeyEvent;

    invoke-direct {v2, v1, v3}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-super {p0, v2}, Landroid/view/inputmethod/BaseInputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2000
    new-instance v2, Landroid/view/KeyEvent;

    invoke-direct {v2, v0, v3}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-super {p0, v2}, Landroid/view/inputmethod/BaseInputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2003
    :goto_0
    return v0

    :cond_0
    move v0, v1

    .line 1999
    goto :goto_0

    .line 2003
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->deleteSurroundingText(II)Z

    move-result v0

    goto :goto_0
.end method

.method public native nativeCommitText(Ljava/lang/String;I)V
.end method

.method public native nativeSetComposingText(Ljava/lang/String;I)V
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 8
    .param p1, "event"    # Landroid/view/KeyEvent;

    .prologue
    const v7, 0x7f050083

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x1

    .line 1922
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 1923
    .local v0, "keyCode":I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_8

    .line 1924
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isPrintingKey()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1925
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v3

    int-to-char v3, v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v2}, Lcom/softstar/swd3e/SDLInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 1927
    :cond_0
    const/16 v3, 0x52

    if-ne v0, v3, :cond_1

    .line 1929
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->OpenGameOptionMenu()V

    .line 1971
    :goto_0
    return v2

    .line 1931
    :cond_1
    const/16 v3, 0x18

    if-ne v0, v3, :cond_4

    .line 1933
    iget-object v3, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    if-eqz v3, :cond_2

    .line 1934
    iget-object v3, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    invoke-virtual {v3}, Landroid/widget/Toast;->cancel()V

    .line 1936
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1937
    .local v1, "vs":Ljava/lang/String;
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v3, v2, v6}, Landroid/media/AudioManager;->adjustVolume(II)V

    .line 1938
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v3, v5}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v3

    sput v3, Lcom/softstar/swd3e/SDLActivity;->volume:I

    .line 1939
    sget v3, Lcom/softstar/swd3e/SDLActivity;->volume:I

    invoke-static {v3}, Lcom/softstar/swd3e/SDLActivity;->SetSoundVolume(I)V

    .line 1940
    sget v3, Lcom/softstar/swd3e/SDLActivity;->volume:I

    const/16 v4, 0xd

    if-ne v3, v4, :cond_3

    .line 1941
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f050084

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1944
    :goto_1
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    invoke-static {v3, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    iput-object v3, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    .line 1945
    iget-object v3, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1943
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v4, Lcom/softstar/swd3e/SDLActivity;->volume:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 1947
    .end local v1    # "vs":Ljava/lang/String;
    :cond_4
    const/16 v3, 0x19

    if-ne v0, v3, :cond_7

    .line 1949
    iget-object v3, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    if-eqz v3, :cond_5

    .line 1950
    iget-object v3, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    invoke-virtual {v3}, Landroid/widget/Toast;->cancel()V

    .line 1952
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1953
    .restart local v1    # "vs":Ljava/lang/String;
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->audioManager:Landroid/media/AudioManager;

    const/4 v4, -0x1

    invoke-virtual {v3, v4, v6}, Landroid/media/AudioManager;->adjustVolume(II)V

    .line 1954
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v3, v5}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v3

    sput v3, Lcom/softstar/swd3e/SDLActivity;->volume:I

    .line 1955
    sget v3, Lcom/softstar/swd3e/SDLActivity;->volume:I

    invoke-static {v3}, Lcom/softstar/swd3e/SDLActivity;->SetSoundVolume(I)V

    .line 1956
    sget v3, Lcom/softstar/swd3e/SDLActivity;->volume:I

    if-nez v3, :cond_6

    .line 1957
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f050085

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1960
    :goto_2
    sget-object v3, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    invoke-static {v3, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    iput-object v3, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    .line 1961
    iget-object v3, p0, Lcom/softstar/swd3e/SDLInputConnection;->toast_msg:Landroid/widget/Toast;

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 1959
    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v4, Lcom/softstar/swd3e/SDLActivity;->volume:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 1964
    .end local v1    # "vs":Ljava/lang/String;
    :cond_7
    invoke-static {v0}, Lcom/softstar/swd3e/SDLActivity;->onNativeKeyDown(I)V

    goto/16 :goto_0

    .line 1966
    :cond_8
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-ne v3, v2, :cond_9

    .line 1968
    invoke-static {v0}, Lcom/softstar/swd3e/SDLActivity;->onNativeKeyUp(I)V

    goto/16 :goto_0

    .line 1971
    :cond_9
    invoke-super {p0, p1}, Landroid/view/inputmethod/BaseInputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v2

    goto/16 :goto_0
.end method

.method public setComposingText(Ljava/lang/CharSequence;I)Z
    .locals 1
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "newCursorPosition"    # I

    .prologue
    .line 1985
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/softstar/swd3e/SDLInputConnection;->nativeSetComposingText(Ljava/lang/String;I)V

    .line 1987
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    move-result v0

    return v0
.end method
