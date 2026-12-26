.class public final Lcom/thegwchr/fuzzy/NSRecentDlc;
.super Ljava/lang/Object;
.source "NSRecentDlc.java"


# static fields
.field private static final ACTIVE:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/thegwchr/fuzzy/NSRecentDlc;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private batch:J

.field private final ranks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 5
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/NSRecentDlc;->ACTIVE:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSRecentDlc;->ranks:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/NSRecentDlc;Ljava/lang/String;)J
    .locals 0

    .line 4
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSRecentDlc;->rank(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static end()V
    .locals 1

    .line 9
    sget-object v0, Lcom/thegwchr/fuzzy/NSRecentDlc;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method private static key(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 7
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private rank(Ljava/lang/String;)J
    .locals 2

    .line 12
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSRecentDlc;->ranks:Ljava/util/Map;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSRecentDlc;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public static record(Ljava/lang/String;)V
    .locals 4

    .line 10
    sget-object v0, Lcom/thegwchr/fuzzy/NSRecentDlc;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/NSRecentDlc;

    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    monitor-enter v0

    :try_start_0
    iget-object v1, v0, Lcom/thegwchr/fuzzy/NSRecentDlc;->ranks:Ljava/util/Map;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecentDlc;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iget-wide v2, v0, Lcom/thegwchr/fuzzy/NSRecentDlc;->batch:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public static recordPath(Ljava/nio/file/Path;)V
    .locals 1

    .line 11
    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecentDlc;->record(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized begin()V
    .locals 4

    monitor-enter p0

    .line 8
    :try_start_0
    iget-wide v0, p0, Lcom/thegwchr/fuzzy/NSRecentDlc;->batch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/NSRecentDlc;->batch:J

    sget-object v0, Lcom/thegwchr/fuzzy/NSRecentDlc;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 8
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized label(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 4

    monitor-enter p0

    .line 14
    if-nez p3, :cond_0

    :try_start_0
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSRecentDlc;->rank(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "  [NEW]"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 14
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 14
    :cond_0
    :goto_0
    monitor-exit p0

    return-object p2
.end method

.method public declared-synchronized prioritize(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    monitor-enter p0

    .line 13
    :try_start_0
    new-instance v0, Lcom/thegwchr/fuzzy/NSRecentDlc$1;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/NSRecentDlc$1;-><init>(Lcom/thegwchr/fuzzy/NSRecentDlc;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 13
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
