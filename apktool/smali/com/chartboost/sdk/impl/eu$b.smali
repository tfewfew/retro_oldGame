.class Lcom/chartboost/sdk/impl/eu$b;
.super Lcom/chartboost/sdk/impl/cq;
.source "SourceFile"

# interfaces
.implements Lcom/chartboost/sdk/impl/eh$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/eu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/eu;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/eu;)V
    .locals 4

    .prologue
    .line 542
    iput-object p1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    .line 543
    const-string v0, "OkHttp %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-direct {p0, v0, v1}, Lcom/chartboost/sdk/impl/cq;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 544
    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/eu;Lcom/chartboost/sdk/impl/eu$1;)V
    .locals 0

    .prologue
    .line 541
    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/eu$b;-><init>(Lcom/chartboost/sdk/impl/eu;)V

    return-void
.end method

.method private c()V
    .locals 6

    .prologue
    .line 685
    invoke-static {}, Lcom/chartboost/sdk/impl/eu;->f()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/chartboost/sdk/impl/eu$b$2;

    const-string v2, "OkHttp %s ACK Settings"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v5}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-direct {v1, p0, v2, v3}, Lcom/chartboost/sdk/impl/eu$b$2;-><init>(Lcom/chartboost/sdk/impl/eu$b;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 693
    return-void
.end method


# virtual methods
.method protected a()V
    .locals 5

    .prologue
    .line 547
    sget-object v0, Lcom/chartboost/sdk/impl/eg;->g:Lcom/chartboost/sdk/impl/eg;

    .line 548
    sget-object v2, Lcom/chartboost/sdk/impl/eg;->g:Lcom/chartboost/sdk/impl/eg;

    .line 550
    :try_start_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-boolean v1, v1, Lcom/chartboost/sdk/impl/eu;->b:Z

    if-nez v1, :cond_0

    .line 551
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/eu;->g:Lcom/chartboost/sdk/impl/eh;

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/eh;->a()V

    .line 553
    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/eu;->g:Lcom/chartboost/sdk/impl/eh;

    invoke-interface {v1, p0}, Lcom/chartboost/sdk/impl/eh;->a(Lcom/chartboost/sdk/impl/eh$a;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 555
    sget-object v0, Lcom/chartboost/sdk/impl/eg;->a:Lcom/chartboost/sdk/impl/eg;

    .line 556
    sget-object v1, Lcom/chartboost/sdk/impl/eg;->l:Lcom/chartboost/sdk/impl/eg;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 562
    :try_start_1
    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v2, v0, v1}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;Lcom/chartboost/sdk/impl/eg;Lcom/chartboost/sdk/impl/eg;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    .line 566
    :goto_0
    return-void

    .line 557
    :catch_0
    move-exception v1

    .line 558
    :try_start_2
    sget-object v1, Lcom/chartboost/sdk/impl/eg;->b:Lcom/chartboost/sdk/impl/eg;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 559
    :try_start_3
    sget-object v0, Lcom/chartboost/sdk/impl/eg;->b:Lcom/chartboost/sdk/impl/eg;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 562
    :try_start_4
    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v2, v1, v0}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;Lcom/chartboost/sdk/impl/eg;Lcom/chartboost/sdk/impl/eg;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0

    .line 563
    :catch_1
    move-exception v0

    goto :goto_0

    .line 561
    :catchall_0
    move-exception v1

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    .line 562
    :goto_1
    :try_start_5
    iget-object v3, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v3, v1, v2}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;Lcom/chartboost/sdk/impl/eg;Lcom/chartboost/sdk/impl/eg;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    .line 564
    :goto_2
    throw v0

    .line 563
    :catch_2
    move-exception v1

    goto :goto_2

    .line 561
    :catchall_1
    move-exception v0

    goto :goto_1

    .line 563
    :catch_3
    move-exception v0

    goto :goto_0
.end method

.method public a(II)V
    .locals 0

    .prologue
    .line 748
    return-void
.end method

.method public a(IILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 752
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0, p2, p3}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;ILjava/util/List;)V

    .line 753
    return-void
