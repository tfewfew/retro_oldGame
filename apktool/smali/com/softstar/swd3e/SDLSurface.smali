.class Lcom/softstar/swd3e/SDLSurface;
.super Landroid/view/SurfaceView;
.source "SDLActivity.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/hardware/SensorEventListener;


# static fields
.field protected static mDisplay:Landroid/view/Display;

.field protected static mHeight:F

.field protected static mSensorManager:Landroid/hardware/SensorManager;

.field protected static mWidth:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1540
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 1541
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 1543
    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/SDLSurface;->setFocusable(Z)V

    .line 1544
    invoke-virtual {p0, v1}, Lcom/softstar/swd3e/SDLSurface;->setFocusableInTouchMode(Z)V

    .line 1545
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLSurface;->requestFocus()Z

    .line 1546
    invoke-virtual {p0, p0}, Lcom/softstar/swd3e/SDLSurface;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1547
    invoke-virtual {p0, p0}, Lcom/softstar/swd3e/SDLSurface;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1549
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    sput-object v0, Lcom/softstar/swd3e/SDLSurface;->mDisplay:Landroid/view/Display;

    .line 1550
    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    sput-object v0, Lcom/softstar/swd3e/SDLSurface;->mSensorManager:Landroid/hardware/SensorManager;

    .line 1552
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xc

    if-lt v0, v1, :cond_0

    .line 1553
    new-instance v0, Lcom/softstar/swd3e/SDLGenericMotionListener_API12;

    invoke-direct {v0}, Lcom/softstar/swd3e/SDLGenericMotionListener_API12;-><init>()V

    invoke-virtual {p0, v0}, Lcom/softstar/swd3e/SDLSurface;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    .line 1557
    :cond_0
    sput v2, Lcom/softstar/swd3e/SDLSurface;->mWidth:F

    .line 1558
    sput v2, Lcom/softstar/swd3e/SDLSurface;->mHeight:F

    .line 1559
    return-void
.end method


