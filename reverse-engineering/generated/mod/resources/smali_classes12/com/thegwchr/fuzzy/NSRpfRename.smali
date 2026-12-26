.class public final Lcom/thegwchr/fuzzy/NSRpfRename;
.super Ljava/lang/Object;
.source "NSRpfRename.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dir([BI)Z
    .locals 0

    .line 9
    mul-int/lit8 p1, p1, 0x10

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result p0

    const p1, 0x7fffff00

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static name([BI[B)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    mul-int/lit8 v0, p1, 0x10

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result v0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/NSRpfRename;->dir([BI)Z

    move-result p0

    if-nez p0, :cond_0

    const p0, 0xffff

    and-int/2addr v0, p0

    :cond_0
    if-ltz v0, :cond_3

    array-length p0, p2

    if-ge v0, p0, :cond_3

    move p0, v0

    :goto_0
    array-length p1, p2

    if-ge p0, p1, :cond_1

    aget-byte p1, p2, p0

    if-eqz p1, :cond_1

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_1
    array-length p1, p2

    if-eq p0, p1, :cond_2

    new-instance p1, Ljava/lang/String;

    sub-int/2addr p0, v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p2, v0, p0, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p1

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "RPF rename: invalid name terminator"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "RPF rename: invalid name"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static put([BII)V
    .locals 3

    .line 8
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    add-int v1, p1, v0

    mul-int/lit8 v2, v0, 0x8

    ushr-int v2, p2, v2

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static rename(Ljava/nio/file/Path;)Z
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    new-instance v1, Ljava/io/RandomAccessFile;

    invoke-interface/range {p0 .. p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v0

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 13
    const/16 v0, 0x10

    :try_start_0
    new-array v2, v0, [B

    invoke-virtual {v1, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result v4

    const/16 v5, 0x8

    invoke-static {v2, v5}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result v6

    .line 14
    const/4 v7, 0x0

    invoke-static {v2, v7}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result v8

    const v9, 0x52504637

    if-ne v8, v9, :cond_14

    const/16 v8, 0xc

    invoke-static {v2, v8}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result v9

    const v10, 0x4e45504f    # 8.2759366E8f

    if-ne v9, v10, :cond_14

    const/4 v9, 0x1

    if-lt v4, v9, :cond_14

    const v10, 0x1e8480

    if-gt v4, v10, :cond_14

    if-lt v6, v9, :cond_14

    const/high16 v10, 0x4000000

    if-gt v6, v10, :cond_14

    .line 15
    int-to-long v10, v4

    const-wide/16 v12, 0x10

    mul-long v14, v10, v12

    add-long/2addr v14, v12

    int-to-long v12, v6

    add-long/2addr v14, v12

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v12

    cmp-long v12, v14, v12

    if-gtz v12, :cond_13

    mul-int/lit8 v12, v4, 0x10

    new-array v13, v12, [B

    new-array v0, v6, [B

    invoke-virtual {v1, v13}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 16
    invoke-static {v13, v5}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result v3

    invoke-static {v13, v8}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result v8

    invoke-static {v13, v7}, Lcom/thegwchr/fuzzy/NSRpfRename;->dir([BI)Z

    move-result v17

    if-eqz v17, :cond_12

    if-lt v3, v9, :cond_12

    if-ltz v8, :cond_12

    move/from16 v18, v6

    int-to-long v5, v3

    move-object/from16 v19, v2

    move/from16 v20, v3

    int-to-long v2, v8

    add-long/2addr v5, v2

    cmp-long v2, v5, v10

    if-gtz v2, :cond_12

    .line 17
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    const/4 v5, -0x1

    move v6, v7

    move v10, v6

    :goto_0
    const-string v11, "x64"

    const-string v9, "android"

    if-ge v6, v4, :cond_5

    :try_start_1
    invoke-static {v13, v6}, Lcom/thegwchr/fuzzy/NSRpfRename;->dir([BI)Z

    move-result v21

    if-nez v21, :cond_1

    mul-int/lit8 v21, v6, 0x10

    const/16 v16, 0x4

    add-int/lit8 v7, v21, 0x4

    invoke-static {v13, v7}, Lcom/thegwchr/fuzzy/NSRpfRename;->u([BI)I

    move-result v7

    const/16 v17, 0x8

    ushr-int/lit8 v7, v7, 0x8

    move-object/from16 v23, v9

    move/from16 v21, v10

    int-to-long v9, v7

    const-wide/32 v24, 0x7fffff

    and-long v9, v9, v24

    const-wide/16 v24, 0x200

    mul-long v9, v9, v24

    cmp-long v7, v9, v14

    if-ltz v7, :cond_0

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v24

    cmp-long v7, v9, v24

    if-gtz v7, :cond_0

    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: invalid payload offset"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_1
    throw v0

    :cond_1
    move-object/from16 v23, v9

    move/from16 v21, v10

    const/16 v16, 0x4

    :goto_2
    move/from16 v7, v20

    if-lt v6, v7, :cond_4

    add-int v9, v7, v8

    if-ge v6, v9, :cond_4

    invoke-static {v13, v6, v0}, Lcom/thegwchr/fuzzy/NSRpfRename;->name([BI[B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-static {v13, v6}, Lcom/thegwchr/fuzzy/NSRpfRename;->dir([BI)Z

    move-result v10

    if-eqz v10, :cond_3

    if-gez v5, :cond_2

    move v5, v6

    goto :goto_3

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: duplicate x64"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    :goto_3
    move-object/from16 v10, v23

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    const/4 v10, 0x1

    goto :goto_4

    :cond_4
    move/from16 v10, v21

    :goto_4
    add-int/lit8 v6, v6, 0x1

    move/from16 v20, v7

    const/4 v7, 0x0

    const/4 v9, 0x1

    goto :goto_0

    .line 19
    :cond_5
    move/from16 v21, v10

    move/from16 v7, v20

    move-object v10, v9

    if-ltz v5, :cond_11

    sub-long/2addr v2, v14

    const-wide/16 v14, 0x10

    cmp-long v2, v2, v14

    if-gez v2, :cond_6

    goto/16 :goto_b

    :cond_6
    if-nez v21, :cond_10

    .line 20
    add-int/lit8 v6, v18, 0x10

    invoke-static {v0, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v3, v2

    move/from16 v4, v18

    const/4 v6, 0x0

    invoke-static {v2, v6, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v2, 0x10

    mul-int/2addr v5, v2

    invoke-static {v13, v5, v4}, Lcom/thegwchr/fuzzy/NSRpfRename;->put([BII)V

    .line 21
    new-array v2, v8, [[B

    new-array v3, v8, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v8, :cond_7

    add-int v5, v7, v4

    mul-int/lit8 v6, v5, 0x10

    add-int/lit8 v9, v5, 0x1

    const/16 v14, 0x10

    mul-int/2addr v9, v14

    invoke-static {v13, v6, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    aput-object v6, v2, v4

    invoke-static {v13, v5, v0}, Lcom/thegwchr/fuzzy/NSRpfRename;->name([BI[B)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 22
    :cond_7
    const/4 v4, 0x1

    :goto_6
    if-ge v4, v8, :cond_9

    aget-object v5, v2, v4

    aget-object v6, v3, v4

    move v9, v4

    :goto_7
    if-lez v9, :cond_8

    add-int/lit8 v14, v9, -0x1

    aget-object v15, v3, v14

    invoke-virtual {v15, v6}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v15

    if-lez v15, :cond_8

    aget-object v15, v2, v14

    aput-object v15, v2, v9

    aget-object v14, v3, v14

    aput-object v14, v3, v9

    add-int/lit8 v9, v9, -0x1

    goto :goto_7

    :cond_8
    aput-object v5, v2, v9

    aput-object v6, v3, v9

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 23
    :cond_9
    const/4 v6, 0x0

    :goto_8
    if-ge v6, v8, :cond_a

    aget-object v3, v2, v6

    add-int v4, v7, v6

    const/16 v5, 0x10

    mul-int/2addr v4, v5

    const/4 v9, 0x0

    invoke-static {v3, v9, v13, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 24
    :cond_a
    array-length v2, v0

    move-object/from16 v3, v19

    const/16 v4, 0x8

    invoke-static {v3, v4, v2}, Lcom/thegwchr/fuzzy/NSRpfRename;->put([BII)V

    const-wide/16 v4, 0x0

    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v1, v3}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual {v1, v13}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V

    .line 25
    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    const/16 v2, 0x10

    new-array v2, v2, [B

    new-array v4, v12, [B

    array-length v5, v0

    new-array v5, v5, [B

    invoke-virtual {v1, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-virtual {v1, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-virtual {v1, v5}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-static {v13, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-static {v0, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 26
    move v0, v7

    const/16 v22, 0x0

    :goto_9
    add-int v3, v7, v8

    if-ge v0, v3, :cond_d

    invoke-static {v4, v0, v5}, Lcom/thegwchr/fuzzy/NSRpfRename;->name([BI[B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c

    invoke-static {v4, v0}, Lcom/thegwchr/fuzzy/NSRpfRename;->dir([BI)Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/16 v22, 0x1

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: x64 remains"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_a
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_d
    if-eqz v22, :cond_e

    .line 27
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 26
    const/4 v0, 0x1

    return v0

    :cond_e
    :try_start_2
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: android missing"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_a

    .line 25
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: verification failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 19
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: android already exists"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 27
    :cond_11
    :goto_b
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 19
    const/4 v0, 0x0

    return v0

    .line 16
    :cond_12
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: invalid root range"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 15
    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: truncated header"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 14
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF rename: invalid OPEN header"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 12
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v2
.end method

.method public static replace(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    :try_start_0
    invoke-static {p0, p1, p2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    move-result-object p0
    :try_end_0
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p2

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/nio/file/CopyOption;

    const/4 v0, 0x0

    sget-object v1, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v1, p2, v0

    invoke-static {p0, p1, p2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0
.end method

.method static u([BI)I
    .locals 2

    .line 7
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method