.end method

.method public a(IJ)V
    .locals 4

    .prologue
    .line 731
    if-nez p1, :cond_1

    .line 732
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    monitor-enter v1

    .line 733
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-wide v2, v0, Lcom/chartboost/sdk/impl/eu;->d:J

    add-long/2addr v2, p2

    iput-wide v2, v0, Lcom/chartboost/sdk/impl/eu;->d:J

    .line 734
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 735
    monitor-exit v1

    .line 744
    :cond_0
    :goto_0
    return-void

    .line 735
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 737
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/eu;->a(I)Lcom/chartboost/sdk/impl/ev;

    move-result-object v1

    .line 738
    if-eqz v1, :cond_0

    .line 739
    monitor-enter v1

    .line 740
    :try_start_1
    invoke-virtual {v1, p2, p3}, Lcom/chartboost/sdk/impl/ev;->b(J)V

    .line 741
    monitor-exit v1

    goto :goto_0

    :catchall_1
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0
.end method

.method public a(ILcom/chartboost/sdk/impl/eg;)V
    .locals 1

    .prologue
    .line 643
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0, p1}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 644
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0, p1, p2}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;ILcom/chartboost/sdk/impl/eg;)V

    .line 651
    :cond_0
    :goto_0
    return-void

    .line 647
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/eu;->b(I)Lcom/chartboost/sdk/impl/ev;

    move-result-object v0

    .line 648
    if-eqz v0, :cond_0

    .line 649
    invoke-virtual {v0, p2}, Lcom/chartboost/sdk/impl/ev;->c(Lcom/chartboost/sdk/impl/eg;)V

    goto :goto_0
.end method

.method public a(ILcom/chartboost/sdk/impl/eg;Lcom/chartboost/sdk/impl/ds;)V
    .locals 4

    .prologue
    .line 712
    invoke-virtual {p3}, Lcom/chartboost/sdk/impl/ds;->e()I

    move-result v0

    if-lez v0, :cond_0

    .line 714
    :cond_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    monitor-enter v2

    .line 715
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/eu;->b(Lcom/chartboost/sdk/impl/eu;Z)Z

    .line 718
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->e(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 719
    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 720
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 721
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 722
    if-le v1, p1, :cond_1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chartboost/sdk/impl/ev;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ev;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 723
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ev;

    sget-object v1, Lcom/chartboost/sdk/impl/eg;->k:Lcom/chartboost/sdk/impl/eg;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ev;->c(Lcom/chartboost/sdk/impl/eg;)V

    .line 724
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 727
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 728
    return-void
.end method

.method public a(ZII)V
    .locals 3

    .prologue
    .line 700
    if-eqz p1, :cond_1

    .line 701
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0, p2}, Lcom/chartboost/sdk/impl/eu;->c(Lcom/chartboost/sdk/impl/eu;I)Lcom/chartboost/sdk/impl/eq;

    move-result-object v0

    .line 702
    if-eqz v0, :cond_0

    .line 703
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/eq;->b()V

    .line 709
    :cond_0
    :goto_0
    return-void

    .line 707
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, p2, p3, v2}, Lcom/chartboost/sdk/impl/eu;->b(Lcom/chartboost/sdk/impl/eu;ZIILcom/chartboost/sdk/impl/eq;)V

    goto :goto_0
.end method

.method public a(ZILcom/chartboost/sdk/impl/dr;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 570
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0, p2}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 571
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0, p2, p3, p4, p1}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;ILcom/chartboost/sdk/impl/dr;IZ)V

    .line 584
    :cond_0
    :goto_0
    return-void

    .line 574
    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0, p2}, Lcom/chartboost/sdk/impl/eu;->a(I)Lcom/chartboost/sdk/impl/ev;

    move-result-object v0

    .line 575
    if-nez v0, :cond_2

    .line 576
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    sget-object v1, Lcom/chartboost/sdk/impl/eg;->c:Lcom/chartboost/sdk/impl/eg;

    invoke-virtual {v0, p2, v1}, Lcom/chartboost/sdk/impl/eu;->a(ILcom/chartboost/sdk/impl/eg;)V

    .line 577
    int-to-long v0, p4

    invoke-interface {p3, v0, v1}, Lcom/chartboost/sdk/impl/dr;->b(J)V

    goto :goto_0

    .line 580
    :cond_2
    invoke-virtual {v0, p3, p4}, Lcom/chartboost/sdk/impl/ev;->a(Lcom/chartboost/sdk/impl/dr;I)V

    .line 581
    if-eqz p1, :cond_0

    .line 582
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ev;->g()V

    goto :goto_0
