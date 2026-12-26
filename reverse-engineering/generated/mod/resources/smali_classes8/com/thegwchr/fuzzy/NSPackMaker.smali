.class public final Lcom/thegwchr/fuzzy/NSPackMaker;
.super Ljava/lang/Object;
.source "NSPackMaker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/NSPackMaker$N;
    }
.end annotation


# static fields
.field static final LIMIT:J = 0x80000000L

.field static final VEH:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static volatile category:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 10
    const/4 v0, 0x0

    sput v0, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I

    .line 12
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/NSPackMaker;->VEH:Ljava/util/Map;

    .line 13
    sget-object v0, Lcom/thegwchr/fuzzy/NSPackMaker;->VEH:Ljava/util/Map;

    const-string v1, "vehicles.meta"

    const-string v2, "VEHICLE_METADATA_FILE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/thegwchr/fuzzy/NSPackMaker;->VEH:Ljava/util/Map;

    const-string v1, "handling.meta"

    const-string v2, "HANDLING_FILE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/thegwchr/fuzzy/NSPackMaker;->VEH:Ljava/util/Map;

    const-string v1, "carcols.meta"

    const-string v2, "CARCOLS_FILE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/thegwchr/fuzzy/NSPackMaker;->VEH:Ljava/util/Map;

    const-string v1, "carvariations.meta"

    const-string v2, "VEHICLE_VARIATION_FILE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/thegwchr/fuzzy/NSPackMaker;->VEH:Ljava/util/Map;

    const-string v1, "vehiclelayouts.meta"

    const-string v2, "VEHICLE_LAYOUTS_FILE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bin(Ljava/lang/String;Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSPackMaker$N;
    .locals 2

    .line 15
    new-instance v0, Lcom/thegwchr/fuzzy/NSPackMaker$N;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/thegwchr/fuzzy/NSPackMaker$N;-><init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V

    return-object v0
.end method

.method static ceil(J)J
    .locals 2

    .line 18
    const-wide/16 v0, 0x1ff

    add-long/2addr p0, v0

    const-wide/16 v0, 0x200

    div-long/2addr p0, v0

    return-wide p0
.end method

