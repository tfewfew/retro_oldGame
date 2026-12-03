.class public Lcom/softstar/swd3e/SDLActivity;
.super Landroid/app/Activity;
.source "SDLActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/softstar/swd3e/SDLActivity$SDLCommandHandler;,
        Lcom/softstar/swd3e/SDLActivity$ShowTextInputTask;
    }
.end annotation


# static fields
.field static final COMMAND_CHANGE_TITLE:I = 0x1

.field static final COMMAND_SET_KEEP_SCREEN_ON:I = 0x5

.field static final COMMAND_TEXTEDIT_HIDE:I = 0x3

.field static final COMMAND_UNUSED:I = 0x2

.field protected static final COMMAND_USER:I = 0x8000

.field private static final GameID:Ljava/lang/String; = "SWD3E"

.field private static final TAG:Ljava/lang/String; = "SDL"

.field public static activity:Landroid/app/Activity;

.field public static audioManager:Landroid/media/AudioManager;

.field public static cb:Lcom/chartboost/sdk/Chartboost;

.field protected static mAudioTrack:Landroid/media/AudioTrack;

.field public static mBrokenLibraries:Z

.field public static mExitCalledFromJava:Z

.field public static mHasFocus:Z

.field public static mIsPaused:Z

.field public static mIsSurfaceReady:Z

.field protected static mJoystickHandler:Lcom/softstar/swd3e/SDLJoystickHandler;

.field protected static mLayout:Landroid/view/ViewGroup;

.field protected static mSDLThread:Ljava/lang/Thread;

.field protected static mSingleton:Lcom/softstar/swd3e/SDLActivity;

.field public static mSurface:Lcom/softstar/swd3e/SDLSurface;

.field protected static mTextEdit:Landroid/view/View;

.field public static metrics:Landroid/util/DisplayMetrics;

.field public static volume:I


# instance fields
.field public adClose:Landroid/widget/ImageButton;

.field public adFrame:Landroid/widget/RelativeLayout;

.field private chartBoostDelegate:Lcom/chartboost/sdk/ChartboostDelegate;

.field commandHandler:Landroid/os/Handler;

.field protected dialogs:I

.field private expansionFile:Ljava/lang/Object;

.field private expansionFileMethod:Ljava/lang/reflect/Method;

