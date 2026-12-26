.class final Lcom/thegwchr/fuzzy/DepotDownloader;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/DepotDownloader$Verified;,
        Lcom/thegwchr/fuzzy/DepotDownloader$Opener;,
        Lcom/thegwchr/fuzzy/DepotDownloader$Progress;,
        Lcom/thegwchr/fuzzy/DepotDownloader$Item;,
        Lcom/thegwchr/fuzzy/DepotDownloader$Target;,
        Lcom/thegwchr/fuzzy/DepotDownloader$Job;
    }
.end annotation


# static fields
.field private static final ATTEMPTS:I = 0x5

.field static final CHUNK:J = 0x2000000L

.field private static final TAG:Ljava/lang/String; = "GTAVDepot"

.field static final WORKERS:I = 0x6


# instance fields
.field private base:J

.field private volatile failure:Ljava/lang/Exception;

.field private lastReport:J

.field private final opener:Lcom/thegwchr/fuzzy/DepotDownloader$Opener;

.field private final progress:Lcom/thegwchr/fuzzy/DepotDownloader$Progress;

.field private final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/thegwchr/fuzzy/DepotDownloader$Job;",
            ">;"
        }
    .end annotation
.end field

.field private final received:Ljava/util/concurrent/atomic/AtomicLong;

.field private total:J

.field private final verified:Lcom/thegwchr/fuzzy/DepotDownloader$Verified;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/DepotDownloader$Opener;Lcom/thegwchr/fuzzy/DepotDownloader$Progress;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->queue:Ljava/util/ArrayDeque;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->received:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->opener:Lcom/thegwchr/fuzzy/DepotDownloader$Opener;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->progress:Lcom/thegwchr/fuzzy/DepotDownloader$Progress;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->verified:Lcom/thegwchr/fuzzy/DepotDownloader$Verified;

    return-void
.end method

.method public static synthetic a(Lcom/thegwchr/fuzzy/DepotDownloader;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/DepotDownloader;->work()V

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/DepotDownloader;)Lcom/thegwchr/fuzzy/DepotDownloader$Verified;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->verified:Lcom/thegwchr/fuzzy/DepotDownloader$Verified;

    return-object p0
.end method