.method static checkResource(Lcom/thegwchr/fuzzy/NSPackMaker$N;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    const/16 v0, 0x10

    new-array v0, v0, [B

    new-instance v1, Ljava/io/DataInputStream;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->file:Ljava/nio/file/Path;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v4}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :try_start_0
    invoke-virtual {v1, v0}, Ljava/io/DataInputStream;->readFully([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/NSPackMaker;->get([BI)J

    move-result-wide v1

    const-wide/32 v4, 0x37435352

    cmp-long v1, v1, v4

    if-nez v1, :cond_0

    const/4 v3, 0x1

    :cond_0
    const/4 v1, 0x7

    aget-byte v1, v0, v1

    const/16 v1, 0xe

    aget-byte v1, v0, v1

    const/4 v1, 0x5

    aget-byte v1, v0, v1

    const/4 v1, 0x2

    aget-byte v1, v0, v1

    if-eqz v3, :cond_2

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSPackMaker;->get([BI)J

    move-result-wide v1

    long-to-int v1, v1

    iput v1, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->sys:I

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSPackMaker;->get([BI)J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->gfx:I

    iget-wide v0, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    const-wide/16 v2, 0x11

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Empty resource: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->name:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported resource format: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->name:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " (RSC7 required)"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method static convert(Ljava/io/InputStream;Ljava/nio/file/Path;I)Ljava/nio/file/Path;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    move-object/from16 v0, p1

    const/4 v2, 0x1

    move/from16 v3, p2

    if-ne v3, v2, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    new-instance v4, Ljava/util/TreeMap;

    invoke-direct {v4}, Ljava/util/TreeMap;-><init>()V

    new-instance v5, Lcom/thegwchr/fuzzy/NSNestedZip;

    move-object/from16 v6, p0

    invoke-direct {v5, v6}, Lcom/thegwchr/fuzzy/NSNestedZip;-><init>(Ljava/io/InputStream;)V

    const/high16 v6, 0x10000

    :try_start_0
    new-array v6, v6, [B

    const-wide/16 v7, 0x0

    :goto_1
    invoke-virtual {v5}, Lcom/thegwchr/fuzzy/NSNestedZip;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v10, ".ymt"

    const-string v11, ".ydd"

    const-string v12, "dlc.rpf"

    const-string v13, "peds.meta"

    const-string v14, ".ytd"

    const-string v15, ".yft"

    if-eqz v9, :cond_c

    :try_start_1
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v16

    if-eqz v16, :cond_1

    :goto_2
    goto :goto_5

    :cond_1
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {v9, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    const/4 v9, 0x1

    add-int/2addr v2, v9

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    if-eqz v3, :cond_3

    invoke-virtual {v1, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v1, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    sget-object v2, Lcom/thegwchr/fuzzy/NSPackMaker;->VEH:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_3

    :cond_2
    const/4 v2, 0x0

    goto :goto_4

    :cond_3
    invoke-virtual {v1, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v1, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v1, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v1, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_4
    :goto_3
    const/4 v2, 0x1

    :goto_4
    if-nez v2, :cond_5

    goto :goto_2

    :goto_5
    const/4 v2, 0x1

    goto :goto_1

    :cond_5
    const-string v2, "[a-z0-9_.+-]+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    invoke-interface {v4, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "in_"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    const/4 v9, 0x0

    new-array v10, v9, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v10}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :goto_6
    :try_start_2
    invoke-virtual {v5, v6}, Lcom/thegwchr/fuzzy/NSNestedZip;->read([B)I

    move-result v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_7

    int-to-long v11, v10

    add-long/2addr v7, v11

    const-wide v11, 0x80000000L

    cmp-long v11, v7, v11

    if-gtz v11, :cond_6

    const/4 v11, 0x0

    invoke-virtual {v9, v6, v11, v10}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_6

    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Conversion exceeds 2 GiB"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_7
    if-eqz v9, :cond_8

    :try_start_3
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    :cond_8
    invoke-interface {v4, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v9, :cond_9

    :try_start_4
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_7
    throw v1

    :cond_a
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Duplicate or invalid filename: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_8
    throw v0

    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "This is a ready DLC. Select DLC PACK / AUTO."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_8

    :cond_c
    invoke-virtual {v5}, Lcom/thegwchr/fuzzy/NSNestedZip;->close()V

    sget v1, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I

    invoke-static {v4, v0, v1}, Lcom/thegwchr/fuzzy/NSImportR3;->metadata(Ljava/util/Map;Ljava/nio/file/Path;I)V

    .line 26
    if-eqz v3, :cond_d

    const-string v13, "vehicles.meta"

    :cond_d
    invoke-interface {v4, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v4, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/file/Path;

    if-eqz v3, :cond_e

    const-string v2, "modelName"

    goto :goto_9

    :cond_e
    const-string v2, "Name"

    :goto_9
    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSPackMaker;->models(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v6, 0x2

    if-eqz v3, :cond_10

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v15, v6, v7

    const/4 v8, 0x1

    aput-object v14, v6, v8

    goto :goto_a

    :cond_10
    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x4

    new-array v9, v9, [Ljava/lang/String;

    aput-object v11, v9, v7

    aput-object v15, v9, v8

    aput-object v10, v9, v6

    const/4 v6, 0x3

    aput-object v14, v9, v6

    move-object v6, v9

    :goto_a
    array-length v7, v6

    const/4 v9, 0x0

    :goto_b
    if-ge v9, v7, :cond_f

    aget-object v13, v6, v9

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x1

    goto :goto_b

    :cond_11
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing model resource: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 27
    :cond_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ns_"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v3, :cond_13

    const-string v5, "veh_"

    goto :goto_c

    :cond_13
    const-string v5, "ped_"

    :goto_c
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v5, 0x0

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v5, 0x3e

    if-gt v2, v5, :cond_1c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dlc_"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "_AUTOGEN"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSPackMaker;->dir(Ljava/lang/String;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v7

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_16

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    const-string v13, ".meta"

    invoke-virtual {v11, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_15

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-eqz v3, :cond_14

    sget-object v13, Lcom/thegwchr/fuzzy/NSPackMaker;->VEH:Ljava/util/Map;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v13, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    goto :goto_e

    :cond_14
    const-string v10, "PED_METADATA_FILE"

    :goto_e
    invoke-interface {v8, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_15
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/nio/file/Path;

    invoke-static {v11, v10}, Lcom/thegwchr/fuzzy/NSPackMaker;->res(Ljava/lang/String;Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v10

    invoke-virtual {v7, v10}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    goto :goto_d

    :cond_16
    if-eqz v3, :cond_17

    const-string v3, "vehicles.rpf"

    goto :goto_f

    :cond_17
    const-string v3, "peds.rpf"

    :goto_f
    invoke-interface {v0, v3}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v9

    invoke-static {v9, v7}, Lcom/thegwchr/fuzzy/NSPackMaker;->writeRpf(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSPackMaker$N;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, ":/"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "%PLATFORM%/models/cdimages/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/util/LinkedHashMap;

    invoke-direct {v11}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_10
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_18

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 p0, v7

    const-string v7, "common/data/"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-interface {v11, v7, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v7, p0

    goto :goto_10

    :cond_18
    const-string v7, "RPF_FILE"

    invoke-interface {v11, v10, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v13, "<?xml version=\"1.0\" encoding=\"UTF-8\"?><CDataFileMgr__ContentsOfDataFileXml><disabledFiles/><includedXmlFiles/><includedDataFiles/><dataFiles>"

    invoke-direct {v10, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v11}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_11
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_19

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    const-string v15, "<Item><filename>"

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 p0, v13

    move-object/from16 v13, v16

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, "</filename><fileType>"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, "</fileType><overlay value=\"false\"/><disabled value=\"true\"/><persistent value=\""

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "\"/></Item>"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, p0

    goto :goto_11

    :cond_19
    const-string v7, "</dataFiles><contentChangeSets><Item><changeSetName>"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v13, "</changeSetName><filesToDisable/><filesToEnable>"

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v11}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_12
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    const-string v13, "<Item>"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "</Item>"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_12

    :cond_1a
    const-string v7, "</filesToEnable><txdToLoad/><txdToUnload/><residentResources/><unregisterResources/></Item></contentChangeSets><patchFiles/></CDataFileMgr__ContentsOfDataFileXml>"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "<?xml version=\"1.0\" encoding=\"UTF-8\"?><SSetupData><deviceName>"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, "</deviceName><datFile>content.xml</datFile><timeStamp>19/6/2016 09:55:00</timeStamp><nameHash>"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "</nameHash><contentChangeSetGroups><Item><NameHash>GROUP_STARTUP</NameHash><ContentChangeSets><Item>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "</Item></ContentChangeSets></Item></contentChangeSetGroups><type>EXTRACONTENT_COMPAT_PACK</type><order value=\"9\"/></SSetupData>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 28
    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSPackMaker;->dir(Ljava/lang/String;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v2

    const-string v5, "android"

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSPackMaker;->dir(Ljava/lang/String;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v5

    const-string v6, "models"

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSPackMaker;->dir(Ljava/lang/String;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v5

    const-string v6, "cdimages"

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSPackMaker;->dir(Ljava/lang/String;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v5

    invoke-static {v3, v9}, Lcom/thegwchr/fuzzy/NSPackMaker;->bin(Ljava/lang/String;Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    const-string v3, "common"

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSPackMaker;->dir(Ljava/lang/String;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v3

    const-string v5, "data"

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSPackMaker;->dir(Ljava/lang/String;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v3

    invoke-interface {v8}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_13
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/nio/file/Path;

    invoke-static {v6, v7}, Lcom/thegwchr/fuzzy/NSPackMaker;->bin(Ljava/lang/String;Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    goto :goto_13

    :cond_1b
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "content.xml"

    invoke-static {v0, v4, v3}, Lcom/thegwchr/fuzzy/NSPackMaker;->text(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/thegwchr/fuzzy/NSPackMaker;->bin(Ljava/lang/String;Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    const-string v3, "setup2.xml"

    invoke-static {v0, v3, v1}, Lcom/thegwchr/fuzzy/NSPackMaker;->text(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/thegwchr/fuzzy/NSPackMaker;->bin(Ljava/lang/String;Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/thegwchr/fuzzy/NSPackMaker$N;->add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;

    invoke-interface {v0, v12}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/NSPackMaker;->writeRpf(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSPackMaker$N;)V

    return-object v0

    .line 27
    :cond_1c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Model name too long"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 26
    :cond_1d
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ZIP must include "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " and all model files; individual assets cannot form a ready DLC."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :catchall_2
    move-exception v0

    move-object v1, v0

    :try_start_6
    invoke-virtual {v5}, Lcom/thegwchr/fuzzy/NSNestedZip;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_14

    :catchall_3
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14
    throw v1
.end method

.method static dir(Ljava/lang/String;)Lcom/thegwchr/fuzzy/NSPackMaker$N;
    .locals 3

    .line 15
    new-instance v0, Lcom/thegwchr/fuzzy/NSPackMaker$N;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/thegwchr/fuzzy/NSPackMaker$N;-><init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V

    return-object v0
.end method

.method static get([BI)J
    .locals 7

    .line 17
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static install(Ljava/io/InputStream;Ljava/nio/file/Path;ILjava/util/Set;)Ljava/lang/String;
    .locals 4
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

    .line 29
    sget v0, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/NSImportR3;->check(Ljava/io/InputStream;I)Ljava/io/InputStream;

    move-result-object p0

    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object p0, v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Ljava/io/BufferedInputStream;->mark(I)V

    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->read()I

    move-result v2

    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->reset()V

    const/16 v3, 0x37

    if-eq v2, v3, :cond_0

    if-nez v0, :cond_1

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/NSZipImport;->install(Ljava/io/InputStream;Ljava/nio/file/Path;ILjava/util/Set;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {p1, v2}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    const-string v2, ".ns-convert-"

    new-array v3, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {p1, v2, v3}, Ljava/nio/file/Files;->createTempDirectory(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v2

    :try_start_0
    const/4 v3, 0x4

    if-ne v0, v3, :cond_2

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/NSAutoPed;->convert(Ljava/io/InputStream;Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object p0

    goto :goto_0

    :cond_2
    invoke-static {p0, v2, v0}, Lcom/thegwchr/fuzzy/NSPackMaker;->convert(Ljava/io/InputStream;Ljava/nio/file/Path;I)Ljava/nio/file/Path;

    move-result-object p0

    :goto_0
    new-array v0, v1, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    invoke-static {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/NSZipImport;->install(Ljava/io/InputStream;Ljava/nio/file/Path;ILjava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/thegwchr/fuzzy/NSAutoPed;->describe(Ljava/lang/String;Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz p0, :cond_3

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :cond_3
    new-array p0, v1, [Ljava/nio/file/FileVisitOption;

    invoke-static {v2, p0}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object p0

    :try_start_3
    invoke-static {}, Ljava/util/Comparator;->reverseOrder()Ljava/util/Comparator;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance p3, Lcom/thegwchr/fuzzy/NSPackMaker$$ExternalSyntheticLambda1;

    invoke-direct {p3}, Lcom/thegwchr/fuzzy/NSPackMaker$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p0, :cond_4

    invoke-interface {p0}, Ljava/util/stream/Stream;->close()V

    :cond_4
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_5

    :try_start_4
    invoke-interface {p0}, Ljava/util/stream/Stream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    throw p1

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_6

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_2
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    move-exception p0

    new-array p1, v1, [Ljava/nio/file/FileVisitOption;

    invoke-static {v2, p1}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object p1

    :try_start_7
    invoke-static {}, Ljava/util/Comparator;->reverseOrder()Ljava/util/Comparator;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance p3, Lcom/thegwchr/fuzzy/NSPackMaker$$ExternalSyntheticLambda1;

    invoke-direct {p3}, Lcom/thegwchr/fuzzy/NSPackMaker$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    if-eqz p1, :cond_7

    invoke-interface {p1}, Ljava/util/stream/Stream;->close()V

    :cond_7
    throw p0

    :catchall_5
    move-exception p0

    if-eqz p1, :cond_8

    :try_start_8
    invoke-interface {p1}, Ljava/util/stream/Stream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_3

    :catchall_6
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_3
    throw p0
.end method

.method static synthetic lambda$install$1(Ljava/nio/file/Path;)V
    .locals 0

    .line 29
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

.method static synthetic lambda$writeRpf$0(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Ljava/lang/String;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->name:Ljava/lang/String;

    return-object p0
.end method

.method static le(Ljava/io/RandomAccessFile;JI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    mul-int/lit8 v1, v0, 0x8

    ushr-long v1, p1, v1

    long-to-int v1, v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p0, v1}, Ljava/io/RandomAccessFile;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static models(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSXmlCompat;->parse(Ljava/nio/file/Path;)Lorg/w3c/dom/Document;

    move-result-object p0

    const/4 v1, 0x0

    invoke-interface {p0, p1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object p0

    new-instance p1, Ljava/util/TreeSet;

    invoke-direct {p1}, Ljava/util/TreeSet;-><init>()V

    :goto_0
    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-interface {p0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "[a-z0-9_]+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p1, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid model name in metadata"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-virtual {p1}, Ljava/util/TreeSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Metadata contains no model names"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static res(Ljava/lang/String;Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSPackMaker$N;
    .locals 2

    .line 15
    new-instance v0, Lcom/thegwchr/fuzzy/NSPackMaker$N;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lcom/thegwchr/fuzzy/NSPackMaker$N;-><init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V

    return-object v0
.end method

.method static text(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-interface {p0, p1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/nio/file/OpenOption;

    invoke-static {p0, p1, p2}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    return-object p0
.end method

.method static writeRpf(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSPackMaker$N;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const-wide/16 v5, 0x0

    if-ge v3, v4, :cond_3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v7

    iput v7, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->nameOffset:I

    iget-object v7, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->name:Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/io/ByteArrayOutputStream;->write([B)V

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    iget-object v7, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->file:Ljava/nio/file/Path;

    if-nez v7, :cond_0

    iget-object v5, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->children:Ljava/util/List;

    new-instance v6, Lcom/thegwchr/fuzzy/NSPackMaker$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/thegwchr/fuzzy/NSPackMaker$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v6}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    iput v5, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->index:I

    iget-object v4, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->children:Ljava/util/List;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_0
    iget-object v7, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->file:Ljava/nio/file/Path;

    invoke-static {v7}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v7

    iput-wide v7, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    iget-wide v7, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    cmp-long v5, v7, v5

    if-lez v5, :cond_2

    iget-wide v5, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    const-wide v7, 0x80000000L

    cmp-long v5, v5, v7

    if-gtz v5, :cond_2

    iget-boolean v5, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->resource:Z

    if-eqz v5, :cond_1

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSPackMaker;->checkResource(Lcom/thegwchr/fuzzy/NSPackMaker$N;)V

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid file size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v4, Lcom/thegwchr/fuzzy/NSPackMaker$N;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 21
    :cond_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const v4, 0xffff

    if-gt v3, v4, :cond_14

    :goto_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const/16 v4, 0x10

    rem-int/2addr v3, v4

    if-eqz v3, :cond_4

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    int-to-long v7, v3

    const-wide/16 v9, 0x10

    mul-long/2addr v7, v9

    add-long/2addr v7, v9

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    int-to-long v9, v3

    add-long/2addr v7, v9

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/NSPackMaker;->ceil(J)J

    move-result-wide v7

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/thegwchr/fuzzy/NSPackMaker$N;

    iget-object v10, v9, Lcom/thegwchr/fuzzy/NSPackMaker$N;->file:Ljava/nio/file/Path;

    if-eqz v10, :cond_5

    iput-wide v7, v9, Lcom/thegwchr/fuzzy/NSPackMaker$N;->sector:J

    iget-wide v9, v9, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    invoke-static {v9, v10}, Lcom/thegwchr/fuzzy/NSPackMaker;->ceil(J)J

    move-result-wide v9

    add-long/2addr v7, v9

    const-wide/32 v9, 0x7fffff

    cmp-long v9, v7, v9

    if-gez v9, :cond_6

    goto :goto_3

    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 22
    :cond_7
    new-instance v3, Ljava/io/RandomAccessFile;

    invoke-interface/range {p0 .. p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v9

    const-string v10, "rw"

    invoke-direct {v3, v9, v10}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v3, v5, v6}, Ljava/io/RandomAccessFile;->setLength(J)V

    const-wide/32 v9, 0x52504637

    const/4 v11, 0x4

    invoke-static {v3, v9, v10, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v9

    int-to-long v9, v9

    invoke-static {v3, v9, v10, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v9

    int-to-long v9, v9

    invoke-static {v3, v9, v10, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    const-wide/32 v9, 0x4e45504f

    invoke-static {v3, v9, v10, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-wide/32 v12, 0xffffff

    const/4 v14, 0x2

    if-eqz v10, :cond_d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;

    iget-object v15, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->file:Ljava/nio/file/Path;

    if-nez v15, :cond_8

    iget v12, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->nameOffset:I

    int-to-long v12, v12

    invoke-static {v3, v12, v13, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    const-wide/32 v12, 0x7fffff00

    invoke-static {v3, v12, v13, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    iget v12, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->index:I

    int-to-long v12, v12

    invoke-static {v3, v12, v13, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    iget-object v10, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->children:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    int-to-long v12, v10

    invoke-static {v3, v12, v13, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    goto :goto_9

    :cond_8
    iget v15, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->nameOffset:I

    int-to-long v5, v15

    invoke-static {v3, v5, v6, v14}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    iget-boolean v5, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->resource:Z

    if-eqz v5, :cond_9

    iget-wide v5, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    goto :goto_5

    :cond_9
    const-wide/16 v5, 0x0

    :goto_5
    const/4 v12, 0x3

    invoke-static {v3, v5, v6, v12}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    iget-wide v5, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->sector:J

    iget-boolean v13, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->resource:Z

    if-eqz v13, :cond_a

    const/high16 v13, 0x800000

    goto :goto_6

    :cond_a
    move v13, v2

    :goto_6
    int-to-long v13, v13

    or-long/2addr v5, v13

    invoke-static {v3, v5, v6, v12}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    iget-boolean v5, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->resource:Z

    if-eqz v5, :cond_b

    iget v5, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->sys:I

    int-to-long v5, v5

    goto :goto_7

    :cond_b
    iget-wide v5, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    :goto_7
    invoke-static {v3, v5, v6, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    iget-boolean v5, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->resource:Z

    if-eqz v5, :cond_c

    iget v5, v10, Lcom/thegwchr/fuzzy/NSPackMaker$N;->gfx:I

    int-to-long v5, v5

    goto :goto_8

    :cond_c
    const-wide/16 v5, 0x0

    :goto_8
    invoke-static {v3, v5, v6, v11}, Lcom/thegwchr/fuzzy/NSPackMaker;->le(Ljava/io/RandomAccessFile;JI)V

    :goto_9
    const-wide/16 v5, 0x0

    goto :goto_4

    :cond_d
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/RandomAccessFile;->write([B)V

    const/high16 v1, 0x10000

    new-array v1, v1, [B

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-wide/16 v9, 0x200

    if-eqz v5, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;

    iget-object v6, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->file:Ljava/nio/file/Path;

    if-eqz v6, :cond_11

    iget-wide v14, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->sector:J

    mul-long/2addr v14, v9

    invoke-virtual {v3, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v6, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->file:Ljava/nio/file/Path;

    new-array v9, v2, [Ljava/nio/file/OpenOption;

    invoke-static {v6, v9}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-boolean v9, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->resource:Z

    if-eqz v9, :cond_e

    iget-wide v9, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    cmp-long v9, v9, v12

    if-ltz v9, :cond_e

    new-array v9, v4, [B

    new-instance v10, Ljava/io/DataInputStream;

    invoke-direct {v10, v6}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v10, v9}, Ljava/io/DataInputStream;->readFully([B)V

    iget-wide v10, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    long-to-int v10, v10

    int-to-byte v10, v10

    const/4 v11, 0x7

    aput-byte v10, v9, v11

    iget-wide v10, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    const/16 v14, 0x8

    ushr-long/2addr v10, v14

    long-to-int v10, v10

    int-to-byte v10, v10

    const/16 v11, 0xe

    aput-byte v10, v9, v11

    iget-wide v10, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    ushr-long/2addr v10, v4

    long-to-int v10, v10

    int-to-byte v10, v10

    const/4 v11, 0x5

    aput-byte v10, v9, v11

    iget-wide v10, v5, Lcom/thegwchr/fuzzy/NSPackMaker$N;->size:J

    const/16 v5, 0x18

    ushr-long/2addr v10, v5

    long-to-int v5, v10

    int-to-byte v5, v5

    const/4 v10, 0x2

    aput-byte v5, v9, v10

    invoke-virtual {v3, v9}, Ljava/io/RandomAccessFile;->write([B)V

    goto :goto_b

    :cond_e
    const/4 v10, 0x2

    :goto_b
    invoke-virtual {v6, v1}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v9, -0x1

    if-eq v5, v9, :cond_f

    invoke-virtual {v3, v1, v2, v5}, Ljava/io/RandomAccessFile;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_b

    :cond_f
    if-eqz v6, :cond_12

    :try_start_2
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_d

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_10

    :try_start_3
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10
    :goto_c
    throw v1

    :cond_11
    move v10, v14

    :cond_12
    :goto_d
    move v14, v10

    goto :goto_a

    :cond_13
    mul-long/2addr v7, v9

    invoke-virtual {v3, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_2
    move-exception v0

    move-object v1, v0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_e

    :catchall_3
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v1

    .line 21
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Too many filenames"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
