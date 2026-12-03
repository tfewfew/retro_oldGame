.class public final Lcom/chartboost/sdk/impl/be;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/be$3;,
        Lcom/chartboost/sdk/impl/be$a;,
        Lcom/chartboost/sdk/impl/be$b;
    }
.end annotation


# direct methods
.method public static a(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;)V
    .locals 1

    .prologue
    .line 54
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/chartboost/sdk/impl/be;->b(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;Z)V

    .line 55
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;Z)V
    .locals 0

    .prologue
    .line 20
    invoke-static {p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/be;->c(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;Z)V

    return-void
.end method

.method public static a(ZLandroid/view/View;)V
    .locals 2

    .prologue
    .line 349
    const-wide/16 v0, 0x1fe

    invoke-static {p0, p1, v0, v1}, Lcom/chartboost/sdk/impl/be;->a(ZLandroid/view/View;J)V

    .line 350
    return-void
.end method

.method public static a(ZLandroid/view/View;J)V
    .locals 4

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 354
    if-eqz p0, :cond_0

    .line 355
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 356
    :cond_0
    new-instance v3, Landroid/view/animation/AlphaAnimation;

    if-eqz p0, :cond_1

    move v2, v1

    :goto_0
    if-eqz p0, :cond_2

    :goto_1
    invoke-direct {v3, v2, v0}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 357
    const-wide/16 v0, 0x1fe

    invoke-virtual {v3, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 358
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 359
    invoke-virtual {p1, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 360
    return-void

    :cond_1
    move v2, v0

    .line 356
    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1
.end method

.method public static b(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;)V
    .locals 1

    .prologue
    .line 58
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/chartboost/sdk/impl/be;->c(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;Z)V

    .line 59
    return-void
.end method

.method private static b(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;Z)V
    .locals 7

    .prologue
    .line 64
    sget-object v0, Lcom/chartboost/sdk/impl/be$b;->g:Lcom/chartboost/sdk/impl/be$b;

    if-ne p0, v0, :cond_1

    .line 65
    if-eqz p2, :cond_0

    invoke-interface {p2, p1}, Lcom/chartboost/sdk/impl/be$a;->a(Lcom/chartboost/sdk/Model/a;)V

    .line 89
    :cond_0
    :goto_0
    return-void

    .line 70
    :cond_1
    if-eqz p1, :cond_2

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    if-nez v0, :cond_3

    .line 71
    :cond_2
    const-string v0, "CBAnimationManager"

    const-string v1, "Transition of impression canceled due to lack of container"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 74
    :cond_3
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bn;->f()Landroid/view/View;

    move-result-object v1

    .line 75
    if-nez v1, :cond_4

    .line 76
    const-string v0, "CBAnimationManager"

    const-string v1, "Transition of impression canceled due to lack of view"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 79
    :cond_4
    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v6

    .line 80
    invoke-virtual {v6}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    new-instance v0, Lcom/chartboost/sdk/impl/be$1;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/be$1;-><init>(Landroid/view/View;Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;Z)V

    invoke-virtual {v6, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    goto :goto_0
.end method

.method private static c(Lcom/chartboost/sdk/impl/be$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/be$a;Z)V
    .locals 19

    .prologue
    .line 93
    invoke-static {}, Lcom/chartboost/sdk/CBPreferences;->getInstance()Lcom/chartboost/sdk/CBPreferences;

    move-result-object v2

    .line 94
    const-wide/16 v12, 0x258

    .line 95
    new-instance v11, Landroid/view/animation/AnimationSet;

    const/4 v3, 0x1

    invoke-direct {v11, v3}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 96
    new-instance v3, Landroid/view/animation/AlphaAnimation;

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    invoke-virtual {v11, v3}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 99
    if-eqz p1, :cond_0

    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    if-nez v3, :cond_2

    .line 100
    :cond_0
    const-string v2, "CBAnimationManager"

    const-string v3, "Transition of impression canceled due to lack of container"

    invoke-static {v2, v3}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 345
    :cond_1
    :goto_0
    return-void

    .line 103
    :cond_2
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/chartboost/sdk/Model/a;->i:Lcom/chartboost/sdk/impl/bn;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/bn;->f()Landroid/view/View;

    move-result-object v14

    .line 104
    if-nez v14, :cond_3

    .line 105
    const-string v2, "CBAnimationManager"

    const-string v3, "Transition of impression canceled due to lack of view"

    invoke-static {v2, v3}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 109
    :cond_3
    invoke-virtual {v14}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v10, v3

    .line 110
    invoke-virtual {v14}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v9, v3

    .line 111
    const/high16 v4, 0x42700000    # 60.0f

    .line 112
    const v15, 0x3ecccccd    # 0.4f

    .line 113
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v15

    const/high16 v5, 0x40000000    # 2.0f

    div-float v16, v3, v5

    .line 120
    invoke-virtual {v2}, Lcom/chartboost/sdk/CBPreferences;->getForcedOrientationDifference()Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;

    move-result-object v17

    .line 123
    sget-object v2, Lcom/chartboost/sdk/impl/be$3;->b:[I

    invoke-virtual/range {p0 .. p0}, Lcom/chartboost/sdk/impl/be$b;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    move-object v2, v11

    .line 330
    :goto_1
    sget-object v3, Lcom/chartboost/sdk/impl/be$b;->g:Lcom/chartboost/sdk/impl/be$b;

    move-object/from16 v0, p0

    if-ne v0, v3, :cond_28

    .line 331
    if-eqz p2, :cond_1

    .line 332
    move-object/from16 v0, p2

    move-object/from16 v1, p1

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/be$a;->a(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    .line 125
    :pswitch_0
    if-eqz p3, :cond_4

    new-instance v2, Landroid/view/animation/AlphaAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 127
    :goto_2
    invoke-virtual {v2, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 128
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 129
    new-instance v3, Landroid/view/animation/AnimationSet;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 130
    invoke-virtual {v3, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v3

    .line 131
    goto :goto_1

    .line 126
    :cond_4
    new-instance v2, Landroid/view/animation/AlphaAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    goto :goto_2

    .line 133
    :pswitch_1
    sget-object v2, Lcom/chartboost/sdk/impl/be$3;->a:[I

    invoke-virtual/range {v17 .. v17}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_1

    .line 148
    if-eqz p3, :cond_8

    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    neg-float v3, v4

    const/4 v4, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    .line 152
    :goto_3
    invoke-virtual {v2, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 153
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 154
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 156
    if-eqz p3, :cond_9

    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v15, v3, v15, v4}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    .line 158
    :goto_4
    invoke-virtual {v2, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 159
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 160
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 162
    sget-object v2, Lcom/chartboost/sdk/impl/be$3;->a:[I

    invoke-virtual/range {v17 .. v17}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_2

    .line 177
    if-eqz p3, :cond_d

    new-instance v2, Landroid/view/animation/TranslateAnimation;

    mul-float v3, v10, v16

    const/4 v4, 0x0

    neg-float v5, v9

    mul-float/2addr v5, v15

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 181
    :goto_5
    invoke-virtual {v2, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 182
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 183
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v11

    .line 185
    goto/16 :goto_1

    .line 135
    :pswitch_2
    if-eqz p3, :cond_5

    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    neg-float v3, v4

    const/4 v4, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto :goto_3

    .line 136
    :cond_5
    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    const/4 v3, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto :goto_3

    .line 139
    :pswitch_3
    if-eqz p3, :cond_6

    new-instance v3, Lcom/chartboost/sdk/impl/bj;

    const/4 v5, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v6, v10, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v7, v9, v2

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    move-object v2, v3

    goto :goto_3

    .line 140
    :cond_6
    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    const/4 v3, 0x0

    neg-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto/16 :goto_3

    .line 143
    :pswitch_4
    if-eqz p3, :cond_7

    new-instance v3, Lcom/chartboost/sdk/impl/bj;

    const/4 v5, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v6, v10, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v7, v9, v2

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v8}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    move-object v2, v3

    goto/16 :goto_3

    .line 144
    :cond_7
    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    const/4 v3, 0x0

    neg-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto/16 :goto_3

    .line 149
    :cond_8
    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    const/4 v3, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto/16 :goto_3

    .line 157
    :cond_9
    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v15, v4, v15}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    goto/16 :goto_4

    .line 164
    :pswitch_5
    if-eqz p3, :cond_a

    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    mul-float v4, v9, v16

    const/4 v5, 0x0

    invoke-direct {v2, v10, v3, v4, v5}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_5

    .line 165
    :cond_a
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    neg-float v4, v10

    mul-float/2addr v4, v15

    const/4 v5, 0x0

    mul-float v6, v9, v16

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_5

    .line 168
    :pswitch_6
    if-eqz p3, :cond_b

    new-instance v2, Landroid/view/animation/TranslateAnimation;

    mul-float v3, v10, v16

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v9, v5}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_5

    .line 169
    :cond_b
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    mul-float v4, v10, v16

    const/4 v5, 0x0

    neg-float v6, v9

    mul-float/2addr v6, v15

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_5

    .line 172
    :pswitch_7
    if-eqz p3, :cond_c

    new-instance v2, Landroid/view/animation/TranslateAnimation;

    neg-float v3, v10

    mul-float/2addr v3, v15

    const/4 v4, 0x0

    mul-float v5, v9, v16

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_5

    .line 173
    :cond_c
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    const/4 v4, 0x0

    mul-float v5, v9, v16

    invoke-direct {v2, v3, v10, v4, v5}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_5

    .line 178
    :cond_d
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    mul-float v4, v10, v16

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5, v9}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_5

    .line 188
    :pswitch_8
    sget-object v2, Lcom/chartboost/sdk/impl/be$3;->a:[I

    invoke-virtual/range {v17 .. v17}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_3

    .line 203
    if-eqz p3, :cond_11

    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    neg-float v3, v4

    const/4 v4, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    .line 207
    :goto_6
    invoke-virtual {v2, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 208
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 209
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 211
    if-eqz p3, :cond_12

    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v15, v3, v15, v4}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    .line 213
    :goto_7
    invoke-virtual {v2, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 214
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 215
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 217
    sget-object v2, Lcom/chartboost/sdk/impl/be$3;->a:[I

    invoke-virtual/range {v17 .. v17}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_4

    .line 232
    if-eqz p3, :cond_16

    new-instance v2, Landroid/view/animation/TranslateAnimation;

    neg-float v3, v10

    mul-float/2addr v3, v15

    const/4 v4, 0x0

    mul-float v5, v9, v16

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 236
    :goto_8
    invoke-virtual {v2, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 237
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 238
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v11

    .line 240
    goto/16 :goto_1

    .line 190
    :pswitch_9
    if-eqz p3, :cond_e

    new-instance v3, Lcom/chartboost/sdk/impl/bj;

    const/4 v5, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v6, v10, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v7, v9, v2

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    move-object v2, v3

    goto :goto_6

    .line 191
    :cond_e
    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    const/4 v3, 0x0

    neg-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto :goto_6

    .line 194
    :pswitch_a
    if-eqz p3, :cond_f

    new-instance v3, Lcom/chartboost/sdk/impl/bj;

    const/4 v5, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v6, v10, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v7, v9, v2

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v8}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    move-object v2, v3

    goto :goto_6

    .line 195
    :cond_f
    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    const/4 v3, 0x0

    neg-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto/16 :goto_6

    .line 198
    :pswitch_b
    if-eqz p3, :cond_10

    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    neg-float v3, v4

    const/4 v4, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto/16 :goto_6

    .line 199
    :cond_10
    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    const/4 v3, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto/16 :goto_6

    .line 204
    :cond_11
    new-instance v2, Lcom/chartboost/sdk/impl/bj;

    const/4 v3, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v9, v6

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bj;-><init>(FFFFZ)V

    goto/16 :goto_6

    .line 212
    :cond_12
    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v15, v4, v15}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    goto/16 :goto_7

    .line 219
    :pswitch_c
    if-eqz p3, :cond_13

    new-instance v2, Landroid/view/animation/TranslateAnimation;

    mul-float v3, v10, v16

    const/4 v4, 0x0

    neg-float v5, v9

    mul-float/2addr v5, v15

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_8

    .line 220
    :cond_13
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    mul-float v4, v10, v16

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5, v9}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_8

    .line 223
    :pswitch_d
    if-eqz p3, :cond_14

    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    mul-float v4, v9, v16

    const/4 v5, 0x0

    invoke-direct {v2, v10, v3, v4, v5}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_8

    .line 224
    :cond_14
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    neg-float v4, v10

    mul-float/2addr v4, v15

    const/4 v5, 0x0

    mul-float v6, v9, v16

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_8

    .line 227
    :pswitch_e
    if-eqz p3, :cond_15

    new-instance v2, Landroid/view/animation/TranslateAnimation;

    mul-float v3, v10, v16

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v9, v5}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_8

    .line 228
    :cond_15
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    mul-float v4, v10, v16

    const/4 v5, 0x0

    neg-float v6, v9

    mul-float/2addr v6, v15

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_8

    .line 233
    :cond_16
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    const/4 v4, 0x0

    mul-float v5, v9, v16

    invoke-direct {v2, v3, v10, v4, v5}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_8

    .line 243
    :pswitch_f
    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 244
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 245
    sget-object v2, Lcom/chartboost/sdk/impl/be$3;->a:[I

    invoke-virtual/range {v17 .. v17}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v7

    aget v2, v2, v7

    packed-switch v2, :pswitch_data_5

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    .line 263
    :goto_9
    new-instance v6, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v6, v5, v4, v3, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 264
    invoke-virtual {v6, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 265
    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 266
    invoke-virtual {v11, v6}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v11

    .line 267
    goto/16 :goto_1

    .line 247
    :pswitch_10
    if-eqz p3, :cond_17

    move v3, v9

    .line 248
    :goto_a
    if-eqz p3, :cond_18

    const/4 v2, 0x0

    :goto_b
    move v4, v5

    move v5, v6

    .line 249
    goto :goto_9

    .line 247
    :cond_17
    const/4 v3, 0x0

    goto :goto_a

    :cond_18
    move v2, v9

    .line 248
    goto :goto_b

    .line 251
    :pswitch_11
    if-eqz p3, :cond_19

    neg-float v5, v10

    .line 252
    :goto_c
    if-eqz p3, :cond_1a

    const/4 v2, 0x0

    :goto_d
    move/from16 v18, v3

    move v3, v4

    move v4, v2

    move/from16 v2, v18

    .line 253
    goto :goto_9

    .line 251
    :cond_19
    const/4 v5, 0x0

    goto :goto_c

    .line 252
    :cond_1a
    neg-float v2, v10

    goto :goto_d

    .line 255
    :pswitch_12
    if-eqz p3, :cond_1b

    neg-float v3, v9

    .line 256
    :goto_e
    if-eqz p3, :cond_1c

    const/4 v2, 0x0

    :goto_f
    move v4, v5

    move v5, v6

    .line 257
    goto :goto_9

    .line 255
    :cond_1b
    const/4 v3, 0x0

    goto :goto_e

    .line 256
    :cond_1c
    neg-float v2, v9

    goto :goto_f

    .line 259
    :pswitch_13
    if-eqz p3, :cond_1d

    move v5, v10

    .line 260
    :goto_10
    if-eqz p3, :cond_1e

    const/4 v2, 0x0

    :goto_11
    move/from16 v18, v3

    move v3, v4

    move v4, v2

    move/from16 v2, v18

    goto :goto_9

    .line 259
    :cond_1d
    const/4 v5, 0x0

    goto :goto_10

    :cond_1e
    move v2, v10

    .line 260
    goto :goto_11

    .line 271
    :pswitch_14
    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 272
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 273
    sget-object v2, Lcom/chartboost/sdk/impl/be$3;->a:[I

    invoke-virtual/range {v17 .. v17}, Lcom/chartboost/sdk/Libraries/CBOrientation$Difference;->ordinal()I

    move-result v7

    aget v2, v2, v7

    packed-switch v2, :pswitch_data_6

    move v2, v3

    move v10, v5

    move v3, v4

    move v4, v6

    .line 291
    :goto_12
    new-instance v5, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v5, v4, v10, v3, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 292
    invoke-virtual {v5, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 293
    const/4 v2, 0x1

    invoke-virtual {v5, v2}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 294
    invoke-virtual {v11, v5}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v11

    .line 295
    goto/16 :goto_1

    .line 275
    :pswitch_15
    if-eqz p3, :cond_1f

    neg-float v3, v9

    .line 276
    :goto_13
    if-eqz p3, :cond_20

    const/4 v2, 0x0

    :goto_14
    move v10, v5

    move v4, v6

    .line 277
    goto :goto_12

    .line 275
    :cond_1f
    const/4 v3, 0x0

    goto :goto_13

    .line 276
    :cond_20
    neg-float v2, v9

    goto :goto_14

    .line 279
    :pswitch_16
    if-eqz p3, :cond_22

    move v2, v10

    .line 280
    :goto_15
    if-eqz p3, :cond_21

    const/4 v10, 0x0

    :cond_21
    move/from16 v18, v3

    move v3, v4

    move v4, v2

    move/from16 v2, v18

    .line 281
    goto :goto_12

    .line 279
    :cond_22
    const/4 v2, 0x0

    goto :goto_15

    .line 283
    :pswitch_17
    if-eqz p3, :cond_24

    move v2, v9

    .line 284
    :goto_16
    if-eqz p3, :cond_23

    const/4 v9, 0x0

    :cond_23
    move v3, v2

    move v10, v5

    move v4, v6

    move v2, v9

    .line 285
    goto :goto_12

    .line 283
    :cond_24
    const/4 v2, 0x0

    goto :goto_16

    .line 287
    :pswitch_18
    if-eqz p3, :cond_25

    neg-float v5, v10

    .line 288
    :goto_17
    if-eqz p3, :cond_26

    const/4 v2, 0x0

    :goto_18
    move v10, v2

    move v2, v3

    move v3, v4

    move v4, v5

    goto :goto_12

    .line 287
    :cond_25
    const/4 v5, 0x0

    goto :goto_17

    .line 288
    :cond_26
    neg-float v2, v10

    goto :goto_18

    .line 298
    :pswitch_19
    if-eqz p3, :cond_27

    .line 299
    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const v3, 0x3f19999a    # 0.6f

    const v4, 0x3f8ccccd    # 1.1f

    const v5, 0x3f19999a    # 0.6f

    const v6, 0x3f8ccccd    # 1.1f

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x1

    const/high16 v10, 0x3f000000    # 0.5f

    invoke-direct/range {v2 .. v10}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    .line 300
    long-to-float v3, v12

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 301
    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/view/animation/Animation;->setStartOffset(J)V

    .line 302
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 303
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 305
    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f51745c

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3f51745c

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x1

    const/high16 v10, 0x3f000000    # 0.5f

    invoke-direct/range {v2 .. v10}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    .line 306
    long-to-float v3, v12

    const v4, 0x3e4ccccc    # 0.19999999f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 307
    long-to-float v3, v12

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Landroid/view/animation/Animation;->setStartOffset(J)V

    .line 309
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 310
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 312
    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f8e38e4

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3f8e38e4

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x1

    const/high16 v10, 0x3f000000    # 0.5f

    invoke-direct/range {v2 .. v10}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    .line 313
    long-to-float v3, v12

    const v4, 0x3dccccc8    # 0.099999964f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 314
    long-to-float v3, v12

    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Landroid/view/animation/Animation;->setStartOffset(J)V

    .line 315
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 316
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v11

    goto/16 :goto_1

    .line 319
    :cond_27
    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x1

    const/high16 v10, 0x3f000000    # 0.5f

    invoke-direct/range {v2 .. v10}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    .line 320
    invoke-virtual {v2, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 321
    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/view/animation/Animation;->setStartOffset(J)V

    .line 322
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 323
    invoke-virtual {v11, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v11

    .line 325
    goto/16 :goto_1

    .line 336
    :cond_28
    if-eqz p2, :cond_29

    .line 337
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    new-instance v4, Lcom/chartboost/sdk/impl/be$2;

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    invoke-direct {v4, v0, v1}, Lcom/chartboost/sdk/impl/be$2;-><init>(Lcom/chartboost/sdk/impl/be$a;Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {v3, v4, v12, v13}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 343
    :cond_29
    invoke-virtual {v14, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    goto/16 :goto_0

    .line 123
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_8
        :pswitch_f
        :pswitch_14
        :pswitch_19
    .end packed-switch

    .line 133
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch

    .line 162
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch

    .line 188
    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_9
        :pswitch_a
        :pswitch_b
    .end packed-switch

    .line 217
    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_c
        :pswitch_d
        :pswitch_e
    .end packed-switch

    .line 245
    :pswitch_data_5
    .packed-switch 0x1
        :pswitch_11
        :pswitch_12
        :pswitch_13
        :pswitch_10
    .end packed-switch

    .line 273
    :pswitch_data_6
    .packed-switch 0x1
        :pswitch_16
        :pswitch_17
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method