# virtual methods
.method public enableSensor(IZ)V
    .locals 4
    .param p1, "sensortype"    # I
    .param p2, "enabled"    # Z

    .prologue
    .line 1795
    if-eqz p2, :cond_0

    .line 1796
    sget-object v0, Lcom/softstar/swd3e/SDLSurface;->mSensorManager:Landroid/hardware/SensorManager;

    .line 1797
    sget-object v1, Lcom/softstar/swd3e/SDLSurface;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v1, p1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 1798
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1796
    invoke-virtual {v0, p0, v1, v2, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    .line 1803
    :goto_0
    return-void

    .line 1800
    :cond_0
    sget-object v0, Lcom/softstar/swd3e/SDLSurface;->mSensorManager:Landroid/hardware/SensorManager;

    .line 1801
    sget-object v1, Lcom/softstar/swd3e/SDLSurface;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v1, p1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 1800
    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0
.end method

.method public getNativeSurface()Landroid/view/Surface;
    .locals 1

    .prologue
    .line 1571
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLSurface;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    return-object v0
.end method

.method public handleResume()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 1562
    invoke-virtual {p0, v0}, Lcom/softstar/swd3e/SDLSurface;->setFocusable(Z)V

    .line 1563
    invoke-virtual {p0, v0}, Lcom/softstar/swd3e/SDLSurface;->setFocusableInTouchMode(Z)V

    .line 1564
    invoke-virtual {p0}, Lcom/softstar/swd3e/SDLSurface;->requestFocus()Z

    .line 1565
    invoke-virtual {p0, p0}, Lcom/softstar/swd3e/SDLSurface;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1566
    invoke-virtual {p0, p0}, Lcom/softstar/swd3e/SDLSurface;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1567
    invoke-virtual {p0, v0, v0}, Lcom/softstar/swd3e/SDLSurface;->enableSensor(IZ)V

    .line 1568
    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .prologue
    .line 1808
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 1682
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 1692
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getSource()I

    move-result v2

    and-int/lit16 v2, v2, 0x401

    if-nez v2, :cond_0

    .line 1693
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getSource()I

    move-result v2

    and-int/lit16 v2, v2, 0x201

    if-eqz v2, :cond_3

    .line 1694
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_8

    .line 1695
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v2

    invoke-static {v2, p2}, Lcom/softstar/swd3e/SDLActivity;->onNativePadDown(II)I

    move-result v2

    if-nez v2, :cond_1

    .line 1732
    :goto_0
    return v0

    .line 1698
    :cond_1
    const/4 v2, 0x4

    if-ne p2, v2, :cond_3

    .line 1700
    sget v2, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    if-eqz v2, :cond_2

    sget v2, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    if-ne v2, v0, :cond_4

    .line 1702
    :cond_2
    invoke-static {v1}, Lcom/softstar/swd3e/SDLActivity;->openExitDialog(I)V

    .line 1719
    :cond_3
    :goto_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getSource()I

    move-result v2

    and-int/lit16 v2, v2, 0x101

    if-eqz v2, :cond_a

    .line 1720
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_9

    .line 1722
    invoke-static {p2}, Lcom/softstar/swd3e/SDLActivity;->onNativeKeyDown(I)V

    goto :goto_0

    .line 1704
    :cond_4
    sget v2, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    const/4 v3, 0x5

    if-lt v2, v3, :cond_5

    sget v2, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    const/4 v3, 0x7

    if-le v2, v3, :cond_6

    :cond_5
    sget v2, Lcom/softstar/swd3e/jnihelp;->lastGameMode:I

    const/16 v3, 0x9

    if-lt v2, v3, :cond_7

    .line 1706
    :cond_6
    invoke-static {v0}, Lcom/softstar/swd3e/SDLActivity;->openExitDialog(I)V

    goto :goto_1

    .line 1709
    :cond_7
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->BackPressed()V

    goto :goto_1

    .line 1712
    :cond_8
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-ne v2, v0, :cond_3

    .line 1713
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v2

    invoke-static {v2, p2}, Lcom/softstar/swd3e/SDLActivity;->onNativePadUp(II)I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 1725
    :cond_9
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-ne v2, v0, :cond_a

    .line 1727
    invoke-static {p2}, Lcom/softstar/swd3e/SDLActivity;->onNativeKeyUp(I)V

    goto :goto_0

    :cond_a
    move v0, v1

    .line 1732
    goto :goto_0
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 7
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .prologue
    const v6, 0x411ce80a

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 1812
    iget-object v2, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v2}, Landroid/hardware/Sensor;->getType()I

    move-result v2

    if-ne v2, v3, :cond_0

    .line 1814
    sget-object v2, Lcom/softstar/swd3e/SDLSurface;->mDisplay:Landroid/view/Display;

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 1828
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v2, v4

    .line 1829
    .local v0, "x":F
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v2, v3

    .line 1832
    .local v1, "y":F
    :goto_0
    neg-float v2, v0

    div-float/2addr v2, v6

    .line 1833
    div-float v3, v1, v6

    .line 1834
    iget-object v4, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v5, 0x2

    aget v4, v4, v5

    div-float/2addr v4, v6

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v4, v5

    .line 1832
    invoke-static {v2, v3, v4}, Lcom/softstar/swd3e/SDLActivity;->onNativeAccel(FFF)V

    .line 1836
    .end local v0    # "x":F
    .end local v1    # "y":F
    :cond_0
    return-void

    .line 1816
    :pswitch_0
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v3

    neg-float v0, v2

    .line 1817
    .restart local v0    # "x":F
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v2, v4

    .line 1818
    .restart local v1    # "y":F
    goto :goto_0

    .line 1820
    .end local v0    # "x":F
    .end local v1    # "y":F
    :pswitch_1
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v2, v3

    .line 1821
    .restart local v0    # "x":F
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v4

    neg-float v1, v2

    .line 1822
    .restart local v1    # "y":F
    goto :goto_0

    .line 1824
    .end local v0    # "x":F
    .end local v1    # "y":F
    :pswitch_2
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v3

    neg-float v0, v2

    .line 1825
    .restart local v0    # "x":F
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v4

    neg-float v1, v2

    .line 1826
    .restart local v1    # "y":F
    goto :goto_0

    .line 1814
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 15
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 1739
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v1

    .line 1740
    .local v1, "touchDevId":I
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v14

    .line 1741
    .local v14, "pointerCount":I
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    .line 1743
    .local v3, "action":I
    const/4 v13, -0x1

    .line 1746
    .local v13, "i":I
    packed-switch v3, :pswitch_data_0

    .line 1789
    :cond_0
    :goto_0
    :pswitch_0
    const/4 v7, 0x1

    return v7

    .line 1748
    :pswitch_1
    const/4 v13, 0x0

    :goto_1
    if-ge v13, v14, :cond_0

    .line 1749
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 1750
    .local v2, "pointerFingerId":I
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    sget v8, Lcom/softstar/swd3e/SDLSurface;->mWidth:F

    div-float v4, v7, v8

    .line 1751
    .local v4, "x":F
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    sget v8, Lcom/softstar/swd3e/SDLSurface;->mHeight:F

    div-float v5, v7, v8

    .line 1752
    .local v5, "y":F
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getPressure(I)F

    move-result v6

    .line 1753
    .local v6, "p":F
    invoke-static/range {v1 .. v6}, Lcom/softstar/swd3e/SDLActivity;->onNativeTouch(IIIFFF)V

    .line 1748
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 1760
    .end local v2    # "pointerFingerId":I
    .end local v4    # "x":F
    .end local v5    # "y":F
    .end local v6    # "p":F
    :pswitch_2
    const/4 v13, 0x0

    .line 1764
    :pswitch_3
    const/4 v7, -0x1

    if-ne v13, v7, :cond_1

    .line 1765
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v13

    .line 1768
    :cond_1
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 1769
    .restart local v2    # "pointerFingerId":I
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    sget v8, Lcom/softstar/swd3e/SDLSurface;->mWidth:F

    div-float v4, v7, v8

    .line 1770
    .restart local v4    # "x":F
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    sget v8, Lcom/softstar/swd3e/SDLSurface;->mHeight:F

    div-float v5, v7, v8

    .line 1771
    .restart local v5    # "y":F
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getPressure(I)F

    move-result v6

    .line 1772
    .restart local v6    # "p":F
    invoke-static/range {v1 .. v6}, Lcom/softstar/swd3e/SDLActivity;->onNativeTouch(IIIFFF)V

    goto :goto_0

    .line 1776
    .end local v2    # "pointerFingerId":I
    .end local v4    # "x":F
    .end local v5    # "y":F
    .end local v6    # "p":F
    :pswitch_4
    const/4 v13, 0x0

    :goto_2
    if-ge v13, v14, :cond_0

    .line 1777
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 1778
    .restart local v2    # "pointerFingerId":I
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    sget v8, Lcom/softstar/swd3e/SDLSurface;->mWidth:F

    div-float v4, v7, v8

    .line 1779
    .restart local v4    # "x":F
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    sget v8, Lcom/softstar/swd3e/SDLSurface;->mHeight:F

    div-float v5, v7, v8

    .line 1780
    .restart local v5    # "y":F
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/MotionEvent;->getPressure(I)F

    move-result v6

    .line 1781
    .restart local v6    # "p":F
    const/4 v9, 0x1

    move v7, v1

    move v8, v2

    move v10, v4

    move v11, v5

    move v12, v6

    invoke-static/range {v7 .. v12}, Lcom/softstar/swd3e/SDLActivity;->onNativeTouch(IIIFFF)V

    .line 1776
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 1746
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 6
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    const/4 v5, 0x1

    .line 1595
    const-string v2, "SDL"

    const-string v3, "surfaceChanged()"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1597
    const v0, 0x15151002

    .line 1598
    .local v0, "sdlFormat":I
    packed-switch p2, :pswitch_data_0

    .line 1638
    :pswitch_0
    const-string v2, "SDL"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "pixel format unknown "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1642
    :goto_0
    int-to-float v2, p3

    sput v2, Lcom/softstar/swd3e/SDLSurface;->mWidth:F

    .line 1643
    int-to-float v2, p4

    sput v2, Lcom/softstar/swd3e/SDLSurface;->mHeight:F

    .line 1644
    sget-object v2, Lcom/softstar/swd3e/SDLSurface;->mDisplay:Landroid/view/Display;

    invoke-virtual {v2}, Landroid/view/Display;->getRefreshRate()F

    move-result v2

    invoke-static {p3, p4, v0, v2}, Lcom/softstar/swd3e/SDLActivity;->onNativeResize(IIIF)V

    .line 1645
    const-string v2, "SDL"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Window size:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1648
    sput-boolean v5, Lcom/softstar/swd3e/SDLActivity;->mIsSurfaceReady:Z

    .line 1649
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->onNativeSurfaceChanged()V

    .line 1652
    sget-object v2, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    if-nez v2, :cond_0

    .line 1656
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/softstar/swd3e/SDLMain;

    invoke-direct {v2}, Lcom/softstar/swd3e/SDLMain;-><init>()V

    const-string v3, "SDLThread"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1657
    .local v1, "sdlThread":Ljava/lang/Thread;
    invoke-virtual {p0, v5, v5}, Lcom/softstar/swd3e/SDLSurface;->enableSensor(IZ)V

    .line 1658
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1661
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/softstar/swd3e/SDLSurface$1;

    invoke-direct {v3, p0, v1}, Lcom/softstar/swd3e/SDLSurface$1;-><init>(Lcom/softstar/swd3e/SDLSurface;Ljava/lang/Thread;)V

    .line 1675
    const-string v4, "SDLThreadListener"

    .line 1661
    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object v2, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    .line 1676
    sget-object v2, Lcom/softstar/swd3e/SDLActivity;->mSDLThread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 1678
    .end local v1    # "sdlThread":Ljava/lang/Thread;
    :cond_0
    return-void

    .line 1600
    :pswitch_1
    const-string v2, "SDL"

    const-string v3, "pixel format A_8"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1603
    :pswitch_2
    const-string v2, "SDL"

    const-string v3, "pixel format LA_88"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1606
    :pswitch_3
    const-string v2, "SDL"

    const-string v3, "pixel format L_8"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1609
    :pswitch_4
    const-string v2, "SDL"

    const-string v3, "pixel format RGBA_4444"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1610
    const v0, 0x15421002

    .line 1611
    goto :goto_0

    .line 1613
    :pswitch_5
    const-string v2, "SDL"

    const-string v3, "pixel format RGBA_5551"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1614
    const v0, 0x15441002

    .line 1615
    goto/16 :goto_0

    .line 1617
    :pswitch_6
    const-string v2, "SDL"

    const-string v3, "pixel format RGBA_8888"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1618
    const v0, 0x16462004

    .line 1619
    goto/16 :goto_0

    .line 1621
    :pswitch_7
    const-string v2, "SDL"

    const-string v3, "pixel format RGBX_8888"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    const v0, 0x16261804

    .line 1623
    goto/16 :goto_0

    .line 1625
    :pswitch_8
    const-string v2, "SDL"

    const-string v3, "pixel format RGB_332"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1626
    const v0, 0x14110801

    .line 1627
    goto/16 :goto_0

    .line 1629
    :pswitch_9
    const-string v2, "SDL"

    const-string v3, "pixel format RGB_565"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1630
    const v0, 0x15151002

    .line 1631
    goto/16 :goto_0

    .line 1633
    :pswitch_a
    const-string v2, "SDL"

    const-string v3, "pixel format RGB_888"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1635
    const v0, 0x16161804

    .line 1636
    goto/16 :goto_0

    .line 1598
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_7
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_8
    .end packed-switch
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 2
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 1577
    const-string v0, "SDL"

    const-string v1, "surfaceCreated()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1578
    const/4 v0, 0x2

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->setType(I)V

    .line 1579
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 1584
    const-string v0, "SDL"

    const-string v1, "surfaceDestroyed()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1586
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->handlePause()V

    .line 1587
    const/4 v0, 0x0

    sput-boolean v0, Lcom/softstar/swd3e/SDLActivity;->mIsSurfaceReady:Z

    .line 1588
    invoke-static {}, Lcom/softstar/swd3e/SDLActivity;->onNativeSurfaceDestroyed()V

    .line 1589
    return-void
.end method
