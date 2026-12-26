.class final Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;
.super Ljava/lang/Object;
.source "NSArchiveImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSArchiveImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Scan"
.end annotation


# instance fields
.field final budget:Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;

.field final dir:Ljava/nio/file/Path;

.field final groups:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/NSArchiveImport$Group;",
            ">;"
        }
    .end annotation
.end field

.field final metas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation
.end field

.field final notes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation
.end field

.field ready:Z

.field vehicleMeta:Z


# direct methods
.method constructor <init>(Ljava/nio/file/Path;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->budget:Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->groups:Ljava/util/Map;

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->metas:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->notes:Ljava/util/List;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->dir:Ljava/nio/file/Path;

    return-void
.end method


# virtual methods
.method save(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Ljava/nio/file/Path;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->budget:Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;

    iget-wide v2, v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->n:J

    const-wide v4, 0x80000000L

    sub-long/2addr v4, v2

    cmp-long v0, v0, v4

    if-gtz v0, :cond_6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->dir:Ljava/nio/file/Path;

    const-string v1, ".bin"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/nio/file/attribute/FileAttribute;

    const-string v4, "entry-"

    invoke-static {v0, v4, v1, v3}, Ljava/nio/file/Files;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {p1, p2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    :try_start_0
    new-array v1, v2, [Ljava/nio/file/OpenOption;

    invoke-static {v0, v1}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->budget:Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;

    invoke-static {p1, v1, v2}, Lcom/thegwchr/fuzzy/NSArchiveImport;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_1
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-ltz p1, :cond_3

    invoke-static {v0}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v1

    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide p1

    cmp-long p1, v1, p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Incomplete ZIP entry"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    return-object v0

    :catchall_0
    move-exception p2

    if-eqz v1, :cond_4

    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_5

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw p2

    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Archive expands beyond 2 GiB"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method scan(Ljava/nio/file/Path;Ljava/lang/String;I)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    move-object/from16 v1, p0

    move/from16 v0, p3

    const/4 v2, 0x3

    if-gt v0, v2, :cond_f

    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-interface/range {p1 .. p1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    iget-object v5, v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->budget:Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;

    invoke-virtual {v5}, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->entry()V

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSArchiveImport;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2f

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v8, p2

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v9, 0x0

    if-ltz v6, :cond_2

    add-int/lit8 v10, v6, 0x1

    invoke-virtual {v5, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    :cond_2
    const-string v10, ""

    :goto_1
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "dlc.rpf"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v10, 0x1

    if-eqz v6, :cond_3

    iput-boolean v10, v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->ready:Z

    goto :goto_0

    :cond_3
    const-string v6, ".zip"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_d

    const-string v6, ".oiv"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto/16 :goto_4

    :cond_4
    const-string v6, "vehicles.meta"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    iput-boolean v10, v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->vehicleMeta:Z

    goto :goto_0

    :cond_5
    const-string v6, "peds.meta"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v5

    const-wide/32 v9, 0x800000

    cmp-long v5, v5, v9

    if-gtz v5, :cond_0

    invoke-virtual {v1, v2, v4}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->save(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Ljava/nio/file/Path;

    move-result-object v4

    iget-object v5, v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->metas:Ljava/util/Map;

    invoke-interface {v5, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_6

    goto/16 :goto_0

    :cond_6
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Duplicate peds.meta: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_2
    throw v0

    :cond_7
    const-string v6, ".txt"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmp-long v6, v10, v12

    if-ltz v6, :cond_8

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v10

    const-wide/32 v12, 0x10000

    cmp-long v6, v10, v12

    if-gtz v6, :cond_8

    iget-object v6, v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->notes:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/16 v10, 0x8

    if-ge v6, v10, :cond_8

    iget-object v5, v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->notes:Ljava/util/List;

    invoke-virtual {v1, v2, v4}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->save(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Ljava/nio/file/Path;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_8
    sget-object v6, Lcom/thegwchr/fuzzy/NSArchiveImport;->EXT:[Ljava/lang/String;

    array-length v10, v6

    move v11, v9

    :goto_3
    if-ge v11, v10, :cond_0

    aget-object v12, v6, v11

    invoke-virtual {v5, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {v5, v9, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const-string v9, "[a-z0-9_]{1,48}"

    invoke-virtual {v6, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_9

    goto/16 :goto_0

    :cond_9
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\u0000"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->groups:Ljava/util/Map;

    invoke-interface {v10, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;

    if-nez v10, :cond_a

    new-instance v10, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;

    invoke-direct {v10, v7, v6}, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->groups:Ljava/util/Map;

    invoke-interface {v6, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    iget-object v6, v10, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    invoke-interface {v6, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b

    invoke-virtual {v1, v2, v4}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->save(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Ljava/nio/file/Path;

    move-result-object v14

    iget-object v5, v10, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    new-instance v6, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v15

    invoke-static {v14}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v17

    move-object v13, v6

    invoke-direct/range {v13 .. v18}, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;-><init>(Ljava/nio/file/Path;JJ)V

    invoke-interface {v5, v12, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_b
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Duplicate resource in folder: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_c
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_3

    :cond_d
    :goto_4
    invoke-virtual {v1, v2, v4}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->save(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Ljava/nio/file/Path;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "!/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v6, v0, 0x1

    invoke-virtual {v1, v4, v5, v6}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->scan(Ljava/nio/file/Path;Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v4}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v4}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto/16 :goto_2

    :cond_e
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    return-void

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_3
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v2, v0

    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v3

    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Too many nested archive levels"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
