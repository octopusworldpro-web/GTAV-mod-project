.class public Lcom/openiv/gtavloader/rpf/RpfFileEntry;
.super Lcom/openiv/gtavloader/rpf/RpfEntry;
.source "RpfFileEntry.java"


# instance fields
.field private encryptionType:I

.field private fileOffset:I

.field private fileSize:I

.field private graphicsFlags:I

.field private inMemoryData:[B

.field private isEncrypted:Z

.field private isResource:Z

.field private systemFlags:I

.field private uncompressedSize:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEntry;-><init>()V

    return-void
.end method


# virtual methods
.method public getEncryptionType()I
    .locals 1

    .line 69
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->encryptionType:I

    return v0
.end method

.method public getFileOffset()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->fileOffset:I

    return v0
.end method

.method public getFileSize()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->fileSize:I

    return v0
.end method

.method public getFormattedSize()Ljava/lang/String;
    .locals 8

    .line 116
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->uncompressedSize:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->uncompressedSize:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->fileSize:I

    :goto_0
    int-to-long v0, v0

    .line 117
    const-wide/16 v2, 0x400

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " B"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 118
    :cond_1
    const-wide/32 v2, 0x100000

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmp-long v6, v0, v2

    if-gez v6, :cond_2

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v0, v0

    const-wide/high16 v6, 0x4090000000000000L    # 1024.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v0, v1, v4

    const-string v0, "%.1f KB"

    invoke-static {v2, v0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 119
    :cond_2
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v0, v0

    const-wide/high16 v6, 0x4130000000000000L    # 1048576.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v0, v1, v4

    const-string v0, "%.1f MB"

    invoke-static {v2, v0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getGraphicsFlags()I
    .locals 1

    .line 85
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->graphicsFlags:I

    return v0
.end method

.method public getInMemoryData()[B
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->inMemoryData:[B

    return-object v0
.end method

.method public getSystemFlags()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->systemFlags:I

    return v0
.end method

.method public getUncompressedSize()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->uncompressedSize:I

    return v0
.end method

.method public isCompressed()Z
    .locals 1

    .line 93
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->fileSize:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDirectory()Z
    .locals 1

    .line 124
    const/4 v0, 0x0

    return v0
.end method

.method public isEncrypted()Z
    .locals 1

    .line 61
    iget-boolean v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isEncrypted:Z

    return v0
.end method

.method public isNestedRpf()Z
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".rpf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isResource()Z
    .locals 1

    .line 53
    iget-boolean v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource:Z

    return v0
.end method

.method public isTextOrXml()Z
    .locals 3

    .line 101
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isNestedRpf()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->name:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 103
    const-string v2, ".xml"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 104
    const-string v2, ".meta"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 105
    const-string v2, ".dat"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 106
    const-string v2, ".txt"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 107
    const-string v2, ".cfg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 108
    const-string v2, ".ini"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 109
    const-string v2, ".json"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 110
    const-string v2, ".csv"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 111
    const-string v2, ".pso"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 112
    const-string v2, ".log"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    .line 103
    :cond_2
    return v1

    .line 101
    :cond_3
    :goto_0
    return v1
.end method

.method public setEncrypted(Z)V
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isEncrypted:Z

    .line 66
    return-void
.end method

.method public setEncryptionType(I)V
    .locals 0

    .line 73
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->encryptionType:I

    .line 74
    return-void
.end method

.method public setFileOffset(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->fileOffset:I

    .line 42
    return-void
.end method

.method public setFileSize(I)V
    .locals 0

    .line 33
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->fileSize:I

    .line 34
    return-void
.end method

.method public setGraphicsFlags(I)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->graphicsFlags:I

    .line 90
    return-void
.end method

.method public setInMemoryData([B)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->inMemoryData:[B

    .line 23
    if-eqz p1, :cond_0

    .line 24
    array-length p1, p1

    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->uncompressedSize:I

    .line 26
    :cond_0
    return-void
.end method

.method public setResource(Z)V
    .locals 0

    .line 57
    iput-boolean p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource:Z

    .line 58
    return-void
.end method

.method public setSystemFlags(I)V
    .locals 0

    .line 81
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->systemFlags:I

    .line 82
    return-void
.end method

.method public setUncompressedSize(I)V
    .locals 0

    .line 49
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->uncompressedSize:I

    .line 50
    return-void
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 130
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->nameOffset:I

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 133
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->fileSize:I

    .line 134
    const v1, 0xffffff

    if-le v0, v1, :cond_0

    .line 135
    const v0, 0xffffff

    .line 137
    :cond_0
    and-int/lit16 v1, v0, 0xff

    int-to-byte v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 138
    shr-int/lit8 v1, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 139
    shr-int/lit8 v0, v0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 142
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->fileOffset:I

    const v1, 0x7fffff

    and-int/2addr v0, v1

    .line 143
    iget-boolean v1, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource:Z

    if-eqz v1, :cond_1

    .line 144
    const/high16 v1, 0x800000

    or-int/2addr v0, v1

    .line 146
    :cond_1
    and-int/lit16 v1, v0, 0xff

    int-to-byte v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 147
    shr-int/lit8 v1, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 148
    shr-int/lit8 v0, v0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 151
    iget-boolean v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->systemFlags:I

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->uncompressedSize:I

    :goto_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 154
    iget-boolean v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->graphicsFlags:I

    goto :goto_1

    :cond_3
    iget-boolean v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isEncrypted:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->encryptionType:I

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->encryptionType:I

    goto :goto_1

    :cond_4
    const/4 v0, 0x1

    goto :goto_1

    :cond_5
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 155
    return-void
.end method
