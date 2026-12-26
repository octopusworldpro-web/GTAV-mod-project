.class final Lcom/thegwchr/fuzzy/NSAutoPed$Scan;
.super Ljava/lang/Object;
.source "NSAutoPed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSAutoPed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Scan"
.end annotation


# instance fields
.field count:I

.field final dir:Ljava/nio/file/Path;

.field final files:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/nio/file/Path;",
            ">;"
        }
    .end annotation
.end field

.field notes:Ljava/lang/StringBuilder;

.field serial:I

.field total:J


# direct methods
.method constructor <init>(Ljava/nio/file/Path;)V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->notes:Ljava/lang/StringBuilder;

    .line 14
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->files:Ljava/util/Map;

    .line 15
    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->dir:Ljava/nio/file/Path;

    return-void
.end method


# virtual methods
.method copy(Ljava/io/InputStream;Ljava/io/OutputStream;JZ)J
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    const-wide/16 v1, 0x0

    .line 18
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    iget-wide v4, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->total:J

    int-to-long v6, v3

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->total:J

    iget-wide v4, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->total:J

    const-wide v8, 0x80000000L

    cmp-long v4, v4, v8

    if-gtz v4, :cond_2

    add-long v4, v1, v6

    cmp-long v6, v4, p3

    if-gtz v6, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    move-wide v1, v4

    goto :goto_0

    :cond_0
    if-eqz p5, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Archive entry too large"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Expanded archive exceeds 2 GiB"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 19
    :cond_3
    return-wide v1
.end method

.method zip(Ljava/io/InputStream;I)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    const-string v0, "peds.meta"

    const-string v1, ".zip"

    const/4 v2, 0x3

    if-gt p2, v2, :cond_f

    .line 23
    new-instance v2, Ljava/util/zip/ZipInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 24
    :goto_0
    :try_start_0
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object p1

    if-eqz p1, :cond_e

    iget v3, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->count:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->count:I

    const/16 v4, 0x1000

    if-gt v3, v4, :cond_d

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 25
    :cond_0
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0x5c

    const/16 v4, 0x2f

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 26
    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v9, 0x0

    if-eqz v3, :cond_4

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->dir:Ljava/nio/file/Path;

    const-string v3, "nested-"

    new-array v4, v9, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {p1, v3, v1, v4}, Ljava/nio/file/Files;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    :try_start_1
    new-array v3, v9, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v3}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const-wide v6, 0x80000000L

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, v2

    move-object v5, v10

    :try_start_2
    invoke-virtual/range {v3 .. v8}, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;JZ)J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v10, :cond_1

    :try_start_3
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V

    :cond_1
    new-array v3, v9, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v3}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    add-int/lit8 v4, p2, 0x1

    :try_start_4
    invoke-virtual {p0, v3, v4}, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->zip(Ljava/io/InputStream;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v3, :cond_2

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :cond_2
    :try_start_6
    invoke-static {p1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    goto :goto_0

    :catchall_0
    move-exception p2

    if-eqz v3, :cond_3

    :try_start_7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_8
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_2
    move-exception p2

    if-eqz v10, :cond_3

    :try_start_9
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    :try_start_a
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_1

    :catchall_4
    move-exception p2

    :try_start_b
    invoke-static {p1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    throw p2

    .line 27
    :cond_4
    const-string v3, "dlc.rpf"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 28
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    sget-object v4, Lcom/thegwchr/fuzzy/NSAutoPed;->EXT:[Ljava/lang/String;

    array-length v5, v4

    move v6, v9

    :goto_2
    if-ge v6, v5, :cond_5

    aget-object v7, v4, v6

    invoke-virtual {p1, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    or-int/2addr v3, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 29
    :cond_5
    if-eqz v3, :cond_a

    const-string v3, "[a-z0-9_]+\\.(ydd|yft|ymt|ytd|meta)"

    invoke-virtual {p1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->files:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 30
    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->dir:Ljava/nio/file/Path;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "asset-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->serial:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->serial:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v10

    new-array v3, v9, [Ljava/nio/file/OpenOption;

    invoke-static {v10, v3}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v9
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :try_start_c
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const-wide/32 v3, 0x800000

    goto :goto_3

    :cond_6
    const-wide v3, 0x80000000L

    :goto_3
    move-wide v6, v3

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, v2

    move-object v5, v9

    invoke-virtual/range {v3 .. v8}, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;JZ)J
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    if-eqz v9, :cond_7

    :try_start_d
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    :cond_7
    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->files:Ljava/util/Map;

    invoke-interface {v3, p1, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    goto :goto_5

    :catchall_5
    move-exception p1

    if-eqz v9, :cond_8

    :try_start_e
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_4

    :catchall_6
    move-exception p2

    :try_start_f
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_4
    throw p1

    .line 29
    :cond_9
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Duplicate or invalid PED resource: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 31
    :cond_a
    const-string v3, ".txt"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->notes:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    const/high16 v3, 0x10000

    if-ge p1, v3, :cond_b

    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const-wide/32 v6, 0x10000

    const/4 v8, 0x1

    move-object v3, p0

    move-object v4, v2

    move-object v5, p1

    invoke-virtual/range {v3 .. v8}, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;JZ)J

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->notes:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, p1, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v3, 0xa

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_5
    goto :goto_6

    .line 32
    :cond_b
    new-instance v5, Lcom/thegwchr/fuzzy/NSAutoPed$Scan$1;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/NSAutoPed$Scan$1;-><init>(Lcom/thegwchr/fuzzy/NSAutoPed$Scan;)V

    const-wide v6, 0x80000000L

    const/4 v8, 0x1

    move-object v3, p0

    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;JZ)J

    .line 33
    :goto_6
    goto/16 :goto_0

    .line 27
    :cond_c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Ready DLC found. Choose DLC PACK / AUTO."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 24
    :cond_d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Too many archive entries"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    .line 34
    :cond_e
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V

    .line 35
    return-void

    .line 23
    :catchall_7
    move-exception p1

    :try_start_10
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    goto :goto_7

    :catchall_8
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw p1

    .line 22
    :cond_f
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Too many nested ZIP levels"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
