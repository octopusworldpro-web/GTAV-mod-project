.class public final Lcom/thegwchr/fuzzy/NSCompatibility;
.super Ljava/lang/Object;
.source "NSCompatibility.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check(Ljava/nio/file/Path;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7
    new-instance v7, Ljava/io/RandomAccessFile;

    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    const-string v0, "r"

    invoke-direct {v7, p0, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    const/4 p0, 0x0

    filled-new-array {p0}, [I

    move-result-object v6

    const-wide/16 v1, 0x0

    const/4 v5, 0x0

    move-object v0, v7

    invoke-static/range {v0 .. v6}, Lcom/thegwchr/fuzzy/NSCompatibility;->scan(Ljava/io/RandomAccessFile;JJI[I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :cond_0
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Enhanced resource not supported: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    :try_start_2
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method static folder(Ljava/lang/String;)Z
    .locals 6

    .line 5
    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\.(zip|rar|7z|oiv)$"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "[ _-]+"

    const-string v5, " "

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "(?:gta ?v? ?5? )?(?:enhanced|enchanced|gen ?9)(?: version)?"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method static scan(Ljava/io/RandomAccessFile;JJI[I)Ljava/lang/String;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9
    move-object/from16 v7, p0

    move/from16 v8, p5

    const/16 v10, 0x8

    if-gt v8, v10, :cond_12

    const-wide/16 v0, 0x10

    cmp-long v2, p3, v0

    if-ltz v2, :cond_12

    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-ltz v2, :cond_12

    invoke-virtual/range {p0 .. p0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    sub-long v2, v2, p3

    cmp-long v2, p1, v2

    if-gtz v2, :cond_12

    const/4 v11, 0x0

    aget v2, p6, v11

    const v3, 0x30d40

    if-le v2, v3, :cond_0

    const/4 v0, 0x0

    goto/16 :goto_7

    .line 10
    :cond_0
    const/16 v12, 0x10

    new-array v2, v12, [B

    invoke-virtual/range {p0 .. p2}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v7, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v13, 0x4

    invoke-static {v2, v13}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v14

    invoke-static {v2, v10}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v15

    const/16 v6, 0xc

    invoke-static {v2, v6}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v4

    invoke-static {v2, v11}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v2

    const v5, 0x52504637

    if-ne v2, v5, :cond_11

    const v2, 0x4e45504f    # 8.2759366E8f

    if-eq v4, v2, :cond_1

    if-nez v4, :cond_11

    :cond_1
    const/4 v5, 0x1

    if-lt v14, v5, :cond_11

    if-gt v14, v3, :cond_11

    if-lt v15, v5, :cond_11

    const/high16 v2, 0x800000

    if-gt v15, v2, :cond_11

    int-to-long v9, v14

    mul-long/2addr v9, v0

    add-long/2addr v9, v0

    int-to-long v0, v15

    add-long/2addr v9, v0

    cmp-long v0, v9, p3

    if-gtz v0, :cond_11

    aget v0, p6, v11

    add-int/2addr v0, v14

    if-le v0, v3, :cond_2

    goto/16 :goto_6

    .line 11
    :cond_2
    aget v0, p6, v11

    add-int/2addr v0, v14

    aput v0, p6, v11

    mul-int/lit8 v0, v14, 0x10

    new-array v3, v0, [B

    new-array v4, v15, [B

    invoke-virtual {v7, v3}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-virtual {v7, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 12
    move v1, v11

    :goto_0
    if-ge v1, v14, :cond_10

    mul-int/lit8 v0, v1, 0x10

    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v2

    add-int/lit8 v5, v0, 0x4

    invoke-static {v3, v5}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v5

    add-int/lit8 v12, v0, 0x8

    invoke-static {v3, v12}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v12

    add-int/2addr v0, v6

    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v0

    const v6, 0x7fffff00

    if-ne v5, v6, :cond_3

    :goto_1
    move/from16 v18, v1

    move-object/from16 v23, v4

    move/from16 v19, v11

    move/from16 v16, v13

    const/4 v12, 0x1

    const/16 v17, 0xc

    :goto_2
    const/16 v20, 0x10

    const/16 v22, 0x8

    move-object v13, v3

    goto/16 :goto_5

    :cond_3
    const v6, 0xffff

    and-int/2addr v6, v2

    if-lt v6, v15, :cond_4

    goto :goto_1

    :cond_4
    move v11, v6

    :goto_3
    if-ge v11, v15, :cond_5

    aget-byte v20, v4, v11

    if-eqz v20, :cond_5

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_5
    if-ne v11, v15, :cond_6

    move/from16 v18, v1

    move-object/from16 v23, v4

    move/from16 v16, v13

    const/4 v12, 0x1

    const/16 v17, 0xc

    const/16 v19, 0x0

    goto :goto_2

    :cond_6
    new-instance v13, Ljava/lang/String;

    sub-int/2addr v11, v6

    move/from16 v21, v1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v13, v4, v6, v11, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    ushr-int/lit8 v1, v5, 0x8

    move-object v6, v3

    move-object v13, v4

    int-to-long v3, v1

    const-wide/32 v22, 0x7fffff

    and-long v3, v3, v22

    const-wide/16 v22, 0x200

    mul-long v3, v3, v22

    cmp-long v1, v3, v9

    if-ltz v1, :cond_e

    const-wide/16 v22, 0x8

    sub-long v22, p3, v22

    cmp-long v1, v3, v22

    if-lez v1, :cond_7

    move-object/from16 v23, v13

    move/from16 v18, v21

    const/4 v12, 0x1

    const/16 v16, 0x4

    const/16 v17, 0xc

    const/16 v19, 0x0

    const/16 v20, 0x10

    const/16 v22, 0x8

    move-object v13, v6

    goto/16 :goto_5

    .line 13
    :cond_7
    const/high16 v1, -0x80000000

    and-int/2addr v1, v5

    if-eqz v1, :cond_b

    ushr-int/lit8 v1, v12, 0x1c

    const/4 v2, 0x4

    shl-int/2addr v1, v2

    ushr-int/lit8 v0, v0, 0x1c

    or-int/2addr v0, v1

    invoke-static {v11}, Lcom/thegwchr/fuzzy/NSCompatibility;->target(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_8

    add-long v1, p1, v3

    invoke-virtual {v7, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/16 v1, 0x8

    new-array v2, v1, [B

    invoke-virtual {v7, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v4

    const v5, 0x37435352

    if-ne v4, v5, :cond_9

    const/4 v4, 0x4

    invoke-static {v2, v4}, Lcom/thegwchr/fuzzy/NSCompatibility;->u([BI)I

    move-result v2

    if-ne v2, v0, :cond_a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_8
    const/16 v1, 0x8

    const/4 v3, 0x0

    :cond_9
    const/4 v4, 0x4

    :cond_a
    move/from16 v22, v1

    move/from16 v19, v3

    move/from16 v16, v4

    move-object/from16 v23, v13

    move/from16 v18, v21

    const/4 v12, 0x1

    const/16 v17, 0xc

    const/16 v20, 0x10

    move-object v13, v6

    goto/16 :goto_5

    .line 14
    :cond_b
    const/16 v1, 0x8

    const/16 v16, 0x4

    const/16 v19, 0x0

    const-string v1, ".rpf"

    invoke-virtual {v11, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    ushr-int/lit8 v1, v2, 0x10

    and-int/lit16 v2, v5, 0xff

    const/16 v5, 0x10

    shl-int/2addr v2, v5

    or-int/2addr v1, v2

    if-nez v1, :cond_c

    if-nez v0, :cond_c

    if-lt v12, v5, :cond_c

    int-to-long v1, v12

    sub-long v22, p3, v3

    cmp-long v0, v1, v22

    if-gtz v0, :cond_c

    add-long v3, p1, v3

    const/4 v12, 0x1

    add-int/lit8 v17, v8, 0x1

    move-object/from16 v0, p0

    move/from16 v18, v21

    const/16 v22, 0x8

    move-wide/from16 v20, v1

    move-wide v1, v3

    move-object/from16 v23, v13

    move-object v13, v6

    move-wide/from16 v3, v20

    move/from16 v20, v5

    move/from16 v5, v17

    const/16 v17, 0xc

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v6}, Lcom/thegwchr/fuzzy/NSCompatibility;->scan(Ljava/io/RandomAccessFile;JJI[I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_c
    move/from16 v20, v5

    move-object/from16 v23, v13

    move/from16 v18, v21

    const/4 v12, 0x1

    const/16 v17, 0xc

    goto :goto_4

    :cond_d
    move-object/from16 v23, v13

    move/from16 v18, v21

    const/4 v12, 0x1

    const/16 v17, 0xc

    const/16 v20, 0x10

    :goto_4
    const/16 v22, 0x8

    move-object v13, v6

    goto :goto_5

    .line 12
    :cond_e
    move-object/from16 v23, v13

    move/from16 v18, v21

    const/4 v12, 0x1

    const/16 v16, 0x4

    const/16 v17, 0xc

    const/16 v19, 0x0

    const/16 v20, 0x10

    const/16 v22, 0x8

    move-object v13, v6

    :cond_f
    :goto_5
    add-int/lit8 v1, v18, 0x1

    move v5, v12

    move-object v3, v13

    move/from16 v13, v16

    move/from16 v6, v17

    move/from16 v11, v19

    move/from16 v12, v20

    move-object/from16 v4, v23

    goto/16 :goto_0

    .line 15
    :cond_10
    const/4 v0, 0x0

    return-object v0

    .line 10
    :cond_11
    :goto_6
    const/4 v0, 0x0

    return-object v0

    .line 9
    :cond_12
    const/4 v0, 0x0

    :goto_7
    return-object v0
.end method

.method static target(Ljava/lang/String;)I
    .locals 1

    .line 6
    const-string v0, ".ydr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, ".ydd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ".ytd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x5

    return p0

    :cond_1
    const-string v0, ".yft"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 p0, 0xab

    return p0

    :cond_2
    const-string v0, ".ypt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 p0, 0x47

    return p0

    :cond_3
    const/4 p0, -0x1

    return p0

    :cond_4
    :goto_0
    const/16 p0, 0x9f

    return p0
.end method

.method static u([BI)I
    .locals 2

    .line 4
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
