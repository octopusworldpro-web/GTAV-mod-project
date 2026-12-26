.class final Lcom/thegwchr/fuzzy/NSDlcComparator;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field private cache:Ljava/util/HashMap;

.field private date:I

.field private store:Lcom/thegwchr/fuzzy/NSDlcStore;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/NSDlcStore;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSDlcComparator;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    iput p2, p0, Lcom/thegwchr/fuzzy/NSDlcComparator;->date:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSDlcComparator;->cache:Ljava/util/HashMap;

    return-void
.end method

.method private timestamp(Ljava/lang/String;)J
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSDlcComparator;->cache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSDlcComparator;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    iget v2, p0, Lcom/thegwchr/fuzzy/NSDlcComparator;->date:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    invoke-virtual {v1, p1}, Lcom/thegwchr/fuzzy/NSDlcStore;->nsSize(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1, p1}, Lcom/thegwchr/fuzzy/NSDlcStore;->nsDate(Ljava/lang/String;)J

    move-result-wide v2

    :goto_0
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    return-wide v2
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 6

    check-cast p1, Ljava/util/Map$Entry;

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget v2, p0, Lcom/thegwchr/fuzzy/NSDlcComparator;->date:I

    if-eqz v2, :cond_0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSDlcComparator;->timestamp(Ljava/lang/String;)J

    move-result-wide v2

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/NSDlcComparator;->timestamp(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v2

    if-eqz v2, :cond_0

    return v2

    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    return v2
.end method
