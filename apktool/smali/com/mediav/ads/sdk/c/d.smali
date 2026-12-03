.class public final Lcom/mediav/ads/sdk/c/d;
.super Ljava/lang/Object;


# static fields
.field private static SO_TIMEOUT:I = 0x2710

.field public static aC:J = 0x0L

.field private static aD:I = 0x7d0

.field private static aE:I = 0x1f4

.field private static aF:Ljava/lang/String; = "1.3"

.field private static aG:Ljava/lang/String; = "http://show.m.mediav.com/s"

.field private static aH:Ljava/lang/String; = "http://mvp.mediav.com/t?type=13"

.field private static aI:Ljava/lang/String; = "http://mvp.mediav.com/t?type=14"

.field private static aJ:Ljava/lang/String; = "mv_crash.log"

.field private static aK:Ljava/lang/String; = "http://show.m.mediav.com/s?switch=1"

.field private static aL:Ljava/lang/String; = "mv_swich.cfg"

.field private static aM:Ljava/lang/String; = "http://mvp.mediav.com/t"

.field public static aN:Ljava/lang/String;

.field public static aO:Ljava/lang/String;

.field private static aP:Ljava/lang/Boolean;

.field public static aQ:Ljava/lang/Boolean;

.field public static aR:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x1

    const-wide/16 v0, 0x7530

    sput-wide v0, Lcom/mediav/ads/sdk/c/d;->aC:J

    const-string v0, "1"

    sput-object v0, Lcom/mediav/ads/sdk/c/d;->aN:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lcom/mediav/ads/sdk/c/d;->aO:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/mediav/ads/sdk/c/d;->aQ:Ljava/lang/Boolean;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/mediav/ads/sdk/c/d;->aR:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
