.class Lcom/swd3emozillaonline/providers/downloads/DownloadProvider$ReadOnlyCursorWrapper;
.super Landroid/database/CursorWrapper;
.source "DownloadProvider.java"

# interfaces
.implements Landroid/database/CrossProcessCursor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/DownloadProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadOnlyCursorWrapper"
.end annotation


# instance fields
.field private mCursor:Landroid/database/CrossProcessCursor;

.field final synthetic this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadProvider;


# direct methods
.method public constructor <init>(Lcom/swd3emozillaonline/providers/downloads/DownloadProvider;Landroid/database/Cursor;)V
    .locals 0
    .param p2, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 1133
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadProvider$ReadOnlyCursorWrapper;->this$0:Lcom/swd3emozillaonline/providers/downloads/DownloadProvider;

    .line 1134
    invoke-direct {p0, p2}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    .line 1135
    check-cast p2, Landroid/database/CrossProcessCursor;

    .end local p2    # "cursor":Landroid/database/Cursor;
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadProvider$ReadOnlyCursorWrapper;->mCursor:Landroid/database/CrossProcessCursor;

    .line 1136
    return-void
.end method


# virtual methods
.method public commitUpdates()Z
    .locals 2

    .prologue
    .line 1146
    new-instance v0, Ljava/lang/SecurityException;

    .line 1147
    const-string v1, "Download manager cursors are read-only"

    .line 1146
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public deleteRow()Z
    .locals 2

    .prologue
    .line 1140
    new-instance v0, Ljava/lang/SecurityException;

    .line 1141
    const-string v1, "Download manager cursors are read-only"

    .line 1140
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public fillWindow(ILandroid/database/CursorWindow;)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "window"    # Landroid/database/CursorWindow;

    .prologue
    .line 1151
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadProvider$ReadOnlyCursorWrapper;->mCursor:Landroid/database/CrossProcessCursor;

    invoke-interface {v0, p1, p2}, Landroid/database/CrossProcessCursor;->fillWindow(ILandroid/database/CursorWindow;)V

    .line 1152
    return-void
.end method

.method public getWindow()Landroid/database/CursorWindow;
    .locals 1

    .prologue
    .line 1155
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadProvider$ReadOnlyCursorWrapper;->mCursor:Landroid/database/CrossProcessCursor;

    invoke-interface {v0}, Landroid/database/CrossProcessCursor;->getWindow()Landroid/database/CursorWindow;

    move-result-object v0

    return-object v0
.end method

.method public onMove(II)Z
    .locals 1
    .param p1, "oldPosition"    # I
    .param p2, "newPosition"    # I

    .prologue
    .line 1159
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/DownloadProvider$ReadOnlyCursorWrapper;->mCursor:Landroid/database/CrossProcessCursor;

    invoke-interface {v0, p1, p2}, Landroid/database/CrossProcessCursor;->onMove(II)Z

    move-result v0

    return v0
.end method
