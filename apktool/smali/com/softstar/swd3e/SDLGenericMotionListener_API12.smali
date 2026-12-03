.class Lcom/softstar/swd3e/SDLGenericMotionListener_API12;
.super Ljava/lang/Object;
.source "SDLActivity.java"

# interfaces
.implements Landroid/view/View$OnGenericMotionListener;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 2153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 2158
    invoke-static {p2}, Lcom/softstar/swd3e/SDLActivity;->handleJoystickMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
