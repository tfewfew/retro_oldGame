.class public Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;
.super Ljava/lang/Exception;
.source "Helpers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/Helpers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GenerateSaveFileError"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x3b9632edf8e366b8L


# instance fields
.field mMessage:Ljava/lang/String;

.field mStatus:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0
    .param p1, "status"    # I
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 81
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 82
    iput p1, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;->mStatus:I

    .line 83
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$GenerateSaveFileError;->mMessage:Ljava/lang/String;

    .line 84
    return-void
.end method
