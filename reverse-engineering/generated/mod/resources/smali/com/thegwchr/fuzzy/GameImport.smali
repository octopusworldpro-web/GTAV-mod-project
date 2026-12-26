.class final Lcom/thegwchr/fuzzy/GameImport;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/GameImport$Result;,
        Lcom/thegwchr/fuzzy/GameImport$Progress;,
        Lcom/thegwchr/fuzzy/GameImport$Depot;,
        Lcom/thegwchr/fuzzy/GameImport$Doc;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GTAVImport"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static countMissing(Ljava/util/Map;Lcom/thegwchr/fuzzy/GameImport$Result;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/GameImport$Depot;",
            ">;",
            "Lcom/thegwchr/fuzzy/GameImport$Result;",
            ")V"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/GameImport$Depot;

    iget-boolean v1, v0, Lcom/thegwchr/fuzzy/GameImport$Depot;->handled:Z

    if-nez v1, :cond_0

    iget-boolean v0, v0, Lcom/thegwchr/fuzzy/GameImport$Depot;->rejected:Z

    if-eqz v0, :cond_1

    iget v0, p1, Lcom/thegwchr/fuzzy/GameImport$Result;->rejected:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/thegwchr/fuzzy/GameImport$Result;->rejected:I

    goto :goto_0

    :cond_1
    iget v0, p1, Lcom/thegwchr/fuzzy/GameImport$Result;->missing:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/thegwchr/fuzzy/GameImport$Result;->missing:I

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static depot(Lorg/json/JSONArray;Ljava/io/File;)Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/GameImport$Depot;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "path"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v4, Lcom/thegwchr/fuzzy/GameImport$Depot;

    const-string v3, "bytes"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    const-string v3, "sha256"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v4 .. v9}, Lcom/thegwchr/fuzzy/GameImport$Depot;-><init>(Ljava/lang/String;JLjava/lang/String;Ljava/io/File;)V

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid asset path"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-object v0
.end method

