.class Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "DateSortedExpandableListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyDataSetObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;


# direct methods
.method private constructor <init>(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;)V
    .locals 0

    .prologue
    .line 71
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;)V
    .locals 0

    .prologue
    .line 71
    invoke-direct {p0, p1}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;-><init>(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 3

    .prologue
    .line 74
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;

    invoke-static {v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->access$0(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;)V

    .line 75
    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter$MyDataSetObserver;->this$0:Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;

    invoke-static {v1}, Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;->access$1(Lcom/swd3emozillaonline/providers/downloads/ui/DateSortedExpandableListAdapter;)Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 78
    return-void

    .line 75
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/DataSetObserver;

    .line 76
    .local v0, "o":Landroid/database/DataSetObserver;
    invoke-virtual {v0}, Landroid/database/DataSetObserver;->onChanged()V

    goto :goto_0
.end method
