.class public final Lcom/thegwchr/fuzzy/NSArchiveImport;
.super Ljava/lang/Object;
.source "NSArchiveImport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;,
        Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;,
        Lcom/thegwchr/fuzzy/NSArchiveImport$Group;,
        Lcom/thegwchr/fuzzy/NSArchiveImport$Part;
    }
.end annotation


# static fields
.field static final EXT:[Ljava/lang/String;

.field static final LIMIT:J = 0x80000000L

.field static final MAX:I = 0x1000


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 6
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, ".ydd"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, ".yft"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, ".ymt"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, ".ytd"

    aput-object v2, v0, v1

    sput-object v0, Lcom/thegwchr/fuzzy/NSArchiveImport;->EXT:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static add(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/nio/file/Path;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    const/4 p1, 0x0

    new-array v0, p1, [Ljava/nio/file/OpenOption;

    invoke-static {p2, v0}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p2

    const/high16 v0, 0x10000

    :try_start_0
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    invoke-virtual {p0, v0, p1, v1}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_1
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void

    :catchall_0
    move-exception p0

    if-eqz p2, :cond_2

    :try_start_1
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0
.end method

.method static classify(Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->ready:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 30
    :cond_0
    nop

    .line 31
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->groups:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;

    .line 32
    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->complete()Z

    move-result v5

    if-eqz v5, :cond_1

    move v1, v4

    goto :goto_1

    .line 33
    :cond_1
    iget-object v5, v3, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    const-string v6, ".yft"

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v3, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    const-string v6, ".ytd"

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v3, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    const-string v6, ".ydd"

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v3, v3, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    const-string v5, ".ymt"

    invoke-interface {v3, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    move v2, v4

    .line 34
    :cond_2
    :goto_1
    goto :goto_0

    .line 35
    :cond_3
    if-eqz v1, :cond_5

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->vehicleMeta:Z

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Mixed PED and vehicle resources. Import each mod archive separately."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 36
    :cond_5
    :goto_2
    if-eqz v1, :cond_6

    const/4 p0, 0x4

    return p0

    .line 37
    :cond_6
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->vehicleMeta:Z

    if-eqz v0, :cond_7

    if-eqz v2, :cond_7

    return v4

    .line 38
    :cond_7
    if-nez v2, :cond_9

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->vehicleMeta:Z

    if-eqz p0, :cond_8

    goto :goto_3

    .line 39
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string v0, "No ready DLC or complete PED/vehicle model set found."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 38
    :cond_9
    :goto_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Incomplete vehicle mod: model, texture and vehicles.meta are required."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static cleanup(Ljava/nio/file/Path;)V
    .locals 2

    .line 27
    const/4 v0, 0x0

    :try_start_0
    new-array v0, v0, [Ljava/nio/file/FileVisitOption;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {}, Ljava/util/Comparator;->reverseOrder()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/NSArchiveImport$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/NSArchiveImport$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    :try_start_2
    invoke-interface {p0}, Ljava/util/stream/Stream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_0

    :try_start_3
    invoke-interface {p0}, Ljava/util/stream/Stream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    :cond_1
    :goto_1
    return-void
.end method

.method static copy(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, v1}, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->add(I)V

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static varargs eq([B[I)Z
    .locals 4

    .line 26
    array-length v0, p0

    array-length v1, p1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    move v0, v2

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    aget v3, p1, v0

    if-eq v1, v3, :cond_1

    return v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static declared-synchronized install(Ljava/io/InputStream;Ljava/nio/file/Path;ILjava/util/Set;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/nio/file/Path;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/thegwchr/fuzzy/NSArchiveImport;

    monitor-enter v0

    .line 42
    :try_start_0
    new-instance v1, Ljava/io/PushbackInputStream;

    const/16 v2, 0x8

    invoke-direct {v1, p0, v2}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V

    new-array p0, v2, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    rsub-int/lit8 v5, v4, 0x8

    invoke-virtual {v1, p0, v4, v5}, Ljava/io/PushbackInputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_0

    add-int/2addr v4, v5

    goto :goto_0

    :cond_0
    if-lez v4, :cond_1

    invoke-virtual {v1, p0, v3, v4}, Ljava/io/PushbackInputStream;->unread([BII)V

    :cond_1
    invoke-static {p0, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    .line 43
    const/4 v4, 0x6

    new-array v5, v4, [I

    fill-array-data v5, :array_0

    invoke-static {p0, v5}, Lcom/thegwchr/fuzzy/NSArchiveImport;->eq([B[I)Z

    move-result v5

    new-array v6, v4, [I

    fill-array-data v6, :array_1

    invoke-static {p0, v6}, Lcom/thegwchr/fuzzy/NSArchiveImport;->eq([B[I)Z

    move-result v6

    const/4 v7, 0x4

    const/16 v8, 0x4b

    const/16 v9, 0x50

    const/4 v10, 0x3

    filled-new-array {v9, v8, v10, v7}, [I

    move-result-object v10

    invoke-static {p0, v10}, Lcom/thegwchr/fuzzy/NSArchiveImport;->eq([B[I)Z

    move-result v10

    const/4 v11, 0x1

    if-nez v10, :cond_3

    const/4 v10, 0x5

    filled-new-array {v9, v8, v10, v4}, [I

    move-result-object v4

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/NSArchiveImport;->eq([B[I)Z

    move-result v4

    if-nez v4, :cond_3

    const/4 v4, 0x7

    filled-new-array {v9, v8, v4, v2}, [I

    move-result-object v2

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/NSArchiveImport;->eq([B[I)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    goto :goto_2

    :cond_3
    :goto_1
    move v2, v11

    :goto_2
    const/16 v4, 0x37

    const/16 v8, 0x52

    const/16 v10, 0x46

    filled-new-array {v4, v10, v9, v8}, [I

    move-result-object v4

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/NSArchiveImport;->eq([B[I)Z

    move-result p0

    .line 44
    sget v4, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 46
    if-eqz p0, :cond_4

    :try_start_1
    sput v3, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I

    invoke-static {v1, p1, p2, p3}, Lcom/thegwchr/fuzzy/NSPackMaker;->install(Ljava/io/InputStream;Ljava/nio/file/Path;ILjava/util/Set;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    :try_start_2
    sput v4, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 46
    monitor-exit v0

    return-object p0

    .line 57
    :catchall_0
    move-exception p0

    goto/16 :goto_8

    .line 47
    :cond_4
    if-nez v5, :cond_6

    if-nez v6, :cond_6

    if-eqz v2, :cond_5

    goto :goto_3

    :cond_5
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unsupported archive. Choose ZIP, RAR, 7Z, RPF or OIV."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 48
    :cond_6
    :goto_3
    new-array p0, v3, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {p1, p0}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    const-string p0, ".ns-archive-"

    new-array v2, v3, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {p1, p0, v2}, Ljava/nio/file/Files;->createTempDirectory(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 50
    :try_start_4
    const-string v2, "input.arc"

    invoke-interface {p0, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    new-array v8, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v8}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    :try_start_5
    new-instance v9, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;

    invoke-direct {v9}, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;-><init>()V

    invoke-static {v1, v8, v9}, Lcom/thegwchr/fuzzy/NSArchiveImport;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz v8, :cond_7

    :try_start_6
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 51
    :cond_7
    if-nez v5, :cond_8

    if-eqz v6, :cond_9

    :cond_8
    const-string v1, "unpacked.zip"

    invoke-interface {p0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/thegwchr/fuzzy/NSArchiveImport;->nativeZip(Ljava/nio/file/Path;Ljava/nio/file/Path;)V

    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    move-object v2, v1

    .line 52
    :cond_9
    invoke-static {v2, p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/NSMultiDlc;->install(Ljava/nio/file/Path;Ljava/nio/file/Path;Ljava/nio/file/Path;ILjava/util/Set;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    move-object p1, v1

    goto/16 :goto_5

    :cond_a
    new-instance v1, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;-><init>(Ljava/nio/file/Path;)V

    const-string v5, ""

    invoke-virtual {v1, v2, v5, v3}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->scan(Ljava/nio/file/Path;Ljava/lang/String;I)V

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSArchiveImport;->classify(Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;)I

    move-result v5

    .line 53
    if-ne v5, v7, :cond_c

    const-string v2, "selected.zip"

    invoke-interface {p0, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSArchiveImport;->selectPed(Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;Ljava/nio/file/Path;)I

    move-result v1

    if-ne v1, v11, :cond_b

    goto :goto_4

    :cond_b
    new-instance p1, Ljava/io/IOException;

    const-string p2, "No complete PED set"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 54
    :cond_c
    :goto_4
    sput v5, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I

    .line 55
    new-array v1, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v1}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :try_start_7
    invoke-static {v1, p1, p2, p3}, Lcom/thegwchr/fuzzy/NSPackMaker;->install(Ljava/io/InputStream;Ljava/nio/file/Path;ILjava/util/Set;)Ljava/lang/String;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz v1, :cond_d

    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 56
    :cond_d
    :goto_5
    :try_start_9
    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSArchiveImport;->cleanup(Ljava/nio/file/Path;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 57
    :try_start_a
    sput v4, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 55
    monitor-exit v0

    return-object p1

    :catchall_1
    move-exception p1

    if-eqz v1, :cond_e

    :try_start_b
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception p2

    :try_start_c
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_6
    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 50
    :catchall_3
    move-exception p1

    if-eqz v8, :cond_f

    :try_start_d
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception p2

    :try_start_e
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f
    :goto_7
    throw p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 56
    :catchall_5
    move-exception p1

    :try_start_f
    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSArchiveImport;->cleanup(Ljava/nio/file/Path;)V

    throw p1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 57
    :goto_8
    :try_start_10
    sput v4, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I

    throw p0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    .line 41
    :catchall_6
    move-exception p0

    monitor-exit v0

    throw p0

    nop

    :array_0
    .array-data 4
        0x52
        0x61
        0x72
        0x21
        0x1a
        0x7
    .end array-data

    :array_1
    .array-data 4
        0x37
        0x7a
        0xbc
        0xaf
        0x27
        0x1c
    .end array-data
.end method

.method static synthetic lambda$cleanup$0(Ljava/nio/file/Path;)V
    .locals 0

    .line 27
    :try_start_0
    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    const/4 v0, 0x2

    aget-object v0, p0, v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    new-array v2, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v0, v2}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget-object v3, p0, v1

    new-array v4, v1, [Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v3

    const/4 v4, 0x1

    aget-object p0, p0, v4

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {p0, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {v3, p0, v0}, Lcom/thegwchr/fuzzy/NSArchiveImport;->selectPed(Ljava/nio/file/Path;Ljava/nio/file/Path;Ljava/nio/file/Path;)I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/io/PrintStream;->println(I)V

    return-void
.end method

.method static nativeZip(Ljava/nio/file/Path;Ljava/nio/file/Path;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    new-instance v0, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;-><init>()V

    const/high16 v1, 0x10000

    new-array v2, v1, [B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 12
    const-wide/16 v3, 0x0

    :try_start_0
    new-instance v5, Ljava/util/zip/ZipOutputStream;

    new-instance v6, Ljava/io/BufferedOutputStream;

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/nio/file/OpenOption;

    move-object/from16 v9, p1

    invoke-static {v9, v8}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v8

    invoke-direct {v6, v8}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v5, v6}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-virtual {v5, v7}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    invoke-static {}, Lme/zhanghai/android/libarchive/Archive;->readNew()J

    move-result-wide v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    cmp-long v6, v8, v3

    if-eqz v6, :cond_b

    :try_start_2
    invoke-static {v8, v9}, Lme/zhanghai/android/libarchive/Archive;->readSupportFormatRar(J)V

    invoke-static {v8, v9}, Lme/zhanghai/android/libarchive/Archive;->readSupportFormatRar5(J)V

    invoke-static {v8, v9}, Lme/zhanghai/android/libarchive/Archive;->readSupportFormat7zip(J)V

    invoke-interface/range {p0 .. p0}, Ljava/nio/file/Path;->toAbsolutePath()Ljava/nio/file/Path;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    const-wide/32 v11, 0x10000

    invoke-static {v8, v9, v10, v11, v12}, Lme/zhanghai/android/libarchive/Archive;->readOpenFileName(J[BJ)V

    .line 13
    :goto_0
    invoke-static {v8, v9}, Lme/zhanghai/android/libarchive/Archive;->readNextHeader(J)J

    move-result-wide v10

    cmp-long v12, v10, v3

    if-eqz v12, :cond_9

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->entry()V

    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->isEncrypted(J)Z

    move-result v12

    if-nez v12, :cond_8

    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->filetype(J)I

    move-result v12

    const v13, 0x8000

    if-ne v12, v13, :cond_7

    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->hardlinkIsSet(J)Z

    move-result v12

    if-eqz v12, :cond_0

    move-object v14, v0

    move-object v15, v1

    goto/16 :goto_5

    :cond_0
    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->pathnameUtf8(J)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_1

    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->pathname(J)[B

    move-result-object v13

    if-eqz v13, :cond_1

    new-instance v12, Ljava/lang/String;

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v12, v13, v14}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    :cond_1
    invoke-static {v12}, Lcom/thegwchr/fuzzy/NSArchiveImport;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->sizeIsSet(J)Z

    move-result v13

    if-eqz v13, :cond_3

    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->size(J)J

    move-result-wide v13

    iget-wide v3, v0, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->n:J

    const-wide v15, 0x80000000L

    sub-long/2addr v15, v3

    cmp-long v3, v13, v15

    if-gtz v3, :cond_2

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Archive expands beyond 2 GiB"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_1
    throw v0

    :cond_3
    :goto_2
    new-instance v3, Ljava/util/zip/ZipEntry;

    invoke-direct {v3, v12}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    const-wide/16 v3, 0x0

    :goto_3
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-static {v8, v9, v1}, Lme/zhanghai/android/libarchive/Archive;->readData(JLjava/nio/ByteBuffer;)V

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v13

    if-gtz v13, :cond_6

    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->sizeIsSet(J)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-static {v10, v11}, Lme/zhanghai/android/libarchive/ArchiveEntry;->size(J)J

    move-result-wide v10

    cmp-long v3, v10, v3

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Incomplete archive entry: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    :goto_4
    invoke-virtual {v5}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    goto :goto_6

    :cond_6
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v1, v2, v7, v13}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v13}, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->add(I)V

    move-object v14, v0

    move-object v15, v1

    int-to-long v0, v13

    add-long/2addr v3, v0

    invoke-virtual {v5, v2, v7, v13}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    move-object v0, v14

    move-object v1, v15

    goto :goto_3

    :cond_7
    move-object v14, v0

    move-object v15, v1

    :goto_5
    invoke-static {v8, v9}, Lme/zhanghai/android/libarchive/Archive;->readDataSkip(J)V

    move-object v0, v14

    move-object v1, v15

    :goto_6
    const-wide/16 v3, 0x0

    goto/16 :goto_0

    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Password-protected archive is unsupported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 14
    :cond_9
    :try_start_3
    invoke-virtual {v5}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v6, :cond_a

    invoke-static {v8, v9}, Lme/zhanghai/android/libarchive/Archive;->readFree(J)V

    .line 15
    :cond_a
    return-void

    .line 12
    :catchall_0
    move-exception v0

    move-object v1, v0

    goto :goto_7

    :cond_b
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Archive decoder unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_1
    move-exception v0

    move-object v1, v0

    const-wide/16 v8, 0x0

    :goto_7
    :try_start_5
    invoke-virtual {v5}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object v2, v0

    :try_start_6
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v1
    :try_end_6
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 14
    :catch_0
    move-exception v0

    goto :goto_9

    :catchall_3
    move-exception v0

    const-wide/16 v8, 0x0

    goto :goto_a

    :catch_1
    move-exception v0

    const-wide/16 v8, 0x0

    :goto_9
    :try_start_7
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Archive decoder could not load: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/LinkageError;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :catchall_4
    move-exception v0

    :goto_a
    const-wide/16 v1, 0x0

    cmp-long v1, v8, v1

    if-eqz v1, :cond_c

    invoke-static {v8, v9}, Lme/zhanghai/android/libarchive/Archive;->readFree(J)V

    :cond_c
    throw v0
.end method

.method static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9
    if-eqz p0, :cond_4

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string v0, "./"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "Unsafe archive path"

    if-nez v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x400

    if-gt v0, v2, :cond_3

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const/16 v2, 0x3a

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_3

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_3

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    :goto_1
    if-ge v2, v3, :cond_2

    aget-object v4, v0, v2

    const-string v5, ".."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return-object p0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Missing archive path"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static selectPed(Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;Ljava/nio/file/Path;)I
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->groups:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->complete()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->model:Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;

    if-eqz v4, :cond_2

    sget-object v5, Lcom/thegwchr/fuzzy/NSArchiveImport;->EXT:[Ljava/lang/String;

    array-length v6, v5

    :goto_1
    if-ge v3, v6, :cond_0

    aget-object v7, v5, v3

    iget-object v8, v4, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;

    iget-object v9, v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;

    iget-wide v9, v8, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;->crc:J

    iget-wide v11, v7, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;->crc:J

    cmp-long v9, v9, v11

    if-nez v9, :cond_1

    iget-wide v8, v8, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;->size:J

    iget-wide v10, v7, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;->size:J

    cmp-long v7, v8, v10

    if-nez v7, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Multiple complete variants for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->model:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "; choose one model archive"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object v3, v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->model:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->ready:Z

    if-eqz p0, :cond_4

    const/4 v3, 0x2

    :cond_4
    return v3

    :cond_5
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    const/16 v2, 0x40

    if-gt v1, v2, :cond_b

    new-instance v1, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-array v4, v3, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v4}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_0
    invoke-virtual {v1, v3}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;

    iget-object v4, v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->path:Ljava/lang/String;

    invoke-interface {p1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v4, Lcom/thegwchr/fuzzy/NSArchiveImport;->EXT:[Ljava/lang/String;

    array-length v5, v4

    move v6, v3

    :goto_2
    if-ge v6, v5, :cond_6

    aget-object v7, v4, v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->model:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v2, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;

    iget-object v7, v7, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;->file:Ljava/nio/file/Path;

    invoke-static {v1, v8, v7}, Lcom/thegwchr/fuzzy/NSArchiveImport;->add(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/nio/file/Path;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_7
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_9

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->metas:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/nio/file/Path;

    if-nez p1, :cond_8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->metas:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-ne v0, v2, :cond_8

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->metas:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/nio/file/Path;

    :cond_8
    if-eqz p1, :cond_9

    const-string v0, "peds.meta"

    invoke-static {v1, v0, p1}, Lcom/thegwchr/fuzzy/NSArchiveImport;->add(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/nio/file/Path;)V

    :cond_9
    :goto_3
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->notes:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v3, p1, :cond_a

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "readme-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".txt"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->notes:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/file/Path;

    invoke-static {v1, p1, v0}, Lcom/thegwchr/fuzzy/NSArchiveImport;->add(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/nio/file/Path;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_a
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    return v2

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0

    :cond_b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many PED models"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static selectPed(Ljava/nio/file/Path;Ljava/nio/file/Path;Ljava/nio/file/Path;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    new-instance v0, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;

    invoke-direct {v0, p2}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;-><init>(Ljava/nio/file/Path;)V

    const-string p2, ""

    const/4 v1, 0x0

    invoke-virtual {v0, p0, p2, v1}, Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;->scan(Ljava/nio/file/Path;Ljava/lang/String;I)V

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/NSArchiveImport;->selectPed(Lcom/thegwchr/fuzzy/NSArchiveImport$Scan;Ljava/nio/file/Path;)I

    move-result p0

    return p0
.end method
