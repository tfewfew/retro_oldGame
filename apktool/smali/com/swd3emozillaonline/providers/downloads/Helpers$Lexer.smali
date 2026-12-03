.class Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;
.super Ljava/lang/Object;
.source "Helpers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/swd3emozillaonline/providers/downloads/Helpers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Lexer"
.end annotation


# static fields
.field public static final TOKEN_AND_OR:I = 0x3

.field public static final TOKEN_CLOSE_PAREN:I = 0x2

.field public static final TOKEN_COLUMN:I = 0x4

.field public static final TOKEN_COMPARE:I = 0x5

.field public static final TOKEN_END:I = 0x9

.field public static final TOKEN_IS:I = 0x7

.field public static final TOKEN_NULL:I = 0x8

.field public static final TOKEN_OPEN_PAREN:I = 0x1

.field public static final TOKEN_START:I = 0x0

.field public static final TOKEN_VALUE:I = 0x6


# instance fields
.field private final mAllowedColumns:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mChars:[C

.field private mCurrentToken:I

.field private mOffset:I

.field private final mSelection:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;)V
    .locals 4
    .param p1, "selection"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p2, "allowedColumns":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v3, 0x0

    .line 609
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 605
    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 606
    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    .line 610
    iput-object p1, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mSelection:Ljava/lang/String;

    .line 611
    iput-object p2, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mAllowedColumns:Ljava/util/Set;

    .line 612
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mSelection:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mChars:[C

    .line 613
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mSelection:Ljava/lang/String;

    iget-object v1, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mChars:[C

    array-length v1, v1

    iget-object v2, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mChars:[C

    invoke-virtual {v0, v3, v1, v2, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 614
    invoke-virtual {p0}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->advance()V

    .line 615
    return-void
.end method

.method private static final isIdentifierChar(C)Z
    .locals 1
    .param p0, "c"    # C

    .prologue
    .line 769
    const/16 v0, 0x5f

    if-eq p0, v0, :cond_3

    const/16 v0, 0x41

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5a

    if-le p0, v0, :cond_3

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    const/16 v0, 0x7a

    if-le p0, v0, :cond_3

    .line 770
    :cond_1
    const/16 v0, 0x30

    if-lt p0, v0, :cond_2

    const/16 v0, 0x39

    .line 769
    if-le p0, v0, :cond_3

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private static final isIdentifierStart(C)Z
    .locals 1
    .param p0, "c"    # C

    .prologue
    .line 765
    const/16 v0, 0x5f

    if-eq p0, v0, :cond_2

    const/16 v0, 0x41

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5a

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    const/16 v0, 0x7a

    if-le p0, v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public advance()V
    .locals 10

    .prologue
    const/4 v9, 0x6

    const/4 v8, 0x4

    const/16 v7, 0x27

    const/4 v6, 0x5

    const/16 v5, 0x3d

    .line 622
    iget-object v0, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mChars:[C

    .line 625
    .local v0, "chars":[C
    :goto_0
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-ge v3, v4, :cond_0

    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    const/16 v4, 0x20

    if-eq v3, v4, :cond_2

    .line 630
    :cond_0
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-ne v3, v4, :cond_3

    .line 631
    const/16 v3, 0x9

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    .line 756
    :cond_1
    :goto_1
    return-void

    .line 626
    :cond_2
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    goto :goto_0

    .line 636
    :cond_3
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    const/16 v4, 0x28

    if-ne v3, v4, :cond_4

    .line 637
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 638
    const/4 v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    goto :goto_1

    .line 643
    :cond_4
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    const/16 v4, 0x29

    if-ne v3, v4, :cond_5

    .line 644
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 645
    const/4 v3, 0x2

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    goto :goto_1

    .line 650
    :cond_5
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    const/16 v4, 0x3f

    if-ne v3, v4, :cond_6

    .line 651
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 652
    iput v9, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    goto :goto_1

    .line 657
    :cond_6
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    if-ne v3, v5, :cond_7

    .line 658
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 659
    iput v6, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    .line 660
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-ge v3, v4, :cond_1

    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    if-ne v3, v5, :cond_1

    .line 661
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    goto :goto_1

    .line 667
    :cond_7
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    const/16 v4, 0x3e

    if-ne v3, v4, :cond_8

    .line 668
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 669
    iput v6, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    .line 670
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-ge v3, v4, :cond_1

    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    if-ne v3, v5, :cond_1

    .line 671
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    goto :goto_1

    .line 677
    :cond_8
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    const/16 v4, 0x3c

    if-ne v3, v4, :cond_a

    .line 678
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 679
    iput v6, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    .line 680
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-ge v3, v4, :cond_1

    .line 681
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    if-eq v3, v5, :cond_9

    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    const/16 v4, 0x3e

    if-ne v3, v4, :cond_1

    .line 682
    :cond_9
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    goto/16 :goto_1

    .line 688
    :cond_a
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    const/16 v4, 0x21

    if-ne v3, v4, :cond_c

    .line 689
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 690
    iput v6, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    .line 691
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-ge v3, v4, :cond_b

    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    if-ne v3, v5, :cond_b

    .line 692
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    goto/16 :goto_1

    .line 695
    :cond_b
    new-instance v3, Ljava/lang/IllegalArgumentException;

    .line 696
    const-string v4, "Unexpected character after !"

    .line 695
    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 707
    :cond_c
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    invoke-static {v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->isIdentifierStart(C)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 708
    iget v1, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 709
    .local v1, "startOffset":I
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 710
    :goto_2
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-ge v3, v4, :cond_d

    .line 711
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    invoke-static {v3}, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->isIdentifierChar(C)Z

    move-result v3

    if-nez v3, :cond_e

    .line 714
    :cond_d
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mSelection:Ljava/lang/String;

    iget v4, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 715
    .local v2, "word":Ljava/lang/String;
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    sub-int/2addr v3, v1

    if-gt v3, v8, :cond_12

    .line 716
    const-string v3, "IS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 717
    const/4 v3, 0x7

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    goto/16 :goto_1

    .line 712
    .end local v2    # "word":Ljava/lang/String;
    :cond_e
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    goto :goto_2

    .line 720
    .restart local v2    # "word":Ljava/lang/String;
    :cond_f
    const-string v3, "OR"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    const-string v3, "AND"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 721
    :cond_10
    const/4 v3, 0x3

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    goto/16 :goto_1

    .line 724
    :cond_11
    const-string v3, "NULL"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 725
    const/16 v3, 0x8

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    goto/16 :goto_1

    .line 729
    :cond_12
    iget-object v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mAllowedColumns:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 730
    iput v8, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    goto/16 :goto_1

    .line 733
    :cond_13
    new-instance v3, Ljava/lang/IllegalArgumentException;

    .line 734
    const-string v4, "unrecognized column or keyword"

    .line 733
    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 738
    .end local v1    # "startOffset":I
    .end local v2    # "word":Ljava/lang/String;
    :cond_14
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    if-ne v3, v7, :cond_19

    .line 739
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 740
    :goto_3
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-lt v3, v4, :cond_16

    .line 751
    :cond_15
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    array-length v4, v0

    if-ne v3, v4, :cond_18

    .line 752
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "unterminated string"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 741
    :cond_16
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v3, v0, v3

    if-ne v3, v7, :cond_17

    .line 742
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    array-length v4, v0

    if-ge v3, v4, :cond_15

    .line 743
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    aget-char v3, v0, v3

    if-ne v3, v7, :cond_15

    .line 744
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 745
    :cond_17
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    .line 749
    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    goto :goto_3

    .line 754
    :cond_18
    iget v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    .line 755
    iput v9, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    goto/16 :goto_1

    .line 760
    :cond_19
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "illegal character: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 761
    iget v5, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mOffset:I

    aget-char v5, v0, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 760
    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public currentToken()I
    .locals 1

    .prologue
    .line 618
    iget v0, p0, Lcom/swd3emozillaonline/providers/downloads/Helpers$Lexer;->mCurrentToken:I

    return v0
.end method
