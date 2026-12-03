.class public final Lcom/mediav/ads/sdk/b/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x46215451d42594eeL


# instance fields
.field private J:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

.field private h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

.field private s:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;Lcom/mediav/ads/sdk/adcore/MediavAdView;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediav/ads/sdk/b/a;->J:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    iput-object p2, p0, Lcom/mediav/ads/sdk/b/a;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    iput-object p3, p0, Lcom/mediav/ads/sdk/b/a;->s:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final v()Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/b/a;->J:Lcom/mediav/ads/sdk/adcore/MediavAdEventListener;

    return-object v0
.end method

.method public final w()Lcom/mediav/ads/sdk/adcore/MediavAdView;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/b/a;->h:Lcom/mediav/ads/sdk/adcore/MediavAdView;

    return-object v0
.end method

.method public final x()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/mediav/ads/sdk/b/a;->s:Ljava/lang/String;

    return-object v0
.end method
