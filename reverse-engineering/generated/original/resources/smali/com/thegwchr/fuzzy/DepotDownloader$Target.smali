.class final Lcom/thegwchr/fuzzy/DepotDownloader$Target;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/DepotDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Target"
.end annotation


# instance fields
.field channel:Ljava/nio/channels/FileChannel;

.field final chunks:I

.field final chunksFile:Ljava/io/File;

.field data:Ljava/io/RandomAccessFile;

.field digest:Ljava/security/MessageDigest;

.field final done:[Z

.field hashedTo:J

.field final item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

.field final part:Ljava/io/File;

.field remaining:I

.field sidecar:Ljava/io/RandomAccessFile;

.field final synthetic this$0:Lcom/thegwchr/fuzzy/DepotDownloader;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/DepotDownloader;Lcom/thegwchr/fuzzy/DepotDownloader$Item;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->this$0:Lcom/thegwchr/fuzzy/DepotDownloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object p1, p2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->sha256:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".fuzzy-part"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->part:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->sha256:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".fuzzy-chunks"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    iget-wide p1, p2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    const-wide/32 v0, 0x1ffffff

    add-long/2addr p1, v0

    const-wide/32 v0, 0x2000000

    div-long/2addr p1, v0

    const-wide/16 v0, 0x1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    iput p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunks:I

    new-array p1, p1, [Z

    iput-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->data:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->sidecar:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->data:Ljava/io/RandomAccessFile;

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->sidecar:Ljava/io/RandomAccessFile;

    return-void
.end method

.method complete()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->digest:Ljava/security/MessageDigest;

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v4, v1, v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "%02x"

    invoke-static {v5, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->close()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->sha256:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->part:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/system/Os;->rename(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->this$0:Lcom/thegwchr/fuzzy/DepotDownloader;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/DepotDownloader;->access$000(Lcom/thegwchr/fuzzy/DepotDownloader;)Lcom/thegwchr/fuzzy/DepotDownloader$Verified;

    move-result-object v0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->relative:Ljava/lang/String;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->sha256:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p0}, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;->remember(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->part:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SHA-256 mismatch for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method end(I)J
    .locals 4

    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-wide v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    add-int/lit8 p1, p1, 0x1

    int-to-long p0, p1

    const-wide/32 v2, 0x2000000

    mul-long/2addr p0, v2

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method declared-synchronized finished(I)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->channel:Ljava/nio/channels/FileChannel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->force(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->sidecar:Ljava/io/RandomAccessFile;

    int-to-long v3, p1

    invoke-virtual {v0, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->sidecar:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, v2}, Ljava/io/RandomAccessFile;->write(I)V

    iget p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->remaining:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->remaining:I

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->hashContiguous()V

    iget p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->remaining:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    move v1, v2

    :cond_0
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized hashContiguous()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/high16 v0, 0x100000

    :try_start_0
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    :cond_0
    iget-wide v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->hashedTo:J

    iget-object v3, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-wide v3, v3, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    cmp-long v3, v1, v3

    if-gez v3, :cond_3

    const-wide/32 v3, 0x2000000

    div-long/2addr v1, v3

    long-to-int v1, v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    aget-boolean v2, v2, v1

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v1}, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->end(I)J

    move-result-wide v1

    :goto_0
    iget-wide v3, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->hashedTo:J

    cmp-long v3, v3, v1

    if-gez v3, :cond_0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->capacity()I

    move-result v3

    int-to-long v3, v3

    iget-wide v5, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->hashedTo:J

    sub-long v5, v1, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->channel:Ljava/nio/channels/FileChannel;

    iget-wide v4, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->hashedTo:J

    invoke-virtual {v3, v0, v4, v5}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v3

    if-lez v3, :cond_2

    iget-object v4, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->digest:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v3}, Ljava/security/MessageDigest;->update([BII)V

    iget-wide v4, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->hashedTo:J

    int-to-long v6, v3

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->hashedTo:J

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Short read hashing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method open()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->part:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot create "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->part:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-wide v2, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->part:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Cannot reset partial file"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->part:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-wide v7, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    cmp-long v2, v0, v7

    if-nez v2, :cond_6

    iget v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunks:I

    new-array v0, v0, [B

    new-instance v1, Ljava/io/RandomAccessFile;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    const-string v7, "r"

    invoke-direct {v1, v2, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v7

    iget v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunks:I

    int-to-long v9, v2

    cmp-long v2, v7, v9

    if-nez v2, :cond_4

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_5

    :cond_4
    :goto_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    move v1, v5

    :goto_3
    iget v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunks:I

    if-ge v1, v2, :cond_a

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    aget-byte v7, v0, v1

    if-ne v7, v6, :cond_5

    move v7, v6

    goto :goto_4

    :cond_5
    move v7, v5

    :goto_4
    aput-boolean v7, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :goto_5
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p0

    :cond_6
    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_7

    :cond_7
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot reset "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_7
    move v2, v5

    :goto_8
    iget v7, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunks:I

    if-ge v2, v7, :cond_9

    add-int/lit8 v7, v2, 0x1

    int-to-long v8, v7

    const-wide/32 v10, 0x2000000

    mul-long/2addr v8, v10

    cmp-long v8, v8, v0

    if-gtz v8, :cond_9

    iget-object v8, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    aput-boolean v6, v8, v2

    move v2, v7

    goto :goto_8

    :cond_9
    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-wide v7, v2, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    cmp-long v0, v0, v7

    if-nez v0, :cond_a

    cmp-long v0, v7, v3

    if-lez v0, :cond_a

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    invoke-static {v0, v6}, Ljava/util/Arrays;->fill([ZZ)V

    :cond_a
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->part:Ljava/io/File;

    const-string v2, "rw"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->data:Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->item:Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    iget-wide v7, v1, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    invoke-virtual {v0, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->data:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->channel:Ljava/nio/channels/FileChannel;

    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunksFile:Ljava/io/File;

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->sidecar:Ljava/io/RandomAccessFile;

    iget v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunks:I

    new-array v0, v0, [B

    move v1, v5

    :goto_9
    iget v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->chunks:I

    if-ge v1, v2, :cond_b

    iget-object v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    aget-boolean v2, v2, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_b
    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->sidecar:Ljava/io/RandomAccessFile;

    int-to-long v7, v2

    invoke-virtual {v1, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->sidecar:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->sidecar:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->digest:Ljava/security/MessageDigest;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->done:[Z

    array-length v1, v0

    :goto_a
    if-ge v5, v1, :cond_d

    aget-boolean v2, v0, v5

    if-nez v2, :cond_c

    iget v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->remaining:I

    add-int/2addr v2, v6

    iput v2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Target;->remaining:I

    :cond_c
    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    :cond_d
    return-void
.end method

.method start(I)J
    .locals 2

    int-to-long p0, p1

    const-wide/32 v0, 0x2000000

    mul-long/2addr p0, v0

    return-wide p0
.end method
