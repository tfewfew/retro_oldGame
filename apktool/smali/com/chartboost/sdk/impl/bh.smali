.class public abstract Lcom/chartboost/sdk/impl/bh;
.super Lcom/chartboost/sdk/impl/bg;
.source "SourceFile"


# instance fields
.field private a:Z

.field private b:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 17
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bg;-><init>(Landroid/content/Context;)V

    .line 14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/bh;->a:Z

    .line 26
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bh;->b:Landroid/graphics/Rect;

    .line 18
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bh;->a()V

    .line 19
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bh;)Landroid/graphics/Rect;
    .locals 1

    .prologue
    .line 12
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bh;->b:Landroid/graphics/Rect;

    return-object v0
.end method

.method private a()V
    .locals 1

    .prologue
    .line 29
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/bh;->a:Z

    .line 30
    new-instance v0, Lcom/chartboost/sdk/impl/bh$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/bh$1;-><init>(Lcom/chartboost/sdk/impl/bh;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bh;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 85
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bh;Z)Z
    .locals 0

    .prologue
    .line 12
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/bh;->a:Z

    return p1
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bh;)Z
    .locals 1

    .prologue
    .line 12
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/bh;->a:Z

    return v0
.end method


# virtual methods
.method protected abstract a(Landroid/view/MotionEvent;)V
.end method