.field protected final messageboxSelection:[I

.field public ringerMode:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 62
    const/4 v0, 0x0

    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    .line 906
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    .line 53
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 146
    new-instance v0, Lcom/softstar/swd3e/SDLActivity$1;

    const-string v1, "SDL"

    invoke-direct {v0, p0, p0, v1}, Lcom/softstar/swd3e/SDLActivity$1;-><init>(Lcom/softstar/swd3e/SDLActivity;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/softstar/swd3e/SDLActivity;->chartBoostDelegate:Lcom/chartboost/sdk/ChartboostDelegate;

    .line 970
    new-instance v0, Lcom/softstar/swd3e/SDLActivity$SDLCommandHandler;

    invoke-direct {v0}, Lcom/softstar/swd3e/SDLActivity$SDLCommandHandler;-><init>()V

    iput-object v0, p0, Lcom/softstar/swd3e/SDLActivity;->commandHandler:Landroid/os/Handler;

    .line 1305
    const/4 v0, 0x1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/softstar/swd3e/SDLActivity;->messageboxSelection:[I

    .line 1308
    const/4 v0, 0x0

    iput v0, p0, Lcom/softstar/swd3e/SDLActivity;->dialogs:I

    .line 53
    return-void
.end method

.method public static native BackPressed()V
.end method

.method public static native SetSoundVolume(I)V
.end method

.method public static native SoundVolumeCtrlDown()I
.end method

.method public static native SoundVolumeCtrlUp()I
.end method

.method public static audioInit(IZZI)I
    .locals 10
    .param p0, "sampleRate"    # I
    .param p1, "is16Bit"    # Z
    .param p2, "isStereo"    # Z
    .param p3, "desiredFrames"    # I

    .prologue
    const/high16 v9, 0x447a0000    # 1000.0f

    const/4 v1, 0x3

    const/4 v6, 0x1

    const/4 v8, 0x2

    .line 1135
    if-eqz p2, :cond_0

    move v3, v1

    .line 1136
    .local v3, "channelConfig":I
    :goto_0
    if-eqz p1, :cond_1

    move v4, v8

    .line 1137
    .local v4, "audioFormat":I
    :goto_1
    if-eqz p2, :cond_2

    move v2, v8

    :goto_2
    if-eqz p1, :cond_3

    move v0, v8

    :goto_3
    mul-int v7, v2, v0

    .line 1139
    .local v7, "frameSize":I
    const-string v2, "SDL"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v0, "SDL audio: wanted "

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_4

    const-string v0, "stereo"

    :goto_4
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz p1, :cond_5

    const-string v0, "16-bit"

    :goto_5
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    int-to-float v5, p0

    div-float/2addr v5, v9

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "kHz, "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " frames buffer"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1144
    invoke-static {p0, v3, v4}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v0

    add-int/2addr v0, v7

    add-int/lit8 v0, v0, -0x1

    div-int/2addr v0, v7

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 1146
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    if-nez v0, :cond_7

    .line 1147
    new-instance v0, Landroid/media/AudioTrack;

    .line 1148
    mul-int v5, p3, v7

    move v2, p0

    .line 1147
    invoke-direct/range {v0 .. v6}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    .line 1154
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getState()I

    move-result v0

    if-eq v0, v6, :cond_6

    .line 1155
    const-string v0, "SDL"

    const-string v1, "Failed during initialization of Audio Track"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    const/4 v0, 0x0

    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    .line 1157
    const/4 v0, -0x1

    .line 1165
    :goto_6
    return v0

    .end local v3    # "channelConfig":I
    .end local v4    # "audioFormat":I
    .end local v7    # "frameSize":I
    :cond_0
    move v3, v8

    .line 1135
    goto :goto_0

    .restart local v3    # "channelConfig":I
    :cond_1
    move v4, v1

    .line 1136
    goto :goto_1

    .restart local v4    # "audioFormat":I
    :cond_2
    move v2, v6

    .line 1137
    goto :goto_2

    :cond_3
    move v0, v6

    goto :goto_3

    .line 1139
    .restart local v7    # "frameSize":I
    :cond_4
    const-string v0, "mono"

    goto :goto_4

    :cond_5
    const-string v0, "8-bit"

    goto :goto_5

    .line 1160
    :cond_6
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    .line 1163
    :cond_7
    const-string v1, "SDL"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v0, "SDL audio: got "

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getChannelCount()I

    move-result v0

    if-lt v0, v8, :cond_8

    const-string v0, "stereo"

    :goto_7
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->getAudioFormat()I

    move-result v0

    if-ne v0, v8, :cond_9

    const-string v0, "16-bit"

    :goto_8
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v2}, Landroid/media/AudioTrack;->getSampleRate()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v9

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "kHz, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " frames buffer"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1165
    const/4 v0, 0x0

    goto :goto_6

    .line 1163
    :cond_8
    const-string v0, "mono"

    goto :goto_7

    :cond_9
    const-string v0, "8-bit"

    goto :goto_8
.end method

.method public static audioQuit()V
    .locals 1

    .prologue
    .line 1214
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_0

    .line 1215
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 1216
    const/4 v0, 0x0

    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    .line 1218
    :cond_0
    return-void
.end method

.method public static audioWriteByteBuffer([B)V
    .locals 4
    .param p0, "buffer"    # [B

    .prologue
    .line 1193
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v2, p0

    if-lt v0, v2, :cond_0

    .line 1208
    :goto_1
    return-void

    .line 1194
    :cond_0
    sget-object v2, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    array-length v3, p0

    sub-int/2addr v3, v0

    invoke-virtual {v2, p0, v0, v3}, Landroid/media/AudioTrack;->write([BII)I

    move-result v1

    .line 1195
    .local v1, "result":I
    if-lez v1, :cond_1

    .line 1196
    add-int/2addr v0, v1

    .line 1197
    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    .line 1199
    const-wide/16 v2, 0x1

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1200
    :catch_0
    move-exception v2

    goto :goto_0

    .line 1204
    :cond_2
    const-string v2, "SDL"

    const-string v3, "SDL audio: error return from write(byte)"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public static audioWriteShortBuffer([S)V
    .locals 4
    .param p0, "buffer"    # [S

    .prologue
    .line 1172
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v2, p0

    if-lt v0, v2, :cond_0

    .line 1187
    :goto_1
    return-void

    .line 1173
    :cond_0
    sget-object v2, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    array-length v3, p0

    sub-int/2addr v3, v0

    invoke-virtual {v2, p0, v0, v3}, Landroid/media/AudioTrack;->write([SII)I

    move-result v1

    .line 1174
    .local v1, "result":I
    if-lez v1, :cond_1

    .line 1175
    add-int/2addr v0, v1

    .line 1176
    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    .line 1178
    const-wide/16 v2, 0x1

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1179
    :catch_0
    move-exception v2

    goto :goto_0

    .line 1183
    :cond_2
    const-string v2, "SDL"

    const-string v3, "SDL audio: error return from write(short)"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public static native definit(Landroid/content/Context;)V
.end method

.method public static flipBuffers()V
    .locals 0

    .prologue
    .line 1022
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->nativeFlipBuffers()V

    .line 1023
    return-void
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    .prologue
    .line 1044
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    return-object v0
.end method

.method public static getNativeSurface()Landroid/view/Surface;
    .locals 1

    .prologue
    .line 1126
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSurface:Lcom/softstar/swd3e/SDLSurface;

    invoke-virtual {v0}, Lcom/softstar/swd3e/SDLSurface;->getNativeSurface()Landroid/view/Surface;

    move-result-object v0

    return-object v0
.end method

.method public static handleJoystickMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p0, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 1241
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mJoystickHandler:Lcom/softstar/swd3e/SDLJoystickHandler;

    invoke-virtual {v0, p0}, Lcom/softstar/swd3e/SDLJoystickHandler;->handleMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public static handleNativeExit()V
    .locals 1

    .prologue
    .line 895
    const/4 v0, 0x0

    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    .line 896
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    invoke-virtual {v0}, Lcom/softstar/swd3e/SDLActivity;->finish()V

    .line 897
    return-void
.end method

.method public static handlePause()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 874
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mIsPaused:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mIsSurfaceReady:Z

    if-eqz v0, :cond_0

    .line 875
    sput-boolean v2, Lcom/softstar/swd3e/SDLActivity;->mIsPaused:Z

    .line 876
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->nativePause()V

    .line 877
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSurface:Lcom/softstar/swd3e/SDLSurface;

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/softstar/swd3e/SDLSurface;->enableSensor(IZ)V

    .line 879
    :cond_0
    return-void
.end method

.method public static handleResume()V
    .locals 1

    .prologue
    .line 886
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mIsPaused:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mIsSurfaceReady:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mHasFocus:Z

    if-eqz v0, :cond_0

    .line 887
    const/4 v0, 0x0

    sput-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mIsPaused:Z

    .line 888
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->nativeResume()V

    .line 889
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSurface:Lcom/softstar/swd3e/SDLSurface;

    invoke-virtual {v0}, Lcom/softstar/swd3e/SDLSurface;->handleResume()V

    .line 891
    :cond_0
    return-void
.end method

.method public static initialize()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 132
    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    .line 133
    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mSurface:Lcom/softstar/swd3e/SDLSurface;

    .line 134
    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mTextEdit:Landroid/view/View;

    .line 135
    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mLayout:Landroid/view/ViewGroup;

    .line 136
    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mJoystickHandler:Lcom/softstar/swd3e/SDLJoystickHandler;

    .line 137
    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    .line 138
    sput-object v0, Lcom/softstar/swd3e/SDLActivity;->mAudioTrack:Landroid/media/AudioTrack;

    .line 139
    sput-boolean v1, Lcom/softstar/swd3e/SDLActivity;->mExitCalledFromJava:Z

    .line 140
    sput-boolean v1, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    .line 141
    sput-boolean v1, Lcom/softstar/swd3e/SDLActivity;->mIsPaused:Z

    .line 142
    sput-boolean v1, Lcom/softstar/swd3e/SDLActivity;->mIsSurfaceReady:Z

    .line 143
    const/4 v0, 0x1

    sput-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mHasFocus:Z

    .line 144
    return-void
.end method

.method public static inputGetInputDeviceIds(I)[I
    .locals 7
    .param p0, "sources"    # I

    .prologue
    .line 1227
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v3

    .line 1228
    .local v3, "ids":[I
    array-length v6, v3

    new-array v1, v6, [I

    .line 1229
    .local v1, "filtered":[I
    const/4 v4, 0x0

    .line 1230
    .local v4, "used":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v6, v3

    if-lt v2, v6, :cond_0

    .line 1236
    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v6

    return-object v6

    .line 1231
    :cond_0
    aget v6, v3, v2

    invoke-static {v6}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v0

    .line 1232
    .local v0, "device":Landroid/view/InputDevice;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/InputDevice;->getSources()I

    move-result v6

    and-int/2addr v6, p0

    if-eqz v6, :cond_1

    .line 1233
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "used":I
    .local v5, "used":I
    invoke-virtual {v0}, Landroid/view/InputDevice;->getId()I

    move-result v6

    aput v6, v1, v4

    move v4, v5

    .line 1230
    .end local v5    # "used":I
    .restart local v4    # "used":I
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public static native nativeAddJoystick(ILjava/lang/String;IIIII)I
.end method

.method public static native nativeFlipBuffers()V
.end method

.method public static native nativeGetHint(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native nativeInit(Ljava/lang/Object;)I
.end method

.method public static native nativeLowMemory()V
.end method

.method public static native nativePause()V
.end method

.method public static native nativeQuit()V
.end method

.method public static native nativeRemoveJoystick(I)I
.end method

.method public static native nativeResume()V
.end method

.method public static native onNativeAccel(FFF)V
.end method

.method public static native onNativeHat(IIII)V
.end method

.method public static native onNativeJoy(IIF)V
.end method

.method public static native onNativeKeyDown(I)V
.end method

.method public static native onNativeKeyUp(I)V
.end method

.method public static native onNativeKeyboardFocusLost()V
.end method

.method public static native onNativePadDown(II)I
.end method

.method public static native onNativePadUp(II)I
.end method

.method public static native onNativeResize(IIIF)V
.end method

.method public static native onNativeSurfaceChanged()V
.end method

.method public static native onNativeSurfaceDestroyed()V
.end method

.method public static native onNativeTouch(IIIFFF)V
.end method

.method static openExitDialog(I)V
    .locals 6
    .param p0, "typ"    # I

    .prologue
    const v5, 0x1040013

    const/4 v4, -0x1

    const/4 v3, 0x1

    .line 685
    if-ne p0, v3, :cond_2

    .line 687
    sget-boolean v1, Lcom/softstar/swd3e/StartActivity;->ReturnMainMenuFunc:Z

    if-nez v1, :cond_1

    .line 787
    :cond_0
    :goto_0
    return-void

    .line 690
    :cond_1
    sget v1, Lcom/softstar/swd3e/StartActivity;->AndroidSDKlevel:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_0

    .line 722
    :cond_2
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 725
    .local v0, "alertDialog":Landroid/app/AlertDialog;
    if-nez p0, :cond_5

    .line 726
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050086

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 730
    :cond_3
    :goto_1
    if-ne p0, v3, :cond_6

    .line 731
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/softstar/swd3e/SDLActivity$3;

    invoke-direct {v2}, Lcom/softstar/swd3e/SDLActivity$3;-><init>()V

    invoke-virtual {v0, v4, v1, v2}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 765
    :cond_4
    :goto_2
    const/4 v1, -0x2

    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x1040009

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/softstar/swd3e/SDLActivity$5;

    invoke-direct {v3}, Lcom/softstar/swd3e/SDLActivity$5;-><init>()V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 773
    const/4 v1, -0x3

    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050088

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/softstar/swd3e/SDLActivity$6;

    invoke-direct {v3}, Lcom/softstar/swd3e/SDLActivity$6;-><init>()V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 786
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto :goto_0

    .line 727
    :cond_5
    if-ne p0, v3, :cond_3

    .line 728
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050087

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 755
    :cond_6
    if-nez p0, :cond_4

    .line 757
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/softstar/swd3e/SDLActivity$4;

    invoke-direct {v2}, Lcom/softstar/swd3e/SDLActivity$4;-><init>()V

    invoke-virtual {v0, v4, v1, v2}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_2
.end method

.method public static pollInputDevices()V
    .locals 1

    .prologue
    .line 1248
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 1249
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mJoystickHandler:Lcom/softstar/swd3e/SDLJoystickHandler;

    invoke-virtual {v0}, Lcom/softstar/swd3e/SDLJoystickHandler;->pollInputDevices()V

    .line 1251
    :cond_0
    return-void
.end method

.method public static sendMessage(II)Z
    .locals 2
    .param p0, "command"    # I
    .param p1, "param"    # I

    .prologue
    .line 1037
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/softstar/swd3e/SDLActivity;->sendCommand(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static setActivityTitle(Ljava/lang/String;)Z
    .locals 2
    .param p0, "title"    # Ljava/lang/String;

    .prologue
    .line 1030
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p0}, Lcom/softstar/swd3e/SDLActivity;->sendCommand(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static showTextInput(IIII)Z
    .locals 2
    .param p0, "x"    # I
    .param p1, "y"    # I
    .param p2, "w"    # I
    .param p3, "h"    # I

    .prologue
    .line 1119
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    iget-object v0, v0, Lcom/softstar/swd3e/SDLActivity;->commandHandler:Landroid/os/Handler;

    new-instance v1, Lcom/softstar/swd3e/SDLActivity$ShowTextInputTask;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/softstar/swd3e/SDLActivity$ShowTextInputTask;-><init>(IIII)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x0

    .line 852
    sget-boolean v2, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v2, :cond_1

    .line 866
    :cond_0
    :goto_0
    return v1

    .line 856
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 858
    .local v0, "keyCode":I
    const/16 v2, 0x19

    if-eq v0, v2, :cond_0

    .line 859
    const/16 v2, 0x18

    if-eq v0, v2, :cond_0

    .line 860
    const/16 v2, 0x1b

    if-eq v0, v2, :cond_0

    .line 861
    const/16 v2, 0xa8

    if-eq v0, v2, :cond_0

    .line 862
    const/16 v2, 0xa9

    if-eq v0, v2, :cond_0

    .line 866
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    goto :goto_0
.end method

.method protected getArguments()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 126
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method protected getLibraries()[Ljava/lang/String;
    .locals 3

    .prologue
    .line 99
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 100
    const-string v2, "SDL2"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 101
    const-string v2, "SDL2_image"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 102
    const-string v2, "smpeg2"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 103
    const-string v2, "SDL2_mixer"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 105
    const-string v2, "SDL2_ttf"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 107
    const-string v2, "SWD3E"

    aput-object v2, v0, v1

    .line 99
    return-object v0
.end method

.method public getSystemServiceFromUiThread(Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 1052
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 1053
    .local v1, "lock":Ljava/lang/Object;
    const/4 v3, 0x2

    new-array v2, v3, [Ljava/lang/Object;

    .line 1054
    .local v2, "results":[Ljava/lang/Object;
    monitor-enter v1

    .line 1055
    :try_start_0
    new-instance v3, Lcom/softstar/swd3e/SDLActivity$7;

    invoke-direct {v3, p0, v1, v2, p1}, Lcom/softstar/swd3e/SDLActivity$7;-><init>(Lcom/softstar/swd3e/SDLActivity;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/softstar/swd3e/SDLActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1065
    const/4 v3, 0x1

    aget-object v3, v2, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 1067
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1054
    :cond_0
    :goto_0
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1073
    const/4 v3, 0x0

    aget-object v3, v2, v3

    return-object v3

    .line 1068
    :catch_0
    move-exception v0

    .line 1069
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 1054
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v3

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v3
.end method

.method public loadLibraries()V
    .locals 4

    .prologue
    .line 113
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLActivity;->getLibraries()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v3, :cond_0

    .line 116
    return-void

    .line 113
    :cond_0
    aget-object v0, v2, v1

    .line 114
    .local v0, "lib":Ljava/lang/String;
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 113
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public messageboxShowMessageBox(ILjava/lang/String;Ljava/lang/String;[I[I[Ljava/lang/String;[I)I
    .locals 6
    .param p1, "flags"    # I
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "message"    # Ljava/lang/String;
    .param p4, "buttonFlags"    # [I
    .param p5, "buttonIds"    # [I
    .param p6, "buttonTexts"    # [Ljava/lang/String;
    .param p7, "colors"    # [I

    .prologue
    const/4 v5, 0x0

    const/4 v2, -0x1

    .line 1329
    iget-object v3, p0, Lcom/softstar/swd3e/SDLActivity;->messageboxSelection:[I

    aput v2, v3, v5

    .line 1333
    array-length v3, p4

    array-length v4, p5

    if-eq v3, v4, :cond_0

    array-length v3, p5

    array-length v4, p6

    if-eq v3, v4, :cond_0

    .line 1370
    :goto_0
    return v2

    .line 1339
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1340
    .local v0, "args":Landroid/os/Bundle;
    const-string v3, "flags"

    invoke-virtual {v0, v3, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1341
    const-string v3, "title"

    invoke-virtual {v0, v3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1342
    const-string v3, "message"

    invoke-virtual {v0, v3, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1343
    const-string v3, "buttonFlags"

    invoke-virtual {v0, v3, p4}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 1344
    const-string v3, "buttonIds"

    invoke-virtual {v0, v3, p5}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 1345
    const-string v3, "buttonTexts"

    invoke-virtual {v0, v3, p6}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1346
    const-string v3, "colors"

    invoke-virtual {v0, v3, p7}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 1350
    new-instance v3, Lcom/softstar/swd3e/SDLActivity$8;

    invoke-direct {v3, p0, v0}, Lcom/softstar/swd3e/SDLActivity$8;-><init>(Lcom/softstar/swd3e/SDLActivity;Landroid/os/Bundle;)V

    invoke-virtual {p0, v3}, Lcom/softstar/swd3e/SDLActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1359
    iget-object v3, p0, Lcom/softstar/swd3e/SDLActivity;->messageboxSelection:[I

    monitor-enter v3

    .line 1361
    :try_start_0
    iget-object v4, p0, Lcom/softstar/swd3e/SDLActivity;->messageboxSelection:[I

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1359
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1370
    iget-object v2, p0, Lcom/softstar/swd3e/SDLActivity;->messageboxSelection:[I

    aget v2, v2, v5

    goto :goto_0

    .line 1362
    :catch_0
    move-exception v1

    .line 1363
    .local v1, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 1364
    monitor-exit v3

    goto :goto_0

    .line 1359
    .end local v1    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2
.end method

.method public onBackPressed()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 791
    const-string v0, "SDL"

    const-string v1, "onBackPressed()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v0, :cond_0

    .line 808
    :goto_0
    return-void

    .line 796
    :cond_0
    sget v0, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    if-eqz v0, :cond_1

    sget v0, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    if-ne v0, v2, :cond_2

    .line 798
    :cond_1
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/softstar/swd3e/SDLActivity;->openExitDialog(I)V

    goto :goto_0

    .line 801
    :cond_2
    sget v0, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    const/4 v1, 0x5

    if-lt v0, v1, :cond_3

    sget v0, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    const/4 v1, 0x7

    if-le v0, v1, :cond_4

    :cond_3
    sget v0, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    const/16 v1, 0x9

    if-lt v0, v1, :cond_5

    .line 803
    :cond_4
    invoke-static {v2}, Lcom/softstar/swd3e/SDLActivity;->openExitDialog(I)V

    goto :goto_0

    .line 806
    :cond_5
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->BackPressed()V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 15
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 484
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 485
    invoke-static {p0}, Lcom/softstar/swd3e/ActivityStackControlUtil;->add(Landroid/app/Activity;)V

    .line 486
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->initialize()V

    .line 489
    sput-object p0, Lcom/softstar/swd3e/SDLActivity;->mSingleton:Lcom/softstar/swd3e/SDLActivity;

    .line 491
    sput-object p0, Lcom/softstar/swd3e/SDLActivity;->activity:Landroid/app/Activity;

    .line 494
    const-string v5, ""

    .line 496
    .local v5, "errorMsgBrokenLib":Ljava/lang/String;
    :try_start_0
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLActivity;->loadLibraries()V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 507
    :goto_0
    sget-boolean v12, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v12, :cond_0

    .line 509
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 510
    .local v3, "dlgAlert":Landroid/app/AlertDialog$Builder;
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "An error occurred while trying to start the application. Please try again and/or reinstall."

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 511
    const-string v13, "line.separator"

    invoke-static {v13}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 512
    const-string v13, "line.separator"

    invoke-static {v13}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 513
    const-string v13, "Error: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 510
    invoke-virtual {v3, v12}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 514
    const-string v12, "SDL Error"

    invoke-virtual {v3, v12}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 515
    const-string v12, "Exit"

    .line 516
    new-instance v13, Lcom/softstar/swd3e/SDLActivity$2;

    invoke-direct {v13, p0}, Lcom/softstar/swd3e/SDLActivity$2;-><init>(Lcom/softstar/swd3e/SDLActivity;)V

    .line 515
    invoke-virtual {v3, v12, v13}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 523
    const/4 v12, 0x0

    invoke-virtual {v3, v12}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 524
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v12

    invoke-virtual {v12}, Landroid/app/AlertDialog;->show()V

    .line 599
    .end local v3    # "dlgAlert":Landroid/app/AlertDialog$Builder;
    :goto_1
    return-void

    .line 497
    :catch_0
    move-exception v4

    .line 498
    .local v4, "e":Ljava/lang/UnsatisfiedLinkError;
    sget-object v12, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v4}, Ljava/lang/UnsatisfiedLinkError;->getMessage()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 499
    const/4 v12, 0x1

    sput-boolean v12, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    .line 500
    invoke-virtual {v4}, Ljava/lang/UnsatisfiedLinkError;->getMessage()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 501
    .end local v4    # "e":Ljava/lang/UnsatisfiedLinkError;
    :catch_1
    move-exception v4

    .line 502
    .local v4, "e":Ljava/lang/Exception;
    sget-object v12, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 503
    const/4 v12, 0x1

    sput-boolean v12, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    .line 504
    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 529
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_0
    invoke-static {p0}, Lcom/softstar/swd3e/jnihelp;->init(Landroid/content/Context;)V

    .line 532
    const-string v12, "audio"

    invoke-virtual {p0, v12}, Lcom/softstar/swd3e/SDLActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/media/AudioManager;

    sput-object v12, Lcom/softstar/swd3e/SDLActivity;->audioManager:Landroid/media/AudioManager;

    .line 533
    sget-object v12, Lcom/softstar/swd3e/SDLActivity;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v12}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v12

    iput v12, p0, Lcom/softstar/swd3e/SDLActivity;->ringerMode:I

    .line 534
    sget-object v12, Lcom/softstar/swd3e/SDLActivity;->audioManager:Landroid/media/AudioManager;

    const/4 v13, 0x3

    invoke-virtual {v12, v13}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v12

    sput v12, Lcom/softstar/swd3e/SDLActivity;->volume:I

    .line 535
    sget v12, Lcom/softstar/swd3e/SDLActivity;->volume:I

    invoke-static {v12}, Lcom/softstar/swd3e/SDLActivity;->SetSoundVolume(I)V

    .line 539
    new-instance v12, Lcom/softstar/swd3e/SDLSurface;

    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLActivity;->getApplication()Landroid/app/Application;

    move-result-object v13

    invoke-direct {v12, v13}, Lcom/softstar/swd3e/SDLSurface;-><init>(Landroid/content/Context;)V

    sput-object v12, Lcom/softstar/swd3e/SDLActivity;->mSurface:Lcom/softstar/swd3e/SDLSurface;

    .line 541
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0xc

    if-lt v12, v13, :cond_3

    .line 542
    new-instance v12, Lcom/softstar/swd3e/SDLJoystickHandler_API12;

    invoke-direct {v12}, Lcom/softstar/swd3e/SDLJoystickHandler_API12;-><init>()V

    sput-object v12, Lcom/softstar/swd3e/SDLActivity;->mJoystickHandler:Lcom/softstar/swd3e/SDLJoystickHandler;

    .line 549
    :goto_2
    const/4 v12, 0x1

    invoke-virtual {p0, v12}, Lcom/softstar/swd3e/SDLActivity;->requestWindowFeature(I)Z

    .line 550
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLActivity;->getWindow()Landroid/view/Window;

    move-result-object v12

    const/16 v13, 0x400

    .line 551
    const/16 v14, 0x400

    .line 550
    invoke-virtual {v12, v13, v14}, Landroid/view/Window;->setFlags(II)V

    .line 552
    new-instance v12, Landroid/util/DisplayMetrics;

    invoke-direct {v12}, Landroid/util/DisplayMetrics;-><init>()V

    sput-object v12, Lcom/softstar/swd3e/SDLActivity;->metrics:Landroid/util/DisplayMetrics;

    .line 553
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v12

    invoke-interface {v12}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v12

    sget-object v13, Lcom/softstar/swd3e/SDLActivity;->metrics:Landroid/util/DisplayMetrics;

    invoke-virtual {v12, v13}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 557
    const v12, 0x7f030005

    invoke-virtual {p0, v12}, Lcom/softstar/swd3e/SDLActivity;->setContentView(I)V

    .line 560
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->sharedChartboost()Lcom/chartboost/sdk/Chartboost;

    move-result-object v12

    sput-object v12, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    .line 561
    sget-boolean v12, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    if-eqz v12, :cond_1

    .line 563
    sget-object v1, Lcom/softstar/swd3e/StartActivity;->CBID:Ljava/lang/String;

    .line 564
    .local v1, "appId":Ljava/lang/String;
    sget-object v2, Lcom/softstar/swd3e/StartActivity;->CBSignature:Ljava/lang/String;

    .line 565
    .local v2, "appSignature":Ljava/lang/String;
    sget-object v12, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    iget-object v13, p0, Lcom/softstar/swd3e/SDLActivity;->chartBoostDelegate:Lcom/chartboost/sdk/ChartboostDelegate;

    invoke-virtual {v12, p0, v1, v2, v13}, Lcom/chartboost/sdk/Chartboost;->onCreate(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/ChartboostDelegate;)V

    .line 567
    .end local v1    # "appId":Ljava/lang/String;
    .end local v2    # "appSignature":Ljava/lang/String;
    :cond_1
    const v12, 0x7f0b0034

    invoke-virtual {p0, v12}, Lcom/softstar/swd3e/SDLActivity;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/RelativeLayout;

    iput-object v12, p0, Lcom/softstar/swd3e/SDLActivity;->adFrame:Landroid/widget/RelativeLayout;

    .line 568
    const v12, 0x7f0b0035

    invoke-virtual {p0, v12}, Lcom/softstar/swd3e/SDLActivity;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/ImageButton;

    iput-object v12, p0, Lcom/softstar/swd3e/SDLActivity;->adClose:Landroid/widget/ImageButton;

    .line 569
    const v12, 0x7f0b0033

    invoke-virtual {p0, v12}, Lcom/softstar/swd3e/SDLActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 571
    .local v0, "ad":Landroid/widget/FrameLayout;
    const v12, 0x7f0b0032

    invoke-virtual {p0, v12}, Lcom/softstar/swd3e/SDLActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RelativeLayout;

    .line 575
    .local v7, "mainlayout":Landroid/widget/RelativeLayout;
    sget-object v12, Lcom/softstar/swd3e/SDLActivity;->metrics:Landroid/util/DisplayMetrics;

    iget v12, v12, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v11, v12

    .line 576
    .local v11, "yh":F
    sget-boolean v12, Lcom/softstar/swd3e/ADControl;->ADbar:Z

    if-eqz v12, :cond_2

    invoke-static {p0}, Lcom/softstar/swd3e/ADControl;->getBannerHeight(Landroid/content/Context;)I

    move-result v12

    int-to-float v12, v12

    sub-float/2addr v11, v12

    .line 579
    :cond_2
    const/high16 v12, 0x44200000    # 640.0f

    const/high16 v13, 0x43f00000    # 480.0f

    div-float v13, v11, v13

    mul-float v8, v12, v13

    .line 581
    .local v8, "needw":F
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;

    float-to-int v12, v8

    float-to-int v13, v11

    invoke-direct {v6, v12, v13}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 582
    .local v6, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v12, 0xe

    const/4 v13, 0x1

    invoke-virtual {v6, v12, v13}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 583
    const/16 v12, 0xc

    const/4 v13, 0x1

    invoke-virtual {v6, v12, v13}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 584
    sget-object v12, Lcom/softstar/swd3e/SDLActivity;->mSurface:Lcom/softstar/swd3e/SDLSurface;

    invoke-virtual {v7, v12, v6}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 586
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 587
    const/4 v12, -0x1

    const/4 v13, -0x2

    .line 586
    invoke-direct {v9, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 588
    .local v9, "params":Landroid/widget/FrameLayout$LayoutParams;
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 589
    .local v10, "tv":Landroid/widget/TextView;
    invoke-virtual {v7, v10, v9}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 594
    iget-object v12, p0, Lcom/softstar/swd3e/SDLActivity;->adFrame:Landroid/widget/RelativeLayout;

    iget-object v13, p0, Lcom/softstar/swd3e/SDLActivity;->adClose:Landroid/widget/ImageButton;

    invoke-static {p0, v7, v0, v12, v13}, Lcom/softstar/swd3e/ADControl;->init(Landroid/content/Context;Landroid/widget/RelativeLayout;Landroid/widget/FrameLayout;Landroid/widget/RelativeLayout;Landroid/widget/ImageButton;)V

    .line 596
    invoke-static {p0}, Lcom/softstar/swd3e/jnihelp;->getSettings(Landroid/content/Context;)V

    .line 597
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLActivity;->getWindow()Landroid/view/Window;

    move-result-object v12

    const/16 v13, 0x80

    invoke-virtual {v12, v13}, Landroid/view/Window;->addFlags(I)V

    goto/16 :goto_1

    .line 545
    .end local v0    # "ad":Landroid/widget/FrameLayout;
    .end local v6    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    .end local v7    # "mainlayout":Landroid/widget/RelativeLayout;
    .end local v8    # "needw":F
    .end local v9    # "params":Landroid/widget/FrameLayout$LayoutParams;
    .end local v10    # "tv":Landroid/widget/TextView;
    .end local v11    # "yh":F
    :cond_3
    new-instance v12, Lcom/softstar/swd3e/SDLJoystickHandler;

    invoke-direct {v12}, Lcom/softstar/swd3e/SDLJoystickHandler;-><init>()V

    sput-object v12, Lcom/softstar/swd3e/SDLActivity;->mJoystickHandler:Lcom/softstar/swd3e/SDLJoystickHandler;

    goto/16 :goto_2
.end method

.method protected onCreateDialog(ILandroid/os/Bundle;)Landroid/app/Dialog;
    .locals 22
    .param p1, "ignore"    # I
    .param p2, "args"    # Landroid/os/Bundle;

    .prologue
    .line 1380
    const-string v21, "colors"

    move-object/from16 v0, p2

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v12

    .line 1386
    .local v12, "colors":[I
    if-eqz v12, :cond_2

    .line 1387
    const/16 v16, -0x1

    .line 1388
    .local v16, "i":I
    add-int/lit8 v16, v16, 0x1

    aget v3, v12, v16

    .line 1389
    .local v3, "backgroundColor":I
    add-int/lit8 v16, v16, 0x1

    aget v20, v12, v16

    .line 1390
    .local v20, "textColor":I
    add-int/lit8 v16, v16, 0x1

    aget v6, v12, v16

    .line 1391
    .local v6, "buttonBorderColor":I
    add-int/lit8 v16, v16, 0x1

    aget v5, v12, v16

    .line 1392
    .local v5, "buttonBackgroundColor":I
    add-int/lit8 v16, v16, 0x1

    aget v9, v12, v16

    .line 1403
    .end local v16    # "i":I
    .local v9, "buttonSelectedColor":I
    :goto_0
    new-instance v14, Landroid/app/Dialog;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1404
    .local v14, "dialog":Landroid/app/Dialog;
    const-string v21, "title"

    move-object/from16 v0, p2

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 1405
    const/16 v21, 0x0

    move/from16 v0, v21

    invoke-virtual {v14, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1406
    new-instance v21, Lcom/softstar/swd3e/SDLActivity$9;

    invoke-direct/range {v21 .. v22}, Lcom/softstar/swd3e/SDLActivity$9;-><init>(Lcom/softstar/swd3e/SDLActivity;)V

    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1417
    new-instance v19, Landroid/widget/TextView;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1418
    .local v19, "message":Landroid/widget/TextView;
    const/16 v21, 0x11

    move-object/from16 v0, v19

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1419
    const-string v21, "message"

    move-object/from16 v0, p2

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1420
    if-eqz v20, :cond_0

    .line 1421
    invoke-virtual/range {v19 .. v20}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1426
    :cond_0
    const-string v21, "buttonFlags"

    move-object/from16 v0, p2

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v7

    .line 1427
    .local v7, "buttonFlags":[I
    const-string v21, "buttonIds"

    move-object/from16 v0, p2

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v8

    .line 1428
    .local v8, "buttonIds":[I
    const-string v21, "buttonTexts"

    move-object/from16 v0, p2

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 1430
    .local v10, "buttonTexts":[Ljava/lang/String;
    new-instance v18, Landroid/util/SparseArray;

    invoke-direct/range {v18 .. v18}, Landroid/util/SparseArray;-><init>()V

    .line 1432
    .local v18, "mapping":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/widget/Button;>;"
    new-instance v11, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1433
    .local v11, "buttons":Landroid/widget/LinearLayout;
    const/16 v21, 0x0

    move/from16 v0, v21

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1434
    const/16 v21, 0x11

    move/from16 v0, v21

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1435
    const/16 v16, 0x0

    .restart local v16    # "i":I
    :goto_1
    array-length v0, v10

    move/from16 v21, v0

    move/from16 v0, v16

    move/from16 v1, v21

    if-lt v0, v1, :cond_3

    .line 1479
    new-instance v13, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1480
    .local v13, "content":Landroid/widget/LinearLayout;
    const/16 v21, 0x1

    move/from16 v0, v21

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1481
    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1482
    invoke-virtual {v13, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1483
    if-eqz v3, :cond_1

    .line 1484
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1489
    :cond_1
    invoke-virtual {v14, v13}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1490
    new-instance v21, Lcom/softstar/swd3e/SDLActivity$11;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    move-object/from16 v2, v18

    invoke-direct {v0, v1, v2}, Lcom/softstar/swd3e/SDLActivity$11;-><init>(Lcom/softstar/swd3e/SDLActivity;Landroid/util/SparseArray;)V

    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 1504
    return-object v14

    .line 1394
    .end local v3    # "backgroundColor":I
    .end local v5    # "buttonBackgroundColor":I
    .end local v6    # "buttonBorderColor":I
    .end local v7    # "buttonFlags":[I
    .end local v8    # "buttonIds":[I
    .end local v9    # "buttonSelectedColor":I
    .end local v10    # "buttonTexts":[Ljava/lang/String;
    .end local v11    # "buttons":Landroid/widget/LinearLayout;
    .end local v13    # "content":Landroid/widget/LinearLayout;
    .end local v14    # "dialog":Landroid/app/Dialog;
    .end local v16    # "i":I
    .end local v18    # "mapping":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/widget/Button;>;"
    .end local v19    # "message":Landroid/widget/TextView;
    .end local v20    # "textColor":I
    :cond_2
    const/4 v3, 0x0

    .line 1395
    .restart local v3    # "backgroundColor":I
    const/16 v20, 0x0

    .line 1396
    .restart local v20    # "textColor":I
    const/4 v6, 0x0

    .line 1397
    .restart local v6    # "buttonBorderColor":I
    const/4 v5, 0x0

    .line 1398
    .restart local v5    # "buttonBackgroundColor":I
    const/4 v9, 0x0

    .restart local v9    # "buttonSelectedColor":I
    goto/16 :goto_0

    .line 1436
    .restart local v7    # "buttonFlags":[I
    .restart local v8    # "buttonIds":[I
    .restart local v10    # "buttonTexts":[Ljava/lang/String;
    .restart local v11    # "buttons":Landroid/widget/LinearLayout;
    .restart local v14    # "dialog":Landroid/app/Dialog;
    .restart local v16    # "i":I
    .restart local v18    # "mapping":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/widget/Button;>;"
    .restart local v19    # "message":Landroid/widget/TextView;
    :cond_3
    new-instance v4, Landroid/widget/Button;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1437
    .local v4, "button":Landroid/widget/Button;
    aget v17, v8, v16

    .line 1438
    .local v17, "id":I
    new-instance v21, Lcom/softstar/swd3e/SDLActivity$10;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    move/from16 v2, v17

    invoke-direct {v0, v1, v2, v14}, Lcom/softstar/swd3e/SDLActivity$10;-><init>(Lcom/softstar/swd3e/SDLActivity;ILandroid/app/Dialog;)V

    move-object/from16 v0, v21

    invoke-virtual {v4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1445
    aget v21, v7, v16

    if-eqz v21, :cond_5

    .line 1447
    aget v21, v7, v16

    and-int/lit8 v21, v21, 0x1

    if-eqz v21, :cond_4

    .line 1448
    const/16 v21, 0x42

    move-object/from16 v0, v18

    move/from16 v1, v21

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1450
    :cond_4
    aget v21, v7, v16

    and-int/lit8 v21, v21, 0x2

    if-eqz v21, :cond_5

    .line 1451
    const/16 v21, 0x6f

    move-object/from16 v0, v18

    move/from16 v1, v21

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1454
    :cond_5
    aget-object v21, v10, v16

    move-object/from16 v0, v21

    invoke-virtual {v4, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1455
    if-eqz v20, :cond_6

    .line 1456
    move/from16 v0, v20

    invoke-virtual {v4, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 1461
    :cond_6
    if-eqz v5, :cond_7

    .line 1462
    invoke-virtual {v4}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v15

    .line 1463
    .local v15, "drawable":Landroid/graphics/drawable/Drawable;
    if-nez v15, :cond_8

    .line 1465
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 1474
    .end local v15    # "drawable":Landroid/graphics/drawable/Drawable;
    :cond_7
    :goto_2
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1435
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_1

    .line 1468
    .restart local v15    # "drawable":Landroid/graphics/drawable/Drawable;
    :cond_8
    sget-object v21, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    move-object/from16 v0, v21

    invoke-virtual {v15, v5, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_2
.end method

.method protected onDestroy()V
    .locals 4

    .prologue
    .line 812
    const-string v1, "SDL"

    const-string v2, "onDestroy()"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 814
    invoke-static {p0}, Lcom/softstar/swd3e/ActivityStackControlUtil;->remove(Landroid/app/Activity;)V

    .line 816
    sget-boolean v1, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v1, :cond_0

    .line 817
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 819
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->initialize()V

    .line 847
    :goto_0
    return-void

    .line 823
    :cond_0
    invoke-static {}, Lcom/softstar/swd3e/ADControl;->quit()V

    .line 824
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->APKX_Close()V

    .line 825
    sget-boolean v1, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    if-eqz v1, :cond_1

    .line 826
    sget-object v1, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v1, p0}, Lcom/chartboost/sdk/Chartboost;->onDestroy(Landroid/app/Activity;)V

    .line 829
    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/softstar/swd3e/SDLActivity;->mExitCalledFromJava:Z

    .line 830
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->nativeQuit()V

    .line 833
    sget-object v1, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    if-eqz v1, :cond_2

    .line 835
    :try_start_0
    sget-object v1, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 839
    :goto_1
    const/4 v1, 0x0

    sput-object v1, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    .line 844
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 846
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->initialize()V

    goto :goto_0

    .line 836
    :catch_0
    move-exception v0

    .line 837
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "SDL"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Problem stopping thread: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public onLowMemory()V
    .locals 2

    .prologue
    .line 673
    const-string v0, "SDL"

    const-string v1, "onLowMemory()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    invoke-super {p0}, Landroid/app/Activity;->onLowMemory()V

    .line 676
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v0, :cond_0

    .line 681
    :goto_0
    return-void

    .line 680
    :cond_0
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->nativeLowMemory()V

    goto :goto_0
.end method

.method protected onPause()V
    .locals 2

    .prologue
    .line 630
    const-string v0, "SDL"

    const-string v1, "onPause()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 633
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v0, :cond_0

    .line 639
    :goto_0
    return-void

    .line 637
    :cond_0
    invoke-static {}, Lcom/softstar/swd3e/jnihelp;->setSettings()V

    .line 638
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->handlePause()V

    goto :goto_0
.end method

.method protected onResume()V
    .locals 2

    .prologue
    .line 643
    const-string v0, "SDL"

    const-string v1, "onResume()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 646
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v0, :cond_0

    .line 651
    :goto_0
    return-void

    .line 650
    :cond_0
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->handleResume()V

    goto :goto_0
.end method

.method protected onStart()V
    .locals 1

    .prologue
    .line 603
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 604
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v0, :cond_1

    .line 614
    :cond_0
    :goto_0
    return-void

    .line 607
    :cond_1
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    if-eqz v0, :cond_0

    .line 608
    sget-boolean v0, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    if-eqz v0, :cond_0

    .line 610
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Chartboost;->onStart(Landroid/app/Activity;)V

    .line 612
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost;->showInterstitial()V

    goto :goto_0
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 618
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 619
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v0, :cond_1

    .line 625
    :cond_0
    :goto_0
    return-void

    .line 622
    :cond_1
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    if-eqz v0, :cond_0

    .line 623
    sget-boolean v0, Lcom/softstar/swd3e/StartActivity;->CBEnable:Z

    if-eqz v0, :cond_0

    .line 624
    sget-object v0, Lcom/softstar/swd3e/SDLActivity;->cb:Lcom/chartboost/sdk/Chartboost;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Chartboost;->onStop(Landroid/app/Activity;)V

    goto :goto_0
.end method

.method protected onUnhandledMessage(ILjava/lang/Object;)Z
    .locals 1
    .param p1, "command"    # I
    .param p2, "param"    # Ljava/lang/Object;

    .prologue
    .line 917
    const/4 v0, 0x0

    return v0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 3
    .param p1, "hasFocus"    # Z

    .prologue
    .line 656
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 657
    const-string v0, "SDL"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onWindowFocusChanged(): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    sget-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mBrokenLibraries:Z

    if-eqz v0, :cond_0

    .line 669
    :goto_0
    return-void

    .line 663
    :cond_0
    sput-boolean p1, Lcom/softstar/swd3e/SDLActivity;->mHasFocus:Z

    .line 664
    if-eqz p1, :cond_1

    .line 665
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->handleResume()V

    goto :goto_0

    .line 668
    :cond_1
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->handlePause()V

    goto :goto_0
.end method

.method public openAPKExtensionInputStream(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 10
    .param p1, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v9, 0x0

    .line 1266
    iget-object v4, p0, Lcom/softstar/swd3e/SDLActivity;->expansionFile:Ljava/lang/Object;

    if-nez v4, :cond_0

    .line 1267
    const-string v4, "SDL_ANDROID_APK_EXPANSION_MAIN_FILE_VERSION"

    invoke-static {v4}, Lcom/softstar/swd3e/SDLActivity;->nativeGetHint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 1268
    .local v2, "mainVersion":Ljava/lang/Integer;
    const-string v4, "SDL_ANDROID_APK_EXPANSION_PATCH_FILE_VERSION"

    invoke-static {v4}, Lcom/softstar/swd3e/SDLActivity;->nativeGetHint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    .line 1273
    .local v3, "patchVersion":Ljava/lang/Integer;
    :try_start_0
    const-string v4, "com.android.vending.expansion.zipfile.APKExpansionSupport"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 1274
    const-string v5, "getAPKExpansionZipFile"

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Landroid/content/Context;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    const/4 v7, 0x2

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 1275
    const/4 v5, 0x0

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object p0, v6, v7

    const/4 v7, 0x1

    aput-object v2, v6, v7

    const/4 v7, 0x2

    aput-object v3, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 1273
    iput-object v4, p0, Lcom/softstar/swd3e/SDLActivity;->expansionFile:Ljava/lang/Object;

    .line 1277
    iget-object v4, p0, Lcom/softstar/swd3e/SDLActivity;->expansionFile:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 1278
    const-string v5, "getInputStream"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Ljava/lang/String;

    aput-object v8, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 1277
    iput-object v4, p0, Lcom/softstar/swd3e/SDLActivity;->expansionFileMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1289
    .end local v2    # "mainVersion":Ljava/lang/Integer;
    .end local v3    # "patchVersion":Ljava/lang/Integer;
    :cond_0
    :goto_0
    :try_start_1
    iget-object v4, p0, Lcom/softstar/swd3e/SDLActivity;->expansionFileMethod:Ljava/lang/reflect/Method;

    iget-object v5, p0, Lcom/softstar/swd3e/SDLActivity;->expansionFile:Ljava/lang/Object;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object p1, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/InputStream;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1295
    .local v1, "fileStream":Ljava/io/InputStream;
    :goto_1
    if-nez v1, :cond_1

    .line 1296
    new-instance v4, Ljava/io/IOException;

    invoke-direct {v4}, Ljava/io/IOException;-><init>()V

    throw v4

    .line 1279
    .end local v1    # "fileStream":Ljava/io/InputStream;
    .restart local v2    # "mainVersion":Ljava/lang/Integer;
    .restart local v3    # "patchVersion":Ljava/lang/Integer;
    :catch_0
    move-exception v0

    .line 1280
    .local v0, "ex":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1281
    iput-object v9, p0, Lcom/softstar/swd3e/SDLActivity;->expansionFile:Ljava/lang/Object;

    .line 1282
    iput-object v9, p0, Lcom/softstar/swd3e/SDLActivity;->expansionFileMethod:Ljava/lang/reflect/Method;

    goto :goto_0

    .line 1290
    .end local v0    # "ex":Ljava/lang/Exception;
    .end local v2    # "mainVersion":Ljava/lang/Integer;
    .end local v3    # "patchVersion":Ljava/lang/Integer;
    :catch_1
    move-exception v0

    .line 1291
    .restart local v0    # "ex":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1292
    const/4 v1, 0x0

    .restart local v1    # "fileStream":Ljava/io/InputStream;
    goto :goto_1

    .line 1299
    .end local v0    # "ex":Ljava/lang/Exception;
    :cond_1
    return-object v1
.end method

.method sendCommand(ILjava/lang/Object;)Z
    .locals 2
    .param p1, "command"    # I
    .param p2, "data"    # Ljava/lang/Object;

    .prologue
    .line 974
    iget-object v1, p0, Lcom/softstar/swd3e/SDLActivity;->commandHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 975
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 976
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 977
    iget-object v1, p0, Lcom/softstar/swd3e/SDLActivity;->commandHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    move-result v1

    return v1
.end method
