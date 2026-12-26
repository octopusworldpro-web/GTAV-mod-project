.class public Lcom/openiv/gtavloader/rpf/RpfArchive;
.super Ljava/lang/Object;
.source "RpfArchive.java"


# static fields
.field public static final DIR_MAGIC_OFFSET:I = 0x7fffff

.field public static final ENC_AES:I = 0xffffff9

.field public static final ENC_NG:I = 0xfefffff

.field public static final ENC_NONE:I = 0x0

.field public static final ENC_OPEN:I = 0x4e45504f

.field public static final RPF7_MAGIC:I = 0x52504637

.field public static final RPF7_MAGIC_ALT:I = 0x37465052


# instance fields
.field private final allEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/openiv/gtavloader/rpf/RpfEntry;",
            ">;"
        }
    .end annotation
.end field

.field private archiveFile:Ljava/io/File;

.field private encryption:I

.field private entryCount:I

.field private isEncrypted:Z

.field private magic:I

.field private namesLength:I

.field private root:Lcom/openiv/gtavloader/rpf/RpfDirectory;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    return-void
.end method

.method private buildDirectoryTree(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/openiv/gtavloader/rpf/RpfDirectory;",
            "Ljava/util/List<",
            "Lcom/openiv/gtavloader/rpf/RpfEntry;",
            ">;)V"
        }
    .end annotation

    .line 228
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getEntriesIndex()I

    move-result v0

    .line 229
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getEntriesCount()I

    move-result v1

    .line 230
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 231
    add-int v3, v0, v2

    .line 232
    if-ltz v3, :cond_0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 233
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 234
    invoke-virtual {p1, v3}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->addChild(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 235
    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 236
    check-cast v3, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-direct {p0, v3, p2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->buildDirectoryTree(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/util/List;)V

    .line 230
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 240
    :cond_1
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->sortChildren()V

    .line 241
    return-void
.end method

.method private compressDeflate([B)[B
    .locals 4

    .line 548
    new-instance v0, Ljava/util/zip/Deflater;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    .line 549
    invoke-virtual {v0, p1}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 550
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 551
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p1, p1

    invoke-direct {v1, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 552
    const/16 p1, 0x2000

    new-array p1, p1, [B

    .line 553
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v2

    if-nez v2, :cond_0

    .line 554
    invoke-virtual {v0, p1}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v2

    .line 555
    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 556
    goto :goto_0

    .line 557
    :cond_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 558
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1
.end method

.method private decompressDeflate([BI)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 318
    invoke-virtual {v0, p1}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 319
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    array-length p2, p1

    mul-int/lit8 p2, p2, 0x2

    :goto_0
    invoke-direct {v1, p2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 320
    const/16 p2, 0x2000

    new-array p2, p2, [B

    .line 322
    :goto_1
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v3

    if-nez v3, :cond_3

    .line 323
    invoke-virtual {v0, p2}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v3

    .line 324
    if-lez v3, :cond_1

    .line 325
    invoke-virtual {v1, p2, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2

    .line 326
    :cond_1
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v2
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    .line 327
    goto :goto_3

    .line 329
    :cond_2
    :goto_2
    goto :goto_1

    .line 348
    :cond_3
    :goto_3
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 349
    :goto_4
    goto :goto_8

    .line 348
    :catchall_0
    move-exception p1

    goto :goto_9

    .line 330
    :catch_0
    move-exception v3

    .line 331
    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 332
    new-instance v4, Ljava/util/zip/Inflater;

    invoke-direct {v4, v2}, Ljava/util/zip/Inflater;-><init>(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 333
    :try_start_2
    invoke-virtual {v4, p1}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 334
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 336
    :goto_5
    :try_start_3
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->finished()Z

    move-result p1

    if-nez p1, :cond_6

    .line 337
    invoke-virtual {v4, p2}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result p1

    .line 338
    if-lez p1, :cond_4

    .line 339
    invoke-virtual {v1, p2, v2, p1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_6

    .line 340
    :cond_4
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result p1
    :try_end_3
    .catch Ljava/util/zip/DataFormatException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p1, :cond_5

    .line 341
    goto :goto_7

    .line 343
    :cond_5
    :goto_6
    goto :goto_5

    .line 346
    :cond_6
    :goto_7
    nop

    .line 348
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    goto :goto_4

    .line 350
    :goto_8
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    .line 344
    :catch_1
    move-exception p1

    .line 345
    :try_start_4
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {v3}, Ljava/util/zip/DataFormatException;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Deflate decompression error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 348
    :catchall_1
    move-exception p1

    move-object v0, v4

    :goto_9
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 349
    goto :goto_b

    :goto_a
    throw p1

    :goto_b
    goto :goto_a
.end method

.method private getCurrentAllocatedBytes(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)I
    .locals 5

    .line 381
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileOffset()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 382
    :cond_0
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileOffset()I

    move-result p1

    .line 383
    nop

    .line 385
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const v1, 0x7fffffff

    const v2, 0x7fffffff

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 386
    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_1

    .line 387
    check-cast v3, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 388
    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileOffset()I

    move-result v3

    .line 389
    if-le v3, p1, :cond_1

    if-ge v3, v2, :cond_1

    .line 390
    move v2, v3

    .line 393
    :cond_1
    goto :goto_0

    .line 395
    :cond_2
    if-eq v2, v1, :cond_3

    .line 396
    sub-int/2addr v2, p1

    mul-int/lit16 v2, v2, 0x200

    return v2

    .line 398
    :cond_3
    return v1
.end method

.method private static readNullTerminatedString([BI)Ljava/lang/String;
    .locals 3

    .line 244
    if-ltz p1, :cond_2

    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 245
    :cond_0
    move v0, p1

    .line 246
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget-byte v1, p0, v0

    if-eqz v1, :cond_1

    .line 247
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 249
    :cond_1
    new-instance v1, Ljava/lang/String;

    sub-int/2addr v0, p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, p1, v0, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1

    .line 244
    :cond_2
    :goto_1
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method public addDirectory(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 520
    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 521
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 522
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 524
    invoke-virtual {p1, p2}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->findChild(Ljava/lang/String;)Lcom/openiv/gtavloader/rpf/RpfEntry;

    move-result-object v0

    .line 525
    if-nez v0, :cond_1

    .line 529
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-direct {v0}, Lcom/openiv/gtavloader/rpf/RpfDirectory;-><init>()V

    .line 530
    invoke-virtual {v0, p2}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->setName(Ljava/lang/String;)V

    .line 531
    invoke-virtual {p1, v0}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->addChild(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 532
    iget-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->rebuildInPlace()V

    .line 534
    return-void

    .line 526
    :cond_1
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "An item named \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\' already exists"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 522
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Folder name cannot be empty"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addFile(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/lang/String;[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 494
    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 495
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 496
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 498
    invoke-virtual {p1, p2}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->findChild(Ljava/lang/String;)Lcom/openiv/gtavloader/rpf/RpfEntry;

    move-result-object v0

    .line 499
    if-eqz v0, :cond_2

    .line 500
    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    .line 503
    invoke-virtual {p1, v0}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->removeChild(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 504
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 501
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "An item with this name already exists and is a folder"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 507
    :cond_2
    :goto_0
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-direct {v0}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;-><init>()V

    .line 508
    invoke-virtual {v0, p2}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setName(Ljava/lang/String;)V

    .line 509
    array-length p2, p3

    invoke-virtual {v0, p2}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setUncompressedSize(I)V

    .line 510
    invoke-virtual {v0, p3}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setInMemoryData([B)V

    .line 511
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setResource(Z)V

    .line 512
    invoke-virtual {v0, p2}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setEncrypted(Z)V

    .line 514
    invoke-virtual {p1, v0}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->addChild(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 515
    iget-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->rebuildInPlace()V

    .line 517
    return-void

    .line 496
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "File name cannot be empty"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public deleteEntry(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 537
    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-eq p1, v0, :cond_1

    .line 540
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getParent()Lcom/openiv/gtavloader/rpf/RpfDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 541
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getParent()Lcom/openiv/gtavloader/rpf/RpfDirectory;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->removeChild(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 543
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 544
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->rebuildInPlace()V

    .line 545
    return-void

    .line 538
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Cannot delete the root folder"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public extractDirectoryToDisk(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 366
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 368
    :cond_0
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 369
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 370
    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 371
    check-cast v0, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {p0, v0, v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->extractDirectoryToDisk(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/io/File;)V

    goto :goto_1

    .line 373
    :cond_1
    check-cast v0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-virtual {p0, v0, v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->extractFileToDisk(Lcom/openiv/gtavloader/rpf/RpfFileEntry;Ljava/io/File;)V

    .line 375
    :goto_1
    goto :goto_0

    .line 376
    :cond_2
    return-void
.end method

.method public extractFileBytes(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getInMemoryData()[B

    move-result-object v0

    if-eqz v0, :cond_0

    .line 256
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getInMemoryData()[B

    move-result-object p1

    return-object p1

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 263
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileOffset()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x200

    mul-long v0, v0, v2

    .line 264
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileSize()I

    move-result v2

    .line 265
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getUncompressedSize()I

    move-result v3

    .line 267
    new-instance v4, Ljava/io/RandomAccessFile;

    iget-object v5, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    const-string v6, "r"

    invoke-direct {v4, v5, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 268
    :try_start_0
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v5

    cmp-long v7, v0, v5

    if-gez v7, :cond_d

    .line 271
    invoke-virtual {v4, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 273
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource()Z

    move-result v0

    const v1, 0xffffff9

    if-eqz v0, :cond_5

    .line 274
    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    .line 275
    :goto_0
    if-gtz v2, :cond_2

    const/16 v2, 0x400

    .line 276
    :cond_2
    new-array v0, v2, [B

    .line 277
    invoke-virtual {v4, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 279
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isEncrypted()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 280
    iget v3, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    if-ne v3, v1, :cond_3

    .line 281
    invoke-static {v0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptAes([B)[B

    move-result-object v0

    goto :goto_1

    .line 283
    :cond_3
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptNg([BLjava/lang/String;I)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    :cond_4
    :goto_1
    nop

    .line 313
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    .line 287
    return-object v0

    .line 291
    :cond_5
    if-lez v2, :cond_6

    move v0, v2

    goto :goto_2

    :cond_6
    move v0, v3

    .line 292
    :goto_2
    const/4 v5, 0x0

    if-gtz v0, :cond_7

    :try_start_1
    new-array p1, v5, [B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 313
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    .line 292
    return-object p1

    .line 294
    :cond_7
    :try_start_2
    new-array v0, v0, [B

    .line 295
    invoke-virtual {v4, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 297
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isEncrypted()Z

    move-result v6

    if-eqz v6, :cond_a

    .line 298
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getEncryptionType()I

    move-result v6

    .line 299
    if-eq v6, v1, :cond_9

    const/4 v7, 0x1

    if-ne v6, v7, :cond_8

    iget v6, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    if-ne v6, v1, :cond_8

    goto :goto_3

    .line 302
    :cond_8
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptNg([BLjava/lang/String;I)[B

    move-result-object v0

    goto :goto_4

    .line 300
    :cond_9
    :goto_3
    invoke-static {v0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptAes([B)[B

    move-result-object v0

    .line 306
    :cond_a
    :goto_4
    if-lez v2, :cond_b

    if-ge v2, v3, :cond_b

    .line 307
    invoke-direct {p0, v0, v3}, Lcom/openiv/gtavloader/rpf/RpfArchive;->decompressDeflate([BI)[B

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 313
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    .line 307
    return-object p1

    .line 308
    :cond_b
    if-lez v2, :cond_c

    if-nez v3, :cond_c

    .line 309
    :try_start_3
    invoke-direct {p0, v0, v5}, Lcom/openiv/gtavloader/rpf/RpfArchive;->decompressDeflate([BI)[B

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 313
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    .line 309
    return-object p1

    .line 311
    :cond_c
    nop

    .line 313
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    .line 311
    return-object v0

    .line 269
    :cond_d
    :try_start_4
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "File offset is outside the archive: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 267
    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    invoke-static {p1, v0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_5
    throw p1

    .line 260
    :cond_e
    new-instance p1, Ljava/io/IOException;

    const-string v0, "RPF archive file not found"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public extractFileToDisk(Lcom/openiv/gtavloader/rpf/RpfFileEntry;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 354
    invoke-virtual {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->extractFileBytes(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)[B

    move-result-object p1

    .line 355
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 356
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 357
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 359
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 360
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 361
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 362
    return-void

    .line 359
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-static {p1, p2}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method public getAllEntries()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/openiv/gtavloader/rpf/RpfEntry;",
            ">;"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    return-object v0
.end method

.method public getEncryption()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    return v0
.end method

.method public getEncryptionName()Ljava/lang/String;
    .locals 4

    .line 64
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    sparse-switch v0, :sswitch_data_0

    .line 69
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "0x%08X"

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 66
    :sswitch_0
    const-string v0, "OPEN (OpenIV Mod)"

    const-string v1, "OPEN (OpenIV Mod)"

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 67
    :sswitch_1
    const-string v0, "AES (Rockstar)"

    invoke-static {v0, v0}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 68
    :sswitch_2
    const-string v0, "NG (Rockstar Custom)"

    invoke-static {v0, v0}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 65
    :sswitch_3
    const-string v0, "NONE (No encryption)"

    const-string v1, "NONE (Unencrypted)"

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0xfefffff -> :sswitch_2
        0xffffff9 -> :sswitch_1
        0x4e45504f -> :sswitch_0
    .end sparse-switch
.end method

.method public getEntryCount()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->entryCount:I

    return v0
.end method

.method public getFile()Ljava/io/File;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    return-object v0
.end method

.method public getNamesLength()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->namesLength:I

    return v0
.end method

.method public getRoot()Lcom/openiv/gtavloader/rpf/RpfDirectory;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    return-object v0
.end method

.method public isEncrypted()Z
    .locals 1

    .line 60
    iget-boolean v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->isEncrypted:Z

    return v0
.end method

.method public open(Ljava/io/File;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_14

    .line 88
    iput-object v0, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    .line 89
    iget-object v2, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 91
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    invoke-direct {v2, v0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 92
    :try_start_0
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x10

    cmp-long v7, v3, v5

    if-ltz v7, :cond_13

    .line 96
    const/16 v3, 0x10

    new-array v4, v3, [B

    .line 97
    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 98
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 100
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    .line 101
    const/4 v9, 0x0

    aget-byte v10, v4, v9

    .line 102
    const/4 v11, 0x1

    aget-byte v12, v4, v11

    .line 103
    const/4 v13, 0x2

    aget-byte v14, v4, v13

    .line 104
    const/4 v15, 0x3

    aget-byte v4, v4, v15

    .line 106
    const v15, 0x52504637

    if-eq v8, v15, :cond_2

    const v11, 0x37465052

    if-eq v8, v11, :cond_2

    const/16 v11, 0x50

    const/16 v15, 0x46

    const/16 v9, 0x52

    const/16 v13, 0x37

    if-ne v10, v13, :cond_0

    if-ne v12, v15, :cond_0

    if-ne v14, v11, :cond_0

    if-eq v4, v9, :cond_2

    :cond_0
    if-ne v10, v9, :cond_1

    if-ne v12, v11, :cond_1

    if-ne v14, v15, :cond_1

    if-ne v4, v13, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v4, 0x1

    .line 110
    :goto_1
    if-eqz v4, :cond_12

    .line 113
    iput v8, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->magic:I

    .line 115
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->entryCount:I

    .line 116
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->namesLength:I

    .line 117
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    .line 119
    iget v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    const v7, 0xfefffff

    const v8, 0xffffff9

    if-eq v4, v8, :cond_4

    iget v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    if-ne v4, v7, :cond_3

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v4, 0x1

    :goto_3
    iput-boolean v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->isEncrypted:Z

    .line 121
    iget v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->entryCount:I

    if-lez v4, :cond_11

    iget v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->entryCount:I

    const v9, 0x7a120

    if-gt v4, v9, :cond_11

    .line 124
    iget v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->namesLength:I

    if-lez v4, :cond_10

    iget v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->namesLength:I

    const/high16 v9, 0x3200000

    if-gt v4, v9, :cond_10

    .line 129
    iget v4, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->entryCount:I

    mul-int/lit8 v4, v4, 0x10

    new-array v4, v4, [B

    .line 130
    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 133
    iget v9, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->namesLength:I

    new-array v9, v9, [B

    .line 134
    invoke-virtual {v2, v9}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 137
    iget v10, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    if-ne v10, v8, :cond_5

    .line 138
    invoke-static {v4}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptAes([B)[B

    move-result-object v4

    .line 139
    invoke-static {v9}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptAes([B)[B

    move-result-object v9

    goto :goto_4

    .line 140
    :cond_5
    iget v8, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    if-ne v8, v7, :cond_6

    .line 141
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v7

    .line 142
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    long-to-int v8, v7

    invoke-static {v4, v10, v8}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptNg([BLjava/lang/String;I)[B

    move-result-object v4

    .line 143
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0, v8}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptNg([BLjava/lang/String;I)[B

    move-result-object v9

    .line 146
    :cond_6
    :goto_4
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 149
    new-instance v7, Ljava/util/ArrayList;

    iget v8, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->entryCount:I

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 150
    const/4 v8, 0x0

    :goto_5
    iget v10, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->entryCount:I

    if-ge v8, v10, :cond_e

    .line 151
    mul-int/lit8 v10, v8, 0x10

    .line 152
    aget-byte v11, v4, v10

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v12, v10, 0x1

    aget-byte v12, v4, v12

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x8

    or-int/2addr v11, v12

    .line 153
    invoke-static {v9, v11}, Lcom/openiv/gtavloader/rpf/RpfArchive;->readNullTerminatedString([BI)Ljava/lang/String;

    move-result-object v12

    .line 155
    add-int/lit8 v13, v10, 0x5

    aget-byte v13, v4, v13

    and-int/lit16 v13, v13, 0xff

    add-int/lit8 v14, v10, 0x6

    aget-byte v14, v4, v14

    and-int/lit16 v14, v14, 0xff

    shl-int/lit8 v14, v14, 0x8

    or-int/2addr v13, v14

    add-int/lit8 v14, v10, 0x7

    aget-byte v14, v4, v14

    and-int/lit16 v14, v14, 0xff

    shl-int/2addr v14, v3

    or-int/2addr v13, v14

    .line 159
    add-int/lit8 v14, v10, 0x8

    invoke-virtual {v0, v14}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v14

    check-cast v14, Ljava/nio/ByteBuffer;

    .line 160
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v14

    .line 161
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v15

    .line 163
    const v5, 0x7fffff

    if-ne v13, v5, :cond_7

    .line 164
    new-instance v5, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-direct {v5}, Lcom/openiv/gtavloader/rpf/RpfDirectory;-><init>()V

    .line 165
    invoke-virtual {v5, v8}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->setIndex(I)V

    .line 166
    invoke-virtual {v5, v11}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->setNameOffset(I)V

    .line 167
    invoke-virtual {v5, v12}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->setName(Ljava/lang/String;)V

    .line 168
    invoke-virtual {v5, v14}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->setEntriesIndex(I)V

    .line 169
    invoke-virtual {v5, v15}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->setEntriesCount(I)V

    .line 170
    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    const-wide/16 v17, 0x10

    goto/16 :goto_b

    .line 172
    :cond_7
    new-instance v6, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-direct {v6}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;-><init>()V

    .line 173
    invoke-virtual {v6, v8}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setIndex(I)V

    .line 174
    invoke-virtual {v6, v11}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setNameOffset(I)V

    .line 175
    invoke-virtual {v6, v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setName(Ljava/lang/String;)V

    .line 177
    add-int/lit8 v11, v10, 0x2

    aget-byte v11, v4, v11

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v16, v10, 0x3

    aget-byte v5, v4, v16

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v5, v11

    add-int/lit8 v10, v10, 0x4

    aget-byte v10, v4, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/2addr v10, v3

    or-int/2addr v5, v10

    .line 181
    const/high16 v10, 0x800000

    and-int/2addr v10, v13

    if-eqz v10, :cond_8

    const/4 v10, 0x1

    goto :goto_6

    :cond_8
    const/4 v10, 0x0

    .line 182
    :goto_6
    invoke-virtual {v6, v10}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setResource(Z)V

    .line 183
    const v11, 0x7fffff

    and-int/2addr v11, v13

    invoke-virtual {v6, v11}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileOffset(I)V

    .line 185
    if-eqz v10, :cond_c

    .line 186
    invoke-virtual {v6, v14}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setSystemFlags(I)V

    .line 187
    invoke-virtual {v6, v15}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setGraphicsFlags(I)V

    .line 190
    const v10, 0xffffff

    if-ne v5, v10, :cond_9

    .line 191
    int-to-long v10, v11

    const-wide/16 v13, 0x200

    mul-long v10, v10, v13

    .line 192
    const-wide/16 v17, 0x10

    add-long v13, v10, v17

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v19

    cmp-long v15, v13, v19

    if-gtz v15, :cond_a

    .line 193
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v13

    .line 194
    invoke-virtual {v2, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 195
    new-array v5, v3, [B

    .line 196
    invoke-virtual {v2, v5}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 197
    invoke-virtual {v2, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 198
    const/4 v10, 0x7

    aget-byte v10, v5, v10

    and-int/lit16 v10, v10, 0xff

    const/16 v11, 0xe

    aget-byte v11, v5, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    or-int/2addr v10, v11

    const/4 v11, 0x5

    aget-byte v11, v5, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/2addr v11, v3

    or-int/2addr v10, v11

    const/4 v11, 0x2

    aget-byte v5, v5, v11

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x18

    or-int/2addr v5, v10

    goto :goto_7

    .line 190
    :cond_9
    const-wide/16 v17, 0x10

    .line 202
    :cond_a
    :goto_7
    invoke-virtual {v6, v5}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileSize(I)V

    .line 203
    if-lez v5, :cond_b

    goto :goto_8

    :cond_b
    const/4 v5, 0x0

    :goto_8
    invoke-virtual {v6, v5}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setUncompressedSize(I)V

    .line 204
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v10, ".ysc"

    invoke-virtual {v5, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v6, v5}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setEncrypted(Z)V

    goto :goto_a

    .line 206
    :cond_c
    const-wide/16 v17, 0x10

    invoke-virtual {v6, v5}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileSize(I)V

    .line 207
    invoke-virtual {v6, v14}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setUncompressedSize(I)V

    .line 208
    invoke-virtual {v6, v15}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setEncryptionType(I)V

    .line 209
    if-eqz v15, :cond_d

    const/4 v5, 0x1

    goto :goto_9

    :cond_d
    const/4 v5, 0x0

    :goto_9
    invoke-virtual {v6, v5}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setEncrypted(Z)V

    .line 211
    :goto_a
    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    :goto_b
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v5, v17

    goto/16 :goto_5

    .line 215
    :cond_e
    iget-object v0, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 218
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    const/4 v0, 0x0

    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/openiv/gtavloader/rpf/RpfEntry;

    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_f

    .line 219
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    iput-object v0, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 220
    iget-object v0, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-direct {v1, v0, v7}, Lcom/openiv/gtavloader/rpf/RpfArchive;->buildDirectoryTree(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    .line 225
    return-void

    .line 222
    :cond_f
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v3, "The first RPF entry is not a root folder"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 125
    :cond_10
    new-instance v0, Ljava/io/IOException;

    iget v3, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->namesLength:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid name table size: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 122
    :cond_11
    new-instance v0, Ljava/io/IOException;

    iget v3, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->entryCount:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid number of entries in RPF: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 111
    :cond_12
    new-instance v0, Ljava/io/IOException;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "Invalid RPF signature: 0x%08X (expected RPF7 / 0x%08X)"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const v6, 0x52504637

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    const/4 v5, 0x1

    aput-object v6, v7, v5

    invoke-static {v3, v4, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 93
    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v3, "File is too small for an RPF archive (< 16 bytes)"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 91
    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-static {v3, v2}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_c
    throw v3

    .line 85
    :cond_14
    new-instance v2, Ljava/io/IOException;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "File does not exist or is not readable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_e

    :goto_d
    throw v2

    :goto_e
    goto :goto_d
.end method

.method public rebuildArchive(Ljava/io/File;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 598
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-eqz v0, :cond_12

    .line 601
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 602
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 603
    iget-object v3, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->sortChildren()V

    .line 604
    iget-object v3, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 605
    iget-object v3, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 607
    nop

    .line 608
    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_2

    .line 609
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 610
    invoke-virtual {v7}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->sortChildren()V

    .line 611
    invoke-virtual {v7, v6}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->setEntriesIndex(I)V

    .line 612
    invoke-virtual {v7}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getChildren()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->setEntriesCount(I)V

    .line 613
    invoke-virtual {v7}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getChildren()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/2addr v6, v8

    .line 615
    invoke-virtual {v7}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getChildren()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 616
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 617
    invoke-virtual {v8}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 618
    check-cast v8, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 620
    :cond_0
    goto :goto_1

    .line 608
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 624
    :cond_2
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 625
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 626
    invoke-virtual {v5, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 627
    const-string v6, ""

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    const/4 v6, 0x0

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_4

    .line 630
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 631
    invoke-virtual {v7, v6}, Lcom/openiv/gtavloader/rpf/RpfEntry;->setIndex(I)V

    .line 632
    invoke-virtual {v7}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v8

    .line 633
    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    .line 634
    if-nez v9, :cond_3

    .line 635
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 636
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 637
    invoke-virtual {v5, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 638
    invoke-interface {v2, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    :cond_3
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/openiv/gtavloader/rpf/RpfEntry;->setNameOffset(I)V

    .line 629
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 642
    :cond_4
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 645
    nop

    .line 646
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    int-to-long v5, v5

    const-wide/16 v7, 0x10

    mul-long v5, v5, v7

    .line 647
    add-long/2addr v5, v7

    array-length v9, v2

    int-to-long v9, v9

    add-long/2addr v5, v9

    .line 648
    const-wide/16 v9, 0x1ff

    add-long/2addr v5, v9

    const-wide/16 v9, -0x200

    and-long/2addr v5, v9

    .line 650
    new-instance v9, Ljava/io/RandomAccessFile;

    iget-object v10, v1, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    const-string v11, "r"

    invoke-direct {v9, v10, v11}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 651
    :try_start_0
    new-instance v10, Ljava/io/RandomAccessFile;

    const-string v11, "rw"

    move-object/from16 v12, p1

    invoke-direct {v10, v12, v11}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 652
    const-wide/16 v11, 0x0

    :try_start_1
    invoke-virtual {v10, v11, v12}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 655
    const/16 v11, 0x10

    invoke-static {v11}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v12

    sget-object v13, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v12, v13}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v12

    .line 656
    const v13, 0x52504637

    invoke-virtual {v12, v13}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 657
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 658
    array-length v13, v2

    invoke-virtual {v12, v13}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 659
    const v13, 0x4e45504f    # 8.2759366E8f

    invoke-virtual {v12, v13}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 660
    invoke-virtual {v12}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/io/RandomAccessFile;->write([B)V

    .line 663
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v12

    mul-int/lit8 v12, v12, 0x10

    new-array v12, v12, [B

    invoke-virtual {v10, v12}, Ljava/io/RandomAccessFile;->write([B)V

    .line 666
    invoke-virtual {v10, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 669
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v12

    .line 670
    cmp-long v2, v12, v5

    if-gez v2, :cond_5

    .line 671
    sub-long/2addr v5, v12

    long-to-int v2, v5

    new-array v2, v2, [B

    invoke-virtual {v10, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 675
    :cond_5
    const/high16 v2, 0x10000

    new-array v5, v2, [B

    .line 676
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_10

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 677
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v13

    if-nez v13, :cond_f

    .line 678
    check-cast v12, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 679
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileOffset()I

    move-result v13

    int-to-long v13, v13

    const-wide/16 v15, 0x200

    mul-long v13, v13, v15

    .line 680
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v17

    div-long v7, v17, v15

    .line 681
    long-to-int v8, v7

    invoke-virtual {v12, v8}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileOffset(I)V

    .line 683
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getInMemoryData()[B

    move-result-object v7

    if-eqz v7, :cond_c

    .line 685
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getInMemoryData()[B

    move-result-object v7

    .line 686
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource()Z

    move-result v8

    if-eqz v8, :cond_6

    .line 687
    array-length v8, v7

    invoke-virtual {v12, v8}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileSize(I)V

    .line 688
    invoke-virtual {v10, v7}, Ljava/io/RandomAccessFile;->write([B)V

    goto/16 :goto_7

    .line 689
    :cond_6
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isTextOrXml()Z

    move-result v8

    if-eqz v8, :cond_7

    .line 690
    invoke-direct {v1, v7}, Lcom/openiv/gtavloader/rpf/RpfArchive;->compressDeflate([B)[B

    move-result-object v8

    .line 691
    array-length v13, v8

    invoke-virtual {v12, v13}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileSize(I)V

    .line 692
    array-length v7, v7

    invoke-virtual {v12, v7}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setUncompressedSize(I)V

    .line 693
    invoke-virtual {v12, v4}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setEncrypted(Z)V

    .line 694
    invoke-virtual {v10, v8}, Ljava/io/RandomAccessFile;->write([B)V

    .line 695
    goto :goto_7

    .line 696
    :cond_7
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isNestedRpf()Z

    move-result v8

    if-nez v8, :cond_9

    .line 697
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getName()Ljava/lang/String;

    move-result-object v8

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v13, ".awc"

    invoke-virtual {v8, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_9

    .line 698
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getName()Ljava/lang/String;

    move-result-object v8

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v13, ".bik"

    invoke-virtual {v8, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    goto :goto_4

    :cond_8
    const/4 v8, 0x0

    goto :goto_5

    :cond_9
    :goto_4
    const/4 v8, 0x1

    .line 699
    :goto_5
    if-nez v8, :cond_b

    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileSize()I

    move-result v8

    if-nez v8, :cond_a

    goto :goto_6

    .line 705
    :cond_a
    invoke-direct {v1, v7}, Lcom/openiv/gtavloader/rpf/RpfArchive;->compressDeflate([B)[B

    move-result-object v8

    .line 706
    array-length v13, v8

    invoke-virtual {v12, v13}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileSize(I)V

    .line 707
    array-length v7, v7

    invoke-virtual {v12, v7}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setUncompressedSize(I)V

    .line 708
    invoke-virtual {v12, v4}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setEncrypted(Z)V

    .line 709
    invoke-virtual {v10, v8}, Ljava/io/RandomAccessFile;->write([B)V

    goto :goto_7

    .line 700
    :cond_b
    :goto_6
    invoke-virtual {v12, v4}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileSize(I)V

    .line 701
    array-length v8, v7

    invoke-virtual {v12, v8}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setUncompressedSize(I)V

    .line 702
    invoke-virtual {v12, v4}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setEncrypted(Z)V

    .line 703
    invoke-virtual {v10, v7}, Ljava/io/RandomAccessFile;->write([B)V

    .line 712
    :goto_7
    goto :goto_a

    .line 714
    :cond_c
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileSize()I

    move-result v7

    if-lez v7, :cond_d

    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileSize()I

    move-result v7

    goto :goto_8

    :cond_d
    invoke-virtual {v12}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getUncompressedSize()I

    move-result v7

    .line 715
    :goto_8
    if-lez v7, :cond_e

    .line 716
    invoke-virtual {v9, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 717
    nop

    .line 718
    :goto_9
    if-lez v7, :cond_e

    .line 719
    invoke-static {v7, v2}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 720
    invoke-virtual {v9, v5, v4, v8}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 721
    invoke-virtual {v10, v5, v4, v8}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 722
    sub-int/2addr v7, v8

    .line 723
    goto :goto_9

    .line 729
    :cond_e
    :goto_a
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v7

    .line 730
    rem-long/2addr v7, v15

    long-to-int v8, v7

    .line 731
    if-eqz v8, :cond_f

    .line 732
    rsub-int v7, v8, 0x200

    new-array v7, v7, [B

    invoke-virtual {v10, v7}, Ljava/io/RandomAccessFile;->write([B)V

    .line 735
    :cond_f
    const-wide/16 v7, 0x10

    goto/16 :goto_3

    .line 738
    :cond_10
    const-wide/16 v2, 0x10

    invoke-virtual {v10, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 739
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    mul-int/lit8 v2, v2, 0x10

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 740
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 741
    invoke-virtual {v3, v2}, Lcom/openiv/gtavloader/rpf/RpfEntry;->write(Ljava/nio/ByteBuffer;)V

    .line 742
    goto :goto_b

    .line 743
    :cond_11
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 744
    :try_start_2
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V

    .line 745
    return-void

    .line 650
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_3
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_4
    invoke-static {v2, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_c
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_d

    :catchall_3
    move-exception v0

    move-object v3, v0

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_d
    throw v2

    .line 598
    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v2, "RPF structure is empty"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_f

    :goto_e
    throw v0

    :goto_f
    goto :goto_e
.end method

.method public rebuildInPlace()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 564
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 567
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 568
    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 569
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 570
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".bak"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 572
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 573
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 575
    :cond_2
    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->rebuildArchive(Ljava/io/File;)V

    .line 577
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 578
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 579
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 580
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to overwrite the original archive (file is busy)"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 584
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 585
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 591
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->open(Ljava/io/File;)V

    .line 592
    return-void

    .line 587
    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v2, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 588
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to save the rebuilt archive"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 565
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF archive not found"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public renameEntry(Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 477
    if-eqz p1, :cond_6

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-nez v0, :cond_0

    goto :goto_1

    .line 478
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->root:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-eq p1, v0, :cond_5

    .line 479
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 480
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 481
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 483
    :cond_1
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getParent()Lcom/openiv/gtavloader/rpf/RpfDirectory;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 484
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getParent()Lcom/openiv/gtavloader/rpf/RpfDirectory;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->findChild(Ljava/lang/String;)Lcom/openiv/gtavloader/rpf/RpfEntry;

    move-result-object v0

    .line 485
    if-eqz v0, :cond_3

    if-ne v0, p1, :cond_2

    goto :goto_0

    .line 486
    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "An item named \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\' already exists in this folder"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 489
    :cond_3
    :goto_0
    invoke-virtual {p1, p2}, Lcom/openiv/gtavloader/rpf/RpfEntry;->setName(Ljava/lang/String;)V

    .line 490
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->rebuildInPlace()V

    .line 491
    return-void

    .line 480
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Name cannot be empty"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 478
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cannot rename the root folder"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 477
    :cond_6
    :goto_1
    return-void
.end method

.method public replaceFile(Lcom/openiv/gtavloader/rpf/RpfFileEntry;[BZ)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 413
    array-length v0, p2

    .line 415
    const/4 v1, 0x0

    if-eqz p3, :cond_0

    .line 416
    invoke-direct {p0, p2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->compressDeflate([B)[B

    move-result-object p2

    .line 417
    array-length p3, p2

    goto :goto_0

    .line 419
    :cond_0
    nop

    .line 420
    const/4 p3, 0x0

    .line 423
    :goto_0
    array-length v2, p2

    .line 424
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getCurrentAllocatedBytes(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)I

    move-result v3

    .line 426
    new-instance v4, Ljava/io/RandomAccessFile;

    iget-object v5, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->archiveFile:Ljava/io/File;

    const-string v6, "rw"

    invoke-direct {v4, v5, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 428
    const-wide/16 v5, 0x200

    if-gt v2, v3, :cond_1

    :try_start_0
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileOffset()I

    move-result v2

    if-lez v2, :cond_1

    .line 429
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileOffset()I

    move-result v2

    int-to-long v2, v2

    mul-long v2, v2, v5

    goto :goto_1

    .line 431
    :cond_1
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    .line 432
    const-wide/16 v7, 0x1ff

    add-long/2addr v2, v7

    const-wide/16 v7, -0x200

    and-long/2addr v2, v7

    .line 433
    div-long v7, v2, v5

    long-to-int v8, v7

    invoke-virtual {p1, v8}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileOffset(I)V

    .line 436
    :goto_1
    invoke-virtual {v4, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 437
    invoke-virtual {v4, p2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 440
    array-length p2, p2

    int-to-long v7, p2

    add-long/2addr v2, v7

    rem-long/2addr v2, v5

    long-to-int p2, v2

    .line 441
    if-eqz p2, :cond_2

    .line 442
    rsub-int p2, p2, 0x200

    new-array p2, p2, [B

    invoke-virtual {v4, p2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 445
    :cond_2
    invoke-virtual {p1, p3}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setFileSize(I)V

    .line 446
    invoke-virtual {p1, v0}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setUncompressedSize(I)V

    .line 447
    invoke-virtual {p1, v1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->setEncrypted(Z)V

    .line 449
    iget p2, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    const p3, 0xffffff9

    const/16 v0, 0x10

    const-wide/16 v2, 0x10

    if-eq p2, p3, :cond_4

    iget p2, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    const p3, 0xfefffff

    if-ne p2, p3, :cond_3

    goto :goto_2

    .line 467
    :cond_3
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getIndex()I

    move-result p2

    int-to-long p2, p2

    mul-long p2, p2, v2

    add-long/2addr p2, v2

    .line 468
    invoke-virtual {v4, p2, p3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 469
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    sget-object p3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 470
    invoke-virtual {p1, p2}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->write(Ljava/nio/ByteBuffer;)V

    .line 471
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/io/RandomAccessFile;->write([B)V

    goto :goto_4

    .line 451
    :cond_4
    :goto_2
    const p1, 0x4e45504f    # 8.2759366E8f

    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->encryption:I

    .line 452
    iput-boolean v1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->isEncrypted:Z

    .line 453
    const-wide/16 p2, 0xc

    invoke-virtual {v4, p2, p3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 454
    const/4 p2, 0x4

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    sget-object p3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 455
    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 456
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/io/RandomAccessFile;->write([B)V

    .line 459
    invoke-virtual {v4, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 460
    iget-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfArchive;->allEntries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 461
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p3, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p3

    .line 462
    invoke-virtual {p2, p3}, Lcom/openiv/gtavloader/rpf/RpfEntry;->write(Ljava/nio/ByteBuffer;)V

    .line 463
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 464
    goto :goto_3

    .line 465
    :cond_5
    nop

    .line 473
    :goto_4
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    .line 474
    return-void

    .line 426
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p2

    invoke-static {p1, p2}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_5
    throw p1

    .line 408
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "RPF archive not found"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_7

    :goto_6
    throw p1

    :goto_7
    goto :goto_6
.end method