.method static fromFolder(Landroid/content/Context;Landroid/net/Uri;Lorg/json/JSONArray;Ljava/io/File;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Progress;)Lcom/thegwchr/fuzzy/GameImport$Result;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v5, p5

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    invoke-static/range {p2 .. p3}, Lcom/thegwchr/fuzzy/GameImport;->depot(Lorg/json/JSONArray;Ljava/io/File;)Ljava/util/Map;

    move-result-object v11

    new-instance v4, Lcom/thegwchr/fuzzy/GameImport$Result;

    invoke-direct {v4}, Lcom/thegwchr/fuzzy/GameImport$Result;-><init>()V

    invoke-static {v11}, Lcom/thegwchr/fuzzy/GameImport;->total(Ljava/util/Map;)J

    move-result-wide v8

    move-object/from16 v3, p4

    invoke-static {v11, v3, v4}, Lcom/thegwchr/fuzzy/GameImport;->skipVerified(Ljava/util/Map;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Result;)J

    move-result-wide v0

    invoke-interface {v5, v0, v1, v8, v9}, Lcom/thegwchr/fuzzy/GameImport$Progress;->report(JJ)V

    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v2, p1

    invoke-static {v10, v2}, Lcom/thegwchr/fuzzy/GameImport;->list(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v11, v7}, Lcom/thegwchr/fuzzy/GameImport;->match(Ljava/util/Map;Ljava/lang/String;)Lcom/thegwchr/fuzzy/GameImport$Depot;

    move-result-object v7

    if-eqz v7, :cond_1

    iget-boolean v13, v7, Lcom/thegwchr/fuzzy/GameImport$Depot;->handled:Z

    if-nez v13, :cond_1

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/thegwchr/fuzzy/GameImport$Doc;

    iget-wide v13, v13, Lcom/thegwchr/fuzzy/GameImport$Doc;->size:J

    const-wide/16 v15, 0x0

    cmp-long v13, v13, v15

    if-ltz v13, :cond_0

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/thegwchr/fuzzy/GameImport$Doc;

    iget-wide v13, v13, Lcom/thegwchr/fuzzy/GameImport$Doc;->size:J

    move-wide/from16 p2, v0

    iget-wide v0, v7, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    cmp-long v0, v13, v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_0
    move-wide/from16 p2, v0

    :goto_1
    iget-object v0, v7, Lcom/thegwchr/fuzzy/GameImport$Depot;->path:Ljava/lang/String;

    new-instance v1, Lcom/thegwchr/fuzzy/k;

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/k;-><init>()V

    invoke-interface {v12, v0, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/GameImport$Doc;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    move-wide/from16 p2, v0

    :cond_2
    :goto_2
    move-wide/from16 v0, p2

    goto :goto_0

    :cond_3
    move-wide/from16 p2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "folder: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v12}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " depot files found"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GTAVImport"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v0, 0x100000

    new-array v2, v0, [B

    invoke-interface {v11}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move-wide/from16 v6, p2

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/GameImport$Depot;

    iget-boolean v1, v0, Lcom/thegwchr/fuzzy/GameImport$Depot;->handled:Z

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    iget-object v1, v0, Lcom/thegwchr/fuzzy/GameImport$Depot;->path:Ljava/lang/String;

    invoke-interface {v12, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_5

    goto :goto_3

    :cond_5
    iget-object v14, v0, Lcom/thegwchr/fuzzy/GameImport$Depot;->target:Ljava/io/File;

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14}, Lcom/thegwchr/fuzzy/GameImport$Progress;->file(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/GameImport$Doc;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/GameImport$Doc;->uri:Landroid/net/Uri;

    invoke-virtual {v10, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_7

    :try_start_0
    invoke-static/range {v0 .. v9}, Lcom/thegwchr/fuzzy/GameImport;->install(Lcom/thegwchr/fuzzy/GameImport$Depot;Ljava/io/InputStream;[BLcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Result;Lcom/thegwchr/fuzzy/GameImport$Progress;JJ)Z

    move-result v15

    if-eqz v15, :cond_6

    iget-wide v14, v0, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-long/2addr v6, v14

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_5

    :cond_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    move-object/from16 v3, p4

    goto :goto_4

    :cond_7
    :try_start_1
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot open "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/GameImport$Depot;->path:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_5
    if-eqz v1, :cond_8

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_6
    throw v2

    :cond_9
    :goto_7
    move-object/from16 v3, p4

    goto :goto_3

    :cond_a
    invoke-static {v11, v4}, Lcom/thegwchr/fuzzy/GameImport;->countMissing(Ljava/util/Map;Lcom/thegwchr/fuzzy/GameImport$Result;)V

    invoke-interface {v5, v6, v7, v8, v9}, Lcom/thegwchr/fuzzy/GameImport$Progress;->report(JJ)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/GameImport;->log(Lcom/thegwchr/fuzzy/GameImport$Result;)V

    return-object v4
.end method

.method static fromZip(Landroid/content/Context;Landroid/net/Uri;Lorg/json/JSONArray;Ljava/io/File;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Progress;)Lcom/thegwchr/fuzzy/GameImport$Result;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v5, p5

    invoke-static/range {p2 .. p3}, Lcom/thegwchr/fuzzy/GameImport;->depot(Lorg/json/JSONArray;Ljava/io/File;)Ljava/util/Map;

    move-result-object v10

    new-instance v4, Lcom/thegwchr/fuzzy/GameImport$Result;

    invoke-direct {v4}, Lcom/thegwchr/fuzzy/GameImport$Result;-><init>()V

    invoke-static {v10}, Lcom/thegwchr/fuzzy/GameImport;->total(Ljava/util/Map;)J

    move-result-wide v8

    move-object/from16 v3, p4

    invoke-static {v10, v3, v4}, Lcom/thegwchr/fuzzy/GameImport;->skipVerified(Ljava/util/Map;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Result;)J

    move-result-wide v0

    invoke-interface {v5, v0, v1, v8, v9}, Lcom/thegwchr/fuzzy/GameImport$Progress;->report(JJ)V

    const/high16 v2, 0x100000

    new-array v6, v2, [B

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    move-object/from16 v11, p1

    invoke-virtual {v7, v11}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v11

    if-eqz v11, :cond_6

    move-wide v12, v0

    :try_start_0
    new-instance v1, Ljava/util/zip/ZipInputStream;

    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, v11, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v1, v0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    :goto_0
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_1
    move-object v2, v6

    move-wide v6, v12

    goto :goto_4

    :cond_1
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Lcom/thegwchr/fuzzy/GameImport;->match(Ljava/util/Map;Ljava/lang/String;)Lcom/thegwchr/fuzzy/GameImport$Depot;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-boolean v7, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->handled:Z

    if-nez v7, :cond_0

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v14

    const-wide/16 v16, 0x0

    cmp-long v7, v14, v16

    if-ltz v7, :cond_2

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v14

    move-object/from16 p0, v1

    iget-wide v0, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    cmp-long v0, v14, v0

    if-eqz v0, :cond_3

    move-object/from16 v1, p0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v1, v0

    goto :goto_5

    :cond_2
    move-object/from16 p0, v1

    :cond_3
    iget-object v0, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->target:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcom/thegwchr/fuzzy/GameImport$Progress;->file(Ljava/lang/String;)V

    move-object/from16 v1, p0

    move-object v0, v2

    move-object v2, v6

    move-wide v6, v12

    invoke-static/range {v0 .. v9}, Lcom/thegwchr/fuzzy/GameImport;->install(Lcom/thegwchr/fuzzy/GameImport$Depot;Ljava/io/InputStream;[BLcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Result;Lcom/thegwchr/fuzzy/GameImport$Progress;JJ)Z

    move-result v12

    if-eqz v12, :cond_4

    iget-wide v12, v0, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-long/2addr v12, v6

    goto :goto_2

    :cond_4
    move-wide v12, v6

    :goto_2
    move-object/from16 v3, p4

    :goto_3
    move-object v6, v2

    goto :goto_0

    :goto_4
    move-object/from16 v3, p4

    move-wide v12, v6

    goto :goto_3

    :cond_5
    move-wide v6, v12

    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    invoke-static {v10, v4}, Lcom/thegwchr/fuzzy/GameImport;->countMissing(Ljava/util/Map;Lcom/thegwchr/fuzzy/GameImport$Result;)V

    invoke-interface {v5, v6, v7, v8, v9}, Lcom/thegwchr/fuzzy/GameImport$Progress;->report(JJ)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/GameImport;->log(Lcom/thegwchr/fuzzy/GameImport$Result;)V

    return-object v4

    :cond_6
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot open the zip"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_5
    if-eqz v11, :cond_7

    :try_start_2
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_6
    throw v1
.end method

.method private static install(Lcom/thegwchr/fuzzy/GameImport$Depot;Ljava/io/InputStream;[BLcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Result;Lcom/thegwchr/fuzzy/GameImport$Progress;JJ)Z
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p2

    move-object/from16 v1, p4

    const-string v2, "Cannot remove "

    const-string v3, "GTAVImport"

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->target:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot create "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-virtual {v4}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    cmp-long v5, v5, v7

    if-ltz v5, :cond_a

    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->target:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->sha:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".fuzzy-import"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    :try_start_0
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v7, 0x0

    :goto_1
    :try_start_1
    invoke-virtual/range {p1 .. p2}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    const/4 v11, 0x0

    if-eq v9, v10, :cond_3

    int-to-long v12, v9

    add-long/2addr v7, v12

    iget-wide v12, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    cmp-long v10, v7, v12

    if-lez v10, :cond_2

    const-wide/16 v7, -0x1

    goto :goto_2

    :cond_2
    invoke-virtual {v6, v0, v11, v9}, Ljava/io/FileOutputStream;->write([BII)V

    invoke-virtual {v4, v0, v11, v9}, Ljava/security/MessageDigest;->update([BII)V

    add-long v9, p6, v7

    move-object/from16 v11, p5

    move-wide/from16 v12, p8

    invoke-interface {v11, v9, v10, v12, v13}, Lcom/thegwchr/fuzzy/GameImport$Progress;->report(JJ)V

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_5

    :cond_3
    :goto_2
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v4

    array-length v6, v4

    move v9, v11

    :goto_3
    if-ge v9, v6, :cond_4

    aget-byte v10, v4, v9

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v13, "%02x"

    and-int/lit16 v10, v10, 0xff

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v12, v13, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object p0, v0

    goto/16 :goto_7

    :cond_4
    iget-wide v9, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    cmp-long v4, v7, v9

    const/4 v6, 0x1

    if-nez v4, :cond_7

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->sha:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->target:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/system/Os;->rename(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->path:Ljava/lang/String;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->target:Ljava/io/File;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->sha:Ljava/lang/String;

    move-object/from16 v8, p3

    invoke-virtual {v8, v0, v4, v7}, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;->remember(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    iput-boolean v6, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->handled:Z

    iget p0, v1, Lcom/thegwchr/fuzzy/GameImport$Result;->imported:I

    add-int/2addr p0, v6

    iput p0, v1, Lcom/thegwchr/fuzzy/GameImport$Result;->imported:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return v6

    :cond_7
    :goto_4
    :try_start_3
    iput-boolean v6, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->rejected:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->path:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": does not match this release"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_8

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    return v11

    :goto_5
    :try_start_4
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_7
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    throw p0

    :cond_a
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Not enough free space"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static list(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/util/Map;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "Landroid/net/Uri;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/GameImport$Doc;",
            ">;"
        }
    .end annotation

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    new-instance v3, Ljava/util/ArrayDeque;

    invoke-direct {v3}, Ljava/util/ArrayDeque;-><init>()V

    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    const-string v4, ""

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    const-string v0, "mime_type"

    const-string v4, "_size"

    const-string v5, "document_id"

    const-string v6, "_display_name"

    filled-new-array {v5, v6, v0, v4}, [Ljava/lang/String;

    move-result-object v9

    :goto_0
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, [Ljava/lang/String;

    const/4 v0, 0x0

    aget-object v5, v4, v0

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    aget-object v5, v4, v0

    invoke-static {p1, v5}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v5, 0x1

    const/4 v10, 0x0

    move-object v7, p0

    :try_start_0
    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    if-eqz p0, :cond_3

    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x2

    invoke-interface {p0, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v12, v4, v5

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v11, "vnd.android.document/directory"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v6, v0

    goto :goto_3

    :cond_1
    new-instance v10, Lcom/thegwchr/fuzzy/GameImport$Doc;

    invoke-static {p1, v6}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    const/4 v11, 0x3

    invoke-interface {p0, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v12

    if-eqz v12, :cond_2

    const-wide/16 v11, -0x1

    goto :goto_2

    :cond_2
    invoke-interface {p0, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    :goto_2
    invoke-direct {v10, v6, v11, v12}, Lcom/thegwchr/fuzzy/GameImport$Doc;-><init>(Landroid/net/Uri;J)V

    invoke-interface {v1, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :goto_3
    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_3
    invoke-virtual {v6, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v6

    :catch_0
    move-exception v0

    move-object p0, v0

    goto :goto_5

    :cond_3
    if-eqz p0, :cond_4

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_6

    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "listing "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v4, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GTAVImport"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_6
    move-object p0, v7

    goto/16 :goto_0

    :cond_5
    return-object v1
.end method

.method private static log(Lcom/thegwchr/fuzzy/GameImport$Result;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "imported "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/thegwchr/fuzzy/GameImport$Result;->imported:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", already there "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/thegwchr/fuzzy/GameImport$Result;->alreadyThere:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", missing "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/thegwchr/fuzzy/GameImport$Result;->missing:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rejected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/thegwchr/fuzzy/GameImport$Result;->rejected:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GTAVImport"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static match(Ljava/util/Map;Ljava/lang/String;)Lcom/thegwchr/fuzzy/GameImport$Depot;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/GameImport$Depot;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/thegwchr/fuzzy/GameImport$Depot;"
        }
    .end annotation

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_1
    if-ltz v0, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/GameImport$Depot;

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_2

    const/4 v0, -0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static skipVerified(Ljava/util/Map;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Result;)J
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/GameImport$Depot;",
            ">;",
            "Lcom/thegwchr/fuzzy/DepotDownloader$Verified;",
            "Lcom/thegwchr/fuzzy/GameImport$Result;",
            ")J"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/GameImport$Depot;

    iget-object v4, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->path:Ljava/lang/String;

    iget-object v5, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->target:Ljava/io/File;

    iget-wide v6, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    iget-object v8, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->sha:Ljava/lang/String;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;->known(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->handled:Z

    iget v4, p2, Lcom/thegwchr/fuzzy/GameImport$Result;->alreadyThere:I

    add-int/2addr v4, p1

    iput v4, p2, Lcom/thegwchr/fuzzy/GameImport$Result;->alreadyThere:I

    iget-wide v4, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    add-long/2addr v0, v4

    :cond_0
    move-object p1, v3

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method private static total(Ljava/util/Map;)J
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/GameImport$Depot;",
            ">;)J"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/GameImport$Depot;

    iget-wide v2, v2, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method
