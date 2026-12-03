package com.chartboost.sdk.impl;

import android.os.Handler;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationSet;
import android.view.animation.ScaleAnimation;
import android.view.animation.TranslateAnimation;
import com.chartboost.sdk.CBPreferences;
import com.chartboost.sdk.Libraries.CBLogging;
import com.chartboost.sdk.Libraries.CBOrientation;

/* JADX INFO: loaded from: classes.dex */
public final class be {

    public interface a {
        void a(com.chartboost.sdk.Model.a aVar);
    }

    public enum b {
        PERSPECTIVE_ROTATE,
        BOUNCE,
        PERSPECTIVE_ZOOM,
        SLIDE_FROM_BOTTOM,
        SLIDE_FROM_TOP,
        FADE,
        NONE;

        public static b a(int i) {
            if (i != 0 && i > 0 && i <= values().length) {
                return values()[i - 1];
            }
            return null;
        }
    }

    public static void a(b bVar, com.chartboost.sdk.Model.a aVar, a aVar2) {
        b(bVar, aVar, aVar2, true);
    }

    public static void b(b bVar, com.chartboost.sdk.Model.a aVar, a aVar2) {
        c(bVar, aVar, aVar2, false);
    }

    private static void b(final b bVar, final com.chartboost.sdk.Model.a aVar, final a aVar2, final boolean z) {
        if (bVar == b.NONE) {
            if (aVar2 != null) {
                aVar2.a(aVar);
            }
        } else {
            if (aVar == null || aVar.i == null) {
                CBLogging.a("CBAnimationManager", "Transition of impression canceled due to lack of container");
                return;
            }
            final View viewF = aVar.i.f();
            if (viewF == null) {
                CBLogging.a("CBAnimationManager", "Transition of impression canceled due to lack of view");
                return;
            }
            ViewTreeObserver viewTreeObserver = viewF.getViewTreeObserver();
            if (viewTreeObserver.isAlive()) {
                viewTreeObserver.addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.chartboost.sdk.impl.be.1
                    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                    public void onGlobalLayout() {
                        viewF.getViewTreeObserver().removeGlobalOnLayoutListener(this);
                        be.c(bVar, aVar, aVar2, z);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void c(b bVar, final com.chartboost.sdk.Model.a aVar, final a aVar2, boolean z) {
        AnimationSet animationSet;
        float f;
        float f2;
        float f3;
        float f4;
        float f5;
        float f6;
        float f7;
        bj bjVar;
        ScaleAnimation scaleAnimation;
        TranslateAnimation translateAnimation;
        bj bjVar2;
        ScaleAnimation scaleAnimation2;
        TranslateAnimation translateAnimation2;
        CBPreferences cBPreferences = CBPreferences.getInstance();
        AnimationSet animationSet2 = new AnimationSet(true);
        animationSet2.addAnimation(new AlphaAnimation(1.0f, 1.0f));
        if (aVar == null || aVar.i == null) {
            CBLogging.a("CBAnimationManager", "Transition of impression canceled due to lack of container");
            return;
        }
        View viewF = aVar.i.f();
        if (viewF == null) {
            CBLogging.a("CBAnimationManager", "Transition of impression canceled due to lack of view");
            return;
        }
        float width = viewF.getWidth();
        float height = viewF.getHeight();
        float f8 = (1.0f - 0.4f) / 2.0f;
        CBOrientation.Difference forcedOrientationDifference = cBPreferences.getForcedOrientationDifference();
        switch (bVar) {
            case FADE:
                AlphaAnimation alphaAnimation = z ? new AlphaAnimation(0.0f, 1.0f) : new AlphaAnimation(1.0f, 0.0f);
                alphaAnimation.setDuration(600L);
                alphaAnimation.setFillAfter(true);
                AnimationSet animationSet3 = new AnimationSet(true);
                animationSet3.addAnimation(alphaAnimation);
                animationSet = animationSet3;
                break;
            case PERSPECTIVE_ZOOM:
                switch (forcedOrientationDifference) {
                    case ANGLE_90:
                        bjVar2 = z ? new bj(-60.0f, 0.0f, width / 2.0f, height / 2.0f, true) : new bj(0.0f, 60.0f, width / 2.0f, height / 2.0f, true);
                        break;
                    case ANGLE_180:
                        bjVar2 = z ? new bj(60.0f, 0.0f, width / 2.0f, height / 2.0f, false) : new bj(0.0f, -60.0f, width / 2.0f, height / 2.0f, false);
                        break;
                    case ANGLE_270:
                        bjVar2 = z ? new bj(60.0f, 0.0f, width / 2.0f, height / 2.0f, true) : new bj(0.0f, -60.0f, width / 2.0f, height / 2.0f, true);
                        break;
                    default:
                        if (z) {
                            bjVar2 = new bj(-60.0f, 0.0f, width / 2.0f, height / 2.0f, false);
                        } else {
                            bjVar2 = new bj(0.0f, 60.0f, width / 2.0f, height / 2.0f, false);
                        }
                        break;
                }
                bjVar2.setDuration(600L);
                bjVar2.setFillAfter(true);
                animationSet2.addAnimation(bjVar2);
                if (z) {
                    scaleAnimation2 = new ScaleAnimation(0.4f, 1.0f, 0.4f, 1.0f);
                } else {
                    scaleAnimation2 = new ScaleAnimation(1.0f, 0.4f, 1.0f, 0.4f);
                }
                scaleAnimation2.setDuration(600L);
                scaleAnimation2.setFillAfter(true);
                animationSet2.addAnimation(scaleAnimation2);
                switch (forcedOrientationDifference) {
                    case ANGLE_90:
                        translateAnimation2 = !z ? new TranslateAnimation(0.0f, (-width) * 0.4f, 0.0f, height * f8) : new TranslateAnimation(width, 0.0f, height * f8, 0.0f);
                        break;
                    case ANGLE_180:
                        translateAnimation2 = !z ? new TranslateAnimation(0.0f, width * f8, 0.0f, (-height) * 0.4f) : new TranslateAnimation(width * f8, 0.0f, height, 0.0f);
                        break;
                    case ANGLE_270:
                        translateAnimation2 = z ? new TranslateAnimation((-width) * 0.4f, 0.0f, height * f8, 0.0f) : new TranslateAnimation(0.0f, width, 0.0f, height * f8);
                        break;
                    default:
                        if (z) {
                            translateAnimation2 = new TranslateAnimation(width * f8, 0.0f, (-height) * 0.4f, 0.0f);
                        } else {
                            translateAnimation2 = new TranslateAnimation(0.0f, width * f8, 0.0f, height);
                        }
                        break;
                }
                translateAnimation2.setDuration(600L);
                translateAnimation2.setFillAfter(true);
                animationSet2.addAnimation(translateAnimation2);
                animationSet = animationSet2;
                break;
            case PERSPECTIVE_ROTATE:
                switch (forcedOrientationDifference) {
                    case ANGLE_90:
                        bjVar = z ? new bj(60.0f, 0.0f, width / 2.0f, height / 2.0f, false) : new bj(0.0f, -60.0f, width / 2.0f, height / 2.0f, false);
                        break;
                    case ANGLE_180:
                        bjVar = z ? new bj(60.0f, 0.0f, width / 2.0f, height / 2.0f, true) : new bj(0.0f, -60.0f, width / 2.0f, height / 2.0f, true);
                        break;
                    case ANGLE_270:
                        bjVar = z ? new bj(-60.0f, 0.0f, width / 2.0f, height / 2.0f, false) : new bj(0.0f, 60.0f, width / 2.0f, height / 2.0f, false);
                        break;
                    default:
                        if (z) {
                            bjVar = new bj(-60.0f, 0.0f, width / 2.0f, height / 2.0f, true);
                        } else {
                            bjVar = new bj(0.0f, 60.0f, width / 2.0f, height / 2.0f, true);
                        }
                        break;
                }
                bjVar.setDuration(600L);
                bjVar.setFillAfter(true);
                animationSet2.addAnimation(bjVar);
                if (z) {
                    scaleAnimation = new ScaleAnimation(0.4f, 1.0f, 0.4f, 1.0f);
                } else {
                    scaleAnimation = new ScaleAnimation(1.0f, 0.4f, 1.0f, 0.4f);
                }
                scaleAnimation.setDuration(600L);
                scaleAnimation.setFillAfter(true);
                animationSet2.addAnimation(scaleAnimation);
                switch (forcedOrientationDifference) {
                    case ANGLE_90:
                        translateAnimation = z ? new TranslateAnimation(width * f8, 0.0f, (-height) * 0.4f, 0.0f) : new TranslateAnimation(0.0f, width * f8, 0.0f, height);
                        break;
                    case ANGLE_180:
                        translateAnimation = !z ? new TranslateAnimation(0.0f, (-width) * 0.4f, 0.0f, height * f8) : new TranslateAnimation(width, 0.0f, height * f8, 0.0f);
                        break;
                    case ANGLE_270:
                        translateAnimation = !z ? new TranslateAnimation(0.0f, width * f8, 0.0f, (-height) * 0.4f) : new TranslateAnimation(width * f8, 0.0f, height, 0.0f);
                        break;
                    default:
                        if (z) {
                            translateAnimation = new TranslateAnimation((-width) * 0.4f, 0.0f, height * f8, 0.0f);
                        } else {
                            translateAnimation = new TranslateAnimation(0.0f, width, 0.0f, height * f8);
                        }
                        break;
                }
                translateAnimation.setDuration(600L);
                translateAnimation.setFillAfter(true);
                animationSet2.addAnimation(translateAnimation);
                animationSet = animationSet2;
                break;
            case SLIDE_FROM_BOTTOM:
                switch (forcedOrientationDifference) {
                    case ANGLE_90:
                        f4 = z ? -width : 0.0f;
                        f5 = 0.0f;
                        f6 = z ? 0.0f : -width;
                        f7 = 0.0f;
                        break;
                    case ANGLE_180:
                        f5 = z ? -height : 0.0f;
                        f7 = z ? 0.0f : -height;
                        f6 = 0.0f;
                        f4 = 0.0f;
                        break;
                    case ANGLE_270:
                        f4 = z ? width : 0.0f;
                        f5 = 0.0f;
                        f6 = z ? 0.0f : width;
                        f7 = 0.0f;
                        break;
                    case ANGLE_0:
                        f5 = z ? height : 0.0f;
                        f7 = z ? 0.0f : height;
                        f6 = 0.0f;
                        f4 = 0.0f;
                        break;
                    default:
                        f7 = 0.0f;
                        f5 = 0.0f;
                        f6 = 0.0f;
                        f4 = 0.0f;
                        break;
                }
                TranslateAnimation translateAnimation3 = new TranslateAnimation(f4, f6, f5, f7);
                translateAnimation3.setDuration(600L);
                translateAnimation3.setFillAfter(true);
                animationSet2.addAnimation(translateAnimation3);
                animationSet = animationSet2;
                break;
            case SLIDE_FROM_TOP:
                switch (forcedOrientationDifference) {
                    case ANGLE_90:
                        float f9 = z ? width : 0.0f;
                        if (z) {
                            width = 0.0f;
                        }
                        f2 = 0.0f;
                        f3 = f9;
                        f = 0.0f;
                        break;
                    case ANGLE_180:
                        float f10 = z ? height : 0.0f;
                        if (z) {
                            height = 0.0f;
                        }
                        f2 = f10;
                        width = 0.0f;
                        f3 = 0.0f;
                        f = height;
                        break;
                    case ANGLE_270:
                        float f11 = z ? -width : 0.0f;
                        width = z ? 0.0f : -width;
                        f = 0.0f;
                        f2 = 0.0f;
                        f3 = f11;
                        break;
                    case ANGLE_0:
                        f2 = z ? -height : 0.0f;
                        f = z ? 0.0f : -height;
                        width = 0.0f;
                        f3 = 0.0f;
                        break;
                    default:
                        f = 0.0f;
                        width = 0.0f;
                        f2 = 0.0f;
                        f3 = 0.0f;
                        break;
                }
                TranslateAnimation translateAnimation4 = new TranslateAnimation(f3, width, f2, f);
                translateAnimation4.setDuration(600L);
                translateAnimation4.setFillAfter(true);
                animationSet2.addAnimation(translateAnimation4);
                animationSet = animationSet2;
                break;
            case BOUNCE:
                if (z) {
                    ScaleAnimation scaleAnimation3 = new ScaleAnimation(0.6f, 1.1f, 0.6f, 1.1f, 1, 0.5f, 1, 0.5f);
                    scaleAnimation3.setDuration(Math.round(600 * 0.6f));
                    scaleAnimation3.setStartOffset(0L);
                    scaleAnimation3.setFillAfter(true);
                    animationSet2.addAnimation(scaleAnimation3);
                    ScaleAnimation scaleAnimation4 = new ScaleAnimation(1.0f, 0.81818175f, 1.0f, 0.81818175f, 1, 0.5f, 1, 0.5f);
                    scaleAnimation4.setDuration(Math.round(600 * 0.19999999f));
                    scaleAnimation4.setStartOffset(Math.round(600 * 0.6f));
                    scaleAnimation4.setFillAfter(true);
                    animationSet2.addAnimation(scaleAnimation4);
                    ScaleAnimation scaleAnimation5 = new ScaleAnimation(1.0f, 1.1111112f, 1.0f, 1.1111112f, 1, 0.5f, 1, 0.5f);
                    scaleAnimation5.setDuration(Math.round(600 * 0.099999964f));
                    scaleAnimation5.setStartOffset(Math.round(600 * 0.8f));
                    scaleAnimation5.setFillAfter(true);
                    animationSet2.addAnimation(scaleAnimation5);
                    animationSet = animationSet2;
                } else {
                    ScaleAnimation scaleAnimation6 = new ScaleAnimation(1.0f, 0.0f, 1.0f, 0.0f, 1, 0.5f, 1, 0.5f);
                    scaleAnimation6.setDuration(600L);
                    scaleAnimation6.setStartOffset(0L);
                    scaleAnimation6.setFillAfter(true);
                    animationSet2.addAnimation(scaleAnimation6);
                    animationSet = animationSet2;
                }
                break;
            default:
                animationSet = animationSet2;
                break;
        }
        if (bVar == b.NONE) {
            if (aVar2 != null) {
                aVar2.a(aVar);
            }
        } else {
            if (aVar2 != null) {
                new Handler().postDelayed(new Runnable() { // from class: com.chartboost.sdk.impl.be.2
                    @Override // java.lang.Runnable
                    public void run() {
                        aVar2.a(aVar);
                    }
                }, 600L);
            }
            viewF.startAnimation(animationSet);
        }
    }

    public static void a(boolean z, View view) {
        a(z, view, 510L);
    }

    public static void a(boolean z, View view, long j) {
        if (z) {
            view.setVisibility(0);
        }
        AlphaAnimation alphaAnimation = new AlphaAnimation(z ? 0.0f : 1.0f, z ? 1.0f : 0.0f);
        alphaAnimation.setDuration(510L);
        alphaAnimation.setFillAfter(true);
        view.startAnimation(alphaAnimation);
    }
}