.end method

.method public a(ZLcom/chartboost/sdk/impl/es;)V
    .locals 8

    .prologue
    const-wide/16 v4, 0x0

    .line 654
    .line 655
    const/4 v0, 0x0

    .line 656
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    monitor-enter v1

    .line 657
    :try_start_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/eu;->f:Lcom/chartboost/sdk/impl/es;

    const/high16 v3, 0x10000

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/es;->d(I)I

    move-result v2

    .line 658
    if-eqz p1, :cond_0

    iget-object v3, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/eu;->f:Lcom/chartboost/sdk/impl/es;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/es;->a()V

    .line 659
    :cond_0
    iget-object v3, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/eu;->f:Lcom/chartboost/sdk/impl/es;

    invoke-virtual {v3, p2}, Lcom/chartboost/sdk/impl/es;->a(Lcom/chartboost/sdk/impl/es;)V

    .line 660
    iget-object v3, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/eu;->a()Lcom/chartboost/sdk/impl/cj;

    move-result-object v3

    sget-object v6, Lcom/chartboost/sdk/impl/cj;->a:Lcom/chartboost/sdk/impl/cj;

    if-ne v3, v6, :cond_1

    .line 661
    invoke-direct {p0}, Lcom/chartboost/sdk/impl/eu$b;->c()V

    .line 663
    :cond_1
    iget-object v3, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/eu;->f:Lcom/chartboost/sdk/impl/es;

    const/high16 v6, 0x10000

    invoke-virtual {v3, v6}, Lcom/chartboost/sdk/impl/es;->d(I)I

    move-result v3

    .line 664
    const/4 v6, -0x1

    if-eq v3, v6, :cond_5

    if-eq v3, v2, :cond_5

    .line 665
    sub-int v2, v3, v2

    int-to-long v2, v2

    .line 666
    iget-object v6, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v6}, Lcom/chartboost/sdk/impl/eu;->g(Lcom/chartboost/sdk/impl/eu;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 667
    iget-object v6, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v6, v2, v3}, Lcom/chartboost/sdk/impl/eu;->a(J)V

    .line 668
    iget-object v6, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;Z)Z

    .line 670
    :cond_2
    iget-object v6, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v6}, Lcom/chartboost/sdk/impl/eu;->e(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    .line 671
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->e(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    iget-object v6, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v6}, Lcom/chartboost/sdk/impl/eu;->e(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v6

    new-array v6, v6, [Lcom/chartboost/sdk/impl/ev;

    invoke-interface {v0, v6}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/ev;

    .line 674
    :cond_3
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 675
    if-eqz v0, :cond_4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_4

    .line 676
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->e(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ev;

    .line 677
    monitor-enter v0

    .line 678
    :try_start_1
    invoke-virtual {v0, v2, v3}, Lcom/chartboost/sdk/impl/ev;->b(J)V

    .line 679
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 674
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    .line 682
    :cond_4
    return-void

    :cond_5
    move-wide v2, v4

    goto :goto_0
.end method

.method public a(ZZIIILjava/util/List;Lcom/chartboost/sdk/impl/ek;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZIII",
            "Ljava/util/List",
            "<",
            "Lcom/chartboost/sdk/impl/ej;",
            ">;",
            "Lcom/chartboost/sdk/impl/ek;",
            ")V"
        }
    .end annotation

    .prologue
    .line 588
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0, p3}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 589
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0, p3, p6, p2}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;ILjava/util/List;Z)V

    .line 640
    :cond_0
    :goto_0
    return-void

    .line 593
    :cond_1
    iget-object v7, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    monitor-enter v7

    .line 595
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->b(Lcom/chartboost/sdk/impl/eu;)Z

    move-result v0

    if-eqz v0, :cond_2

    monitor-exit v7

    goto :goto_0

    .line 628
    :catchall_0
    move-exception v0

    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 597
    :cond_2
    :try_start_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0, p3}, Lcom/chartboost/sdk/impl/eu;->a(I)Lcom/chartboost/sdk/impl/ev;

    move-result-object v0

    .line 599
    if-nez v0, :cond_6

    .line 601
    invoke-virtual {p7}, Lcom/chartboost/sdk/impl/ek;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 602
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    sget-object v1, Lcom/chartboost/sdk/impl/eg;->c:Lcom/chartboost/sdk/impl/eg;

    invoke-virtual {v0, p3, v1}, Lcom/chartboost/sdk/impl/eu;->a(ILcom/chartboost/sdk/impl/eg;)V

    .line 603
    monitor-exit v7

    goto :goto_0

    .line 607
    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/eu;->c(Lcom/chartboost/sdk/impl/eu;)I

    move-result v0

    if-gt p3, v0, :cond_4

    monitor-exit v7

    goto :goto_0

    .line 610
    :cond_4
    rem-int/lit8 v0, p3, 0x2

    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/eu;->d(Lcom/chartboost/sdk/impl/eu;)I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    if-ne v0, v1, :cond_5

    monitor-exit v7

    goto :goto_0

    .line 613
    :cond_5
    new-instance v0, Lcom/chartboost/sdk/impl/ev;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    move v1, p3

    move v3, p1

    move v4, p2

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/chartboost/sdk/impl/ev;-><init>(ILcom/chartboost/sdk/impl/eu;ZZILjava/util/List;)V

    .line 615
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v1, p3}, Lcom/chartboost/sdk/impl/eu;->b(Lcom/chartboost/sdk/impl/eu;I)I

    .line 616
    iget-object v1, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/eu;->e(Lcom/chartboost/sdk/impl/eu;)Ljava/util/Map;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 617
    invoke-static {}, Lcom/chartboost/sdk/impl/eu;->f()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/chartboost/sdk/impl/eu$b$1;

    const-string v3, "OkHttp %s stream %d"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-static {v6}, Lcom/chartboost/sdk/impl/eu;->a(Lcom/chartboost/sdk/impl/eu;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-direct {v2, p0, v3, v4, v0}, Lcom/chartboost/sdk/impl/eu$b$1;-><init>(Lcom/chartboost/sdk/impl/eu$b;Ljava/lang/String;[Ljava/lang/Object;Lcom/chartboost/sdk/impl/ev;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 626
    monitor-exit v7

    goto :goto_0

    .line 628
    :cond_6
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 631
    invoke-virtual {p7}, Lcom/chartboost/sdk/impl/ek;->b()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 632
    sget-object v1, Lcom/chartboost/sdk/impl/eg;->b:Lcom/chartboost/sdk/impl/eg;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ev;->b(Lcom/chartboost/sdk/impl/eg;)V

    .line 633
    iget-object v0, p0, Lcom/chartboost/sdk/impl/eu$b;->a:Lcom/chartboost/sdk/impl/eu;

    invoke-virtual {v0, p3}, Lcom/chartboost/sdk/impl/eu;->b(I)Lcom/chartboost/sdk/impl/ev;

    goto/16 :goto_0

    .line 638
    :cond_7
    invoke-virtual {v0, p6, p7}, Lcom/chartboost/sdk/impl/ev;->a(Ljava/util/List;Lcom/chartboost/sdk/impl/ek;)V

    .line 639
    if-eqz p2, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ev;->g()V

    goto/16 :goto_0
.end method

.method public b()V
    .locals 0

    .prologue
    .line 697
    return-void
.end method
