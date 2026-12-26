.class final Lcom/thegwchr/fuzzy/Achievements$Record;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/Achievements;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Record"
.end annotation


# instance fields
.field lastAccount:J

.field final unlocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[J>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/Achievements$Record;->unlocks:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/thegwchr/fuzzy/Achievements$1;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/Achievements$Record;-><init>()V

    return-void
.end method


# virtual methods
.method of(J)Landroid/util/SparseArray;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Landroid/util/SparseArray<",
            "Lcom/thegwchr/fuzzy/Achievements$Unlock;",
            ">;"
        }
    .end annotation

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/Achievements$Record;->unlocks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    const/4 v2, 0x2

    aget-wide v2, v1, v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1

    cmp-long v2, v2, p1

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    aget-wide v6, v1, v2

    long-to-int v3, v6

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    const/4 v6, 0x1

    if-eqz v3, :cond_2

    aget-wide v7, v1, v6

    iget-wide v9, v3, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    cmp-long v3, v7, v9

    if-gez v3, :cond_0

    :cond_2
    aget-wide v7, v1, v2

    long-to-int v3, v7

    new-instance v9, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    long-to-int v7, v7

    aget-wide v10, v1, v6

    const/4 v8, 0x3

    aget-wide v12, v1, v8

    cmp-long v1, v12, v4

    if-eqz v1, :cond_3

    move v2, v6

    :cond_3
    invoke-direct {v9, v7, v10, v11, v2}, Lcom/thegwchr/fuzzy/Achievements$Unlock;-><init>(IJZ)V

    invoke-virtual {v0, v3, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method unclaimed()Z
    .locals 4

    iget-object p0, p0, Lcom/thegwchr/fuzzy/Achievements$Record;->unlocks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    const/4 v1, 0x2

    aget-wide v0, v0, v1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