.method private fetch(Lcom/thegwchr/fuzzy/DepotDownloader$Job;[B)V
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    iget-object v4, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->target:Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    iget v0, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->chunk:I

    invoke-virtual {v4, v0}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->start(I)J

    move-result-wide v5

    iget v0, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->chunk:I

    invoke-virtual {v4, v0}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->end(I)J

    move-result-wide v7

    const/4 v0, 0x0

    const/4 v10, 0x0

    :goto_0
    const/4 v11, 0x5

    if-ge v10, v11, :cond_a

    iget-object v11, v1, Lcom/thegwchr/fuzzy/DepotDownloader;->failure:Ljava/lang/Exception;

    if-nez v11, :cond_a

    iget-object v0, v1, Lcom/thegwchr/fuzzy/DepotDownloader;->opener:Lcom/thegwchr/fuzzy/DepotDownloader$Opener;

    iget-object v11, v4, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object v11, v11, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->url:Ljava/net/URL;

    invoke-interface {v0, v11}, Lcom/thegwchr/fuzzy/DepotDownloader$Opener;->open(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object v11

    const-wide/16 v12, 0x0

    cmp-long v0, v5, v12

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, v4, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-wide v14, v0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v0, v7, v14

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_10

    :catch_0
    move-exception v0

    move-wide/from16 v18, v5

    move-wide/from16 v23, v7

    move/from16 v20, v10

    :goto_1
    const/4 v15, 0x0

    goto/16 :goto_f

    :cond_0
    const/4 v0, 0x0

    :goto_2
    const-string v12, "-"

    if-nez v0, :cond_1

    :try_start_1
    const-string v13, "Range"

    const-wide/16 v18, 0x1

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "bytes="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move/from16 v20, v10

    sub-long v9, v7, v18

    :try_start_2
    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v13, v9}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catch_1
    move-exception v0

    :goto_3
    move-wide/from16 v18, v5

    move-wide/from16 v23, v7

    const-wide/16 v12, 0x0

    goto :goto_1

    :catch_2
    move-exception v0

    move/from16 v20, v10

    goto :goto_3

    :cond_1
    move/from16 v20, v10

    const-wide/16 v18, 0x1

    :goto_4
    :try_start_3
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9

    const/16 v10, 0xce

    if-eqz v0, :cond_3

    const/16 v0, 0xc8

    if-eq v9, v0, :cond_4

    if-ne v9, v10, :cond_2

    goto :goto_5

    :cond_2
    move-wide/from16 v18, v5

    move-wide/from16 v23, v7

    const/4 v15, 0x0

    goto/16 :goto_e

    :cond_3
    if-ne v9, v10, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "bytes "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long v12, v7, v18

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, "/"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v4, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-wide v12, v10, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v10, "Content-Range"

    invoke-virtual {v11, v10}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_4
    :goto_5
    invoke-virtual {v11}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-wide/16 v12, 0x0

    :goto_6
    :try_start_4
    invoke-virtual {v9, v3}, Ljava/io/InputStream;->read([B)I

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    const/4 v10, -0x1

    if-eq v0, v10, :cond_7

    move-wide/from16 v18, v5

    int-to-long v5, v0

    add-long v16, v12, v5

    sub-long v21, v7, v18

    cmp-long v10, v16, v21

    if-gtz v10, :cond_6

    const/4 v15, 0x0

    :try_start_5
    invoke-static {v3, v15, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    add-long v21, v18, v12

    move-wide/from16 v23, v7

    move-wide/from16 v7, v21

    :goto_7
    :try_start_6
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v10, :cond_5

    :try_start_7
    iget-object v10, v4, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->channel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v10, v0, v7, v8}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;J)I

    move-result v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move-wide/from16 v21, v7

    int-to-long v7, v10

    add-long v7, v21, v7

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v5, v0

    const/4 v15, 0x0

    goto/16 :goto_b

    :cond_5
    :try_start_8
    iget-object v0, v1, Lcom/thegwchr/fuzzy/DepotDownloader;->received:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    const/4 v15, 0x0

    :try_start_9
    invoke-direct {v1, v15}, Lcom/thegwchr/fuzzy/DepotDownloader;->report(Z)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-wide/from16 v12, v16

    move-wide/from16 v5, v18

    move-wide/from16 v7, v23

    goto :goto_6

    :catchall_2
    move-exception v0

    :goto_8
    move-object v5, v0

    move-wide/from16 v12, v16

    goto :goto_b

    :catchall_3
    move-exception v0

    const/4 v15, 0x0

    goto :goto_8

    :catchall_4
    move-exception v0

    :goto_9
    const/4 v15, 0x0

    :goto_a
    move-object v5, v0

    goto :goto_b

    :catchall_5
    move-exception v0

    move-wide/from16 v23, v7

    goto :goto_a

    :cond_6
    move-wide/from16 v23, v7

    const/4 v15, 0x0

    :try_start_a
    new-instance v0, Ljava/io/IOException;

    const-string v5, "Download exceeds declared size"

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :catchall_6
    move-exception v0

    goto :goto_a

    :cond_7
    move-wide/from16 v18, v5

    move-wide/from16 v23, v7

    const/4 v15, 0x0

    :try_start_b
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    sub-long v7, v23, v18

    cmp-long v0, v12, v7

    if-nez v0, :cond_8

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    :cond_8
    :try_start_c
    new-instance v0, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Incomplete download of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v4, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object v6, v6, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_3
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    :catch_3
    move-exception v0

    goto :goto_f

    :catchall_7
    move-exception v0

    move-wide/from16 v18, v5

    move-wide/from16 v23, v7

    goto :goto_9

    :goto_b
    if-eqz v9, :cond_9

    :try_start_d
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    goto :goto_c

    :catchall_8
    move-exception v0

    :try_start_e
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_c
    throw v5
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    :catch_4
    move-exception v0

    move-wide/from16 v18, v5

    move-wide/from16 v23, v7

    const/4 v15, 0x0

    :goto_d
    const-wide/16 v12, 0x0

    goto :goto_f

    :goto_e
    :try_start_f
    new-instance v0, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unexpected download response "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v4, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object v6, v6, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_5
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    :catch_5
    move-exception v0

    goto :goto_d

    :goto_f
    :try_start_10
    iget-object v5, v1, Lcom/thegwchr/fuzzy/DepotDownloader;->received:Ljava/util/concurrent/atomic/AtomicLong;

    neg-long v6, v12

    invoke-virtual {v5, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    const-string v5, "GTAVDepot"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v4, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object v7, v7, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " chunk "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->chunk:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " attempt "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v20, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ": "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v5, 0x4

    move/from16 v9, v20

    invoke-static {v9, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const-wide/16 v8, 0x3e8

    shl-long v5, v8, v5

    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    move v10, v7

    move-wide/from16 v5, v18

    move-wide/from16 v7, v23

    goto/16 :goto_0

    :goto_10
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    :cond_a
    if-eqz v0, :cond_b

    goto :goto_11

    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Download stopped"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_11
    throw v0
.end method

.method private next()Lcom/thegwchr/fuzzy/DepotDownloader$Job;
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->queue:Ljava/util/ArrayDeque;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->failure:Ljava/lang/Exception;

    if-eqz v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/thegwchr/fuzzy/DepotDownloader$Job;

    :goto_0
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private report(Z)V
    .locals 6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    monitor-enter p0

    if-nez p1, :cond_0

    :try_start_0
    iget-wide v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->lastReport:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long p1, v2, v4

    if-gez p1, :cond_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    iput-wide v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->lastReport:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->progress:Lcom/thegwchr/fuzzy/DepotDownloader$Progress;

    iget-wide v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->total:J

    iget-wide v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->base:J

    iget-object v4, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->received:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->total:J

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/DepotDownloader$Progress;->report(JJ)V

    return-void

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private work()V
    .locals 4

    const/high16 v0, 0x40000

    new-array v0, v0, [B

    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/DepotDownloader;->next()Lcom/thegwchr/fuzzy/DepotDownloader$Job;

    move-result-object v1

    if-eqz v1, :cond_2

    :try_start_0
    invoke-direct {p0, v1, v0}, Lcom/thegwchr/fuzzy/DepotDownloader;->fetch(Lcom/thegwchr/fuzzy/DepotDownloader$Job;[B)V

    iget-object v2, v1, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->target:Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    iget v3, v1, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->chunk:I

    invoke-virtual {v2, v3}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->finished(I)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v1, v1, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->target:Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    invoke-virtual {v1}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->complete()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->queue:Ljava/util/ArrayDeque;

    monitor-enter v1

    :try_start_1
    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->failure:Ljava/lang/Exception;

    if-nez v2, :cond_1

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->failure:Ljava/lang/Exception;

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_1
    :goto_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p0, "GTAVDepot"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopped: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :goto_2
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_2
    return-void
.end method


# virtual methods
.method download(Ljava/util/List;JJ)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/DepotDownloader$Item;",
            ">;JJ)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iput-wide p2, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->base:J

    iput-wide p4, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->total:J

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 p3, 0x0

    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    const-wide/16 v0, 0x0

    :cond_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_2

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    new-instance v2, Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    invoke-direct {v2, p0, p5}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;-><init>(Lcom/thegwchr/fuzzy/DepotDownloader;Lcom/thegwchr/fuzzy/DepotDownloader$Item;)V

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->open()V

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move p5, p3

    :goto_0
    iget v3, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunks:I

    if-ge p5, v3, :cond_0

    iget-object v3, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    aget-boolean v3, v3, p5

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->received:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2, p5}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->end(I)J

    move-result-wide v4

    invoke-virtual {v2, p5}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->start(I)J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    goto :goto_1

    :catchall_0
    move-exception p0

    goto/16 :goto_9

    :cond_1
    iget-object v3, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->queue:Ljava/util/ArrayDeque;

    new-instance v4, Lcom/thegwchr/fuzzy/DepotDownloader$Job;

    invoke-direct {v4, v2, p5}, Lcom/thegwchr/fuzzy/DepotDownloader$Job;-><init>(Lcom/thegwchr/fuzzy/DepotDownloader$Target;I)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, p5}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->end(I)J

    move-result-wide v3

    invoke-virtual {v2, p5}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->start(I)J

    move-result-wide v5

    sub-long/2addr v3, v5

    add-long/2addr v0, v3

    :goto_1
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_3

    const/4 p4, 0x0

    goto :goto_2

    :cond_3
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object p4, p4, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {p4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p4

    :goto_2
    if-eqz p4, :cond_5

    invoke-virtual {p4}, Ljava/io/File;->getUsableSpace()J

    move-result-wide p4

    cmp-long p4, p4, v0

    if-ltz p4, :cond_4

    goto :goto_3

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Not enough free space"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_3
    const-string p4, "GTAVDepot"

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " files, "

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->size()I

    move-result p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " chunks ("

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    invoke-virtual {p5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " MB) on "

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x6

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " connections"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p4, p5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p4

    move p5, p3

    :goto_4
    if-ge p5, p4, :cond_6

    invoke-virtual {p2, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p5, p5, 0x1

    check-cast v0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->hashContiguous()V

    goto :goto_4

    :cond_6
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p4

    move p5, p3

    :cond_7
    :goto_5
    if-ge p5, p4, :cond_8

    invoke-virtual {p2, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p5, p5, 0x1

    check-cast v0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    iget v1, v0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->remaining:I

    if-nez v1, :cond_7

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->complete()V

    goto :goto_5

    :cond_8
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    move p5, p3

    :goto_6
    if-ge p5, p1, :cond_9

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/thegwchr/fuzzy/e;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/e;-><init>(Lcom/thegwchr/fuzzy/DepotDownloader;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "depot-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    add-int/lit8 p5, p5, 0x1

    goto :goto_6

    :cond_9
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p1

    move p5, p3

    :goto_7
    if-ge p5, p1, :cond_a

    invoke-virtual {p4, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p5, p5, 0x1

    check-cast v0, Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V

    goto :goto_7

    :cond_a
    iget-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->failure:Ljava/lang/Exception;

    if-nez p1, :cond_c

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/DepotDownloader;->report(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p0

    :goto_8
    if-ge p3, p0, :cond_b

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    add-int/lit8 p3, p3, 0x1

    check-cast p1, Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->close()V

    goto :goto_8

    :cond_b
    return-void

    :cond_c
    :try_start_1
    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader;->failure:Ljava/lang/Exception;

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_9
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_a
    if-ge p3, p1, :cond_d

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    add-int/lit8 p3, p3, 0x1

    check-cast p4, Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    invoke-virtual {p4}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->close()V

    goto :goto_a

    :cond_d
    throw p0
.end method
