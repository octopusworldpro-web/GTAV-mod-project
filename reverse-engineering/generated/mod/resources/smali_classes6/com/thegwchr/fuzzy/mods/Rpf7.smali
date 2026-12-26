.class public final Lcom/thegwchr/fuzzy/mods/Rpf7;
.super Ljava/lang/Object;
.source "Rpf7.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;,
        Lcom/thegwchr/fuzzy/mods/Rpf7$EncryptedException;
    }
.end annotation


# static fields
.field static final BLOCK:I = 0x200

.field static final DIR_IDENT:I = 0x7fffff00

.field public static final ENC_OPEN:I = 0x4e45504f

.field public static final MAGIC:I = 0x52504637


# instance fields
.field public final base:J

.field private count:I

.field private enc:I

.field public final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final file:Ljava/io/File;

.field public final label:Ljava/lang/String;

.field private names:[B

.field private namesLen:I

.field private final ownsRaf:Z

.field private final raf:Ljava/io/RandomAccessFile;

.field private toc:[B


# direct methods
.method private constructor <init>(Lcom/thegwchr/fuzzy/mods/Rpf7;Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)V
    .locals 6
    .param p1, "parent"    # Lcom/thegwchr/fuzzy/mods/Rpf7;
    .param p2, "e"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->entries:Ljava/util/List;

    .line 98
    iget-object v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7;->file:Ljava/io/File;

    iput-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->file:Ljava/io/File;

    .line 99
    iget-object v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    iput-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    .line 100
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->ownsRaf:Z

    .line 101
    iget-wide v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J

    iget-wide v2, p2, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->offsetBlocks:J

    const-wide/16 v4, 0x200

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/thegwchr/fuzzy/mods/Rpf7;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->label:Ljava/lang/String;

    .line 103
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/mods/Rpf7;->load()V

    .line 104
    return-void
.end method

.method public constructor <init>(Ljava/io/File;Z)V
    .locals 2
    .param p1, "f"    # Ljava/io/File;
    .param p2, "writable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->entries:Ljava/util/List;

    .line 78
    iput-object p1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->file:Ljava/io/File;

    .line 79
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J

    .line 80
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->label:Ljava/lang/String;

    .line 81
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->ownsRaf:Z

    .line 82
    new-instance v0, Ljava/io/RandomAccessFile;

    if-eqz p2, :cond_0

    const-string v1, "rw"

    goto :goto_0

    :cond_0
    const-string v1, "r"

    :goto_0
    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    .line 84
    :try_start_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/mods/Rpf7;->load()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    nop

    .line 89
    return-void

    .line 85
    :catch_0
    move-exception v0

    .line 86
    .local v0, "e":Ljava/io/IOException;
    iget-object v1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 87
    throw v0
.end method

.method public static encName(I)Ljava/lang/String;
    .locals 3
    .param p0, "enc"    # I

    .line 38
    sparse-switch p0, :sswitch_data_0

    .line 43
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "0x%08x"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 39
    :sswitch_0
    const-string v0, "OPEN"

    return-object v0

    .line 40
    :sswitch_1
    const-string v0, "AES"

    return-object v0

    .line 41
    :sswitch_2
    const-string v0, "NG"

    return-object v0

    .line 42
    :sswitch_3
    const-string v0, "none"

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0xfefffff -> :sswitch_2
        0xffffff9 -> :sswitch_1
        0x4e45504f -> :sswitch_0
    .end sparse-switch
.end method

.method public static isNestedRpf(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)Z
    .locals 4
    .param p0, "e"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .line 108
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".rpf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private link(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;I)V
    .locals 4
    .param p1, "d"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .param p2, "depth"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    const/16 v0, 0x40

    if-gt p2, v0, :cond_4

    .line 169
    iget v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->childIndex:I

    if-ltz v0, :cond_3

    iget v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->childIndex:I

    iget v1, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->childCount:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->count:I

    if-gt v0, v1, :cond_3

    .line 170
    iget v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->childIndex:I

    .local v0, "i":I
    :goto_0
    iget v1, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->childIndex:I

    iget v2, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->childCount:I

    add-int/2addr v1, v2

    if-ge v0, v1, :cond_2

    .line 171
    iget-object v1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->entries:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .line 172
    .local v1, "c":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    iput-object p1, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->parent:Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .line 173
    iget-object v2, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->name:Ljava/lang/String;

    goto :goto_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    iput-object v2, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    .line 174
    iget-object v2, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->children:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    iget-boolean v2, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-eqz v2, :cond_1

    add-int/lit8 v2, p2, 0x1

    invoke-direct {p0, v1, v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->link(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;I)V

    .line 170
    .end local v1    # "c":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 177
    .end local v0    # "i":I
    :cond_2
    return-void

    .line 169
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF: invalid child index"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 168
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF: cyclic folder structure"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private load()V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    const/16 v0, 0x10

    new-array v1, v0, [B

    .line 120
    .local v1, "h":[B
    iget-object v2, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    iget-wide v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 121
    iget-object v2, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 122
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v3

    const v4, 0x52504637

    if-ne v3, v4, :cond_7

    .line 123
    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v3

    iput v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->count:I

    .line 124
    const/16 v3, 0x8

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v3

    iput v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->namesLen:I

    .line 125
    const/16 v3, 0xc

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v3

    iput v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->enc:I

    .line 126
    iget v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->enc:I

    const v4, 0x4e45504f    # 8.2759366E8f

    if-ne v3, v4, :cond_6

    .line 127
    iget v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->count:I

    if-lez v3, :cond_5

    iget v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->count:I

    const v4, 0x1e8480

    if-gt v3, v4, :cond_5

    iget v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->namesLen:I

    if-ltz v3, :cond_5

    iget v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->namesLen:I

    const/high16 v4, 0x4000000

    if-gt v3, v4, :cond_5

    .line 129
    iget v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->count:I

    mul-int/2addr v3, v0

    new-array v3, v3, [B

    iput-object v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    .line 130
    iget v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->namesLen:I

    new-array v3, v3, [B

    iput-object v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->names:[B

    .line 131
    iget-object v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 132
    iget-object v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->names:[B

    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 133
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget v4, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->count:I

    if-ge v3, v4, :cond_3

    .line 134
    new-instance v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    invoke-direct {v4}, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;-><init>()V

    .line 135
    .local v4, "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    iput v3, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->index:I

    .line 136
    mul-int/lit8 v5, v3, 0x10

    .line 137
    .local v5, "o":I
    iget-object v6, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v7, v5, 0x4

    invoke-static {v6, v7}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v6

    .line 138
    .local v6, "x":I
    const v7, 0x7fffff00

    const/4 v8, 0x1

    if-ne v6, v7, :cond_0

    .line 139
    iput-boolean v8, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    .line 140
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    invoke-static {v7, v5}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v7

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/mods/Rpf7;->nameAt(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->name:Ljava/lang/String;

    .line 141
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v8, v5, 0x8

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v7

    iput v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->childIndex:I

    .line 142
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v8, v5, 0xc

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v7

    iput v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->childCount:I

    goto :goto_2

    .line 144
    :cond_0
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    invoke-static {v7, v5}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u64([BI)J

    move-result-wide v9

    .line 145
    .local v9, "b":J
    const-wide/32 v11, 0xffff

    and-long/2addr v11, v9

    long-to-int v7, v11

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/mods/Rpf7;->nameAt(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->name:Ljava/lang/String;

    .line 146
    ushr-long v11, v9, v0

    const-wide/32 v13, 0xffffff

    and-long/2addr v11, v13

    iput-wide v11, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    .line 147
    const/16 v7, 0x28

    ushr-long v11, v9, v7

    and-long/2addr v11, v13

    .line 148
    .local v11, "off":J
    const/high16 v7, -0x80000000

    and-int/2addr v7, v6

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    move v8, v2

    :goto_1
    iput-boolean v8, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    .line 149
    iget-boolean v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    if-eqz v7, :cond_2

    .line 150
    const-wide/32 v7, 0x7fffff

    and-long/2addr v7, v11

    iput-wide v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->offsetBlocks:J

    .line 151
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v8, v5, 0x8

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v7

    iput v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sysFlags:I

    .line 152
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v8, v5, 0xc

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v7

    iput v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->gfxFlags:I

    goto :goto_2

    .line 154
    :cond_2
    iput-wide v11, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->offsetBlocks:J

    .line 155
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v8, v5, 0x8

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v7

    iput v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->uncompressed:I

    .line 156
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v8, v5, 0xc

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v7

    iput v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->encFlag:I

    .line 159
    .end local v9    # "b":J
    .end local v11    # "off":J
    :goto_2
    iget-object v7, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->entries:Ljava/util/List;

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    .end local v4    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .end local v5    # "o":I
    .end local v6    # "x":I
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 161
    .end local v3    # "i":I
    :cond_3
    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->entries:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .line 162
    .local v0, "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    iget-boolean v3, v0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-eqz v3, :cond_4

    .line 163
    const-string v3, ""

    iput-object v3, v0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    .line 164
    invoke-direct {p0, v0, v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->link(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;I)V

    .line 165
    return-void

    .line 162
    :cond_4
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": RPF root is not a folder"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 128
    .end local v0    # "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": invalid RPF header"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 126
    :cond_6
    new-instance v0, Lcom/thegwchr/fuzzy/mods/Rpf7$EncryptedException;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->label:Ljava/lang/String;

    iget v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->enc:I

    invoke-direct {v0, v2, v3}, Lcom/thegwchr/fuzzy/mods/Rpf7$EncryptedException;-><init>(Ljava/lang/String;I)V

    throw v0

    .line 122
    :cond_7
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": not an RPF7 archive"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private nameAt(I)Ljava/lang/String;
    .locals 5
    .param p1, "off"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->names:[B

    array-length v0, v0

    if-ge p1, v0, :cond_1

    .line 181
    move v0, p1

    .line 182
    .local v0, "e":I
    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->names:[B

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->names:[B

    aget-byte v1, v1, v0

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 183
    :cond_0
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->names:[B

    sub-int v3, v0, p1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, p1, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1

    .line 180
    .end local v0    # "e":I
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF: name outside the name table"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static put32([BII)V
    .locals 2
    .param p0, "b"    # [B
    .param p1, "o"    # I
    .param p2, "v"    # I

    .line 394
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x3

    shr-int/lit8 v1, p2, 0x18

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 395
    return-void
.end method

.method static put64([BIJ)V
    .locals 3
    .param p0, "b"    # [B
    .param p1, "o"    # I
    .param p2, "v"    # J

    .line 398
    long-to-int v0, p2

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 399
    add-int/lit8 v0, p1, 0x4

    const/16 v1, 0x20

    ushr-long v1, p2, v1

    long-to-int v1, v1

    invoke-static {p0, v0, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 400
    return-void
.end method

.method static u32([BI)I
    .locals 2
    .param p0, "b"    # [B
    .param p1, "o"    # I

    .line 386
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

    add-int/lit8 v1, p1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method static u64([BI)J
    .locals 5
    .param p0, "b"    # [B
    .param p1, "o"    # I

    .line 390
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x4

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u32([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public child(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;)Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .locals 3
    .param p1, "dir"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .param p2, "name"    # Ljava/lang/String;

    .line 194
    iget-object v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->children:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .local v1, "c":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    iget-object v2, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->name:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .end local v1    # "c":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    :cond_0
    goto :goto_0

    .line 195
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->ownsRaf:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    :cond_0
    return-void
.end method

.method public file()Ljava/io/File;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->file:Ljava/io/File;

    return-object v0
.end method

.method public find(Ljava/lang/String;)Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .locals 5
    .param p1, "path"    # Ljava/lang/String;

    .line 187
    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 188
    .local v0, "p":Ljava/lang/String;
    :goto_0
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 189
    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .local v2, "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    iget-object v3, v2, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v2, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    .line 190
    .end local v2    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    :cond_2
    const/4 v1, 0x0

    return-object v1
.end method

.method public handle()Ljava/io/RandomAccessFile;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    return-object v0
.end method

.method public nested(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)Lcom/thegwchr/fuzzy/mods/Rpf7;
    .locals 4
    .param p1, "e"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    iget-boolean v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-nez v0, :cond_0

    iget-boolean v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    if-nez v0, :cond_0

    iget-wide v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 94
    new-instance v0, Lcom/thegwchr/fuzzy/mods/Rpf7;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/mods/Rpf7;-><init>(Lcom/thegwchr/fuzzy/mods/Rpf7;Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)V

    return-object v0

    .line 93
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": not a stored RPF"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)[B
    .locals 7
    .param p1, "e"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    iget-boolean v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-nez v0, :cond_7

    .line 226
    invoke-virtual {p0, p1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->readStored(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)[B

    move-result-object v0

    .line 227
    .local v0, "s":[B
    iget-boolean v1, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    if-eqz v1, :cond_0

    return-object v0

    .line 228
    :cond_0
    iget v1, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->encFlag:I

    if-nez v1, :cond_6

    .line 229
    iget-wide v1, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    return-object v0

    .line 230
    :cond_1
    new-instance v1, Ljava/util/zip/Inflater;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 232
    .local v1, "inf":Ljava/util/zip/Inflater;
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 233
    iget v2, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->uncompressed:I

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v2, v2, [B

    .line 234
    .local v2, "out":[B
    const/4 v3, 0x0

    .line 235
    .local v3, "n":I
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_4

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->finished()Z

    move-result v4

    if-nez v4, :cond_4

    .line 236
    array-length v4, v2

    sub-int/2addr v4, v3

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v4

    .line 237
    .local v4, "k":I
    if-nez v4, :cond_3

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v5

    if-eqz v5, :cond_3

    :cond_2
    goto :goto_1

    .line 238
    :cond_3
    add-int/2addr v3, v4

    .line 239
    .end local v4    # "k":I
    goto :goto_0

    .line 240
    :cond_4
    :goto_1
    array-length v4, v2
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v3, v4, :cond_5

    .line 241
    nop

    .line 245
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    .line 241
    return-object v2

    .line 240
    :cond_5
    :try_start_1
    new-instance v4, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": incomplete decompression"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "s":[B
    .end local v1    # "inf":Ljava/util/zip/Inflater;
    .end local p1    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    throw v4
    :try_end_1
    .catch Ljava/util/zip/DataFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 245
    .end local v2    # "out":[B
    .end local v3    # "n":I
    .restart local v0    # "s":[B
    .restart local v1    # "inf":Ljava/util/zip/Inflater;
    .restart local p1    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 242
    :catch_0
    move-exception v2

    .line 243
    .local v2, "ex":Ljava/util/zip/DataFormatException;
    :try_start_2
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": invalid compressed data"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "s":[B
    .end local v1    # "inf":Ljava/util/zip/Inflater;
    .end local p1    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 245
    .end local v2    # "ex":Ljava/util/zip/DataFormatException;
    .restart local v0    # "s":[B
    .restart local v1    # "inf":Ljava/util/zip/Inflater;
    .restart local p1    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    :goto_2
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    .line 246
    throw v2

    .line 228
    .end local v1    # "inf":Ljava/util/zip/Inflater;
    :cond_6
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": encrypted file inside archive"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 225
    .end local v0    # "s":[B
    :cond_7
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is a folder"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readStored(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)[B
    .locals 10
    .param p1, "e"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    invoke-virtual {p0, p1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->storedLength(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)J

    move-result-wide v0

    .line 216
    .local v0, "n":J
    const-wide/32 v2, 0x20000000

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    .line 217
    long-to-int v2, v0

    new-array v2, v2, [B

    .line 218
    .local v2, "b":[B
    iget-object v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    iget-wide v4, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J

    iget-wide v6, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->offsetBlocks:J

    const-wide/16 v8, 0x200

    mul-long/2addr v6, v8

    add-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 219
    iget-object v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 220
    return-object v2

    .line 216
    .end local v2    # "b":[B
    :cond_0
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": too large"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public rebuild(Ljava/io/File;Ljava/util/Map;)V
    .locals 43
    .param p1, "dst"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 283
    .local p2, "renames":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v4, v0

    .line 284
    .local v4, "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v5, v0

    .line 285
    .local v5, "newName":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;>;"
    iget-object v0, v1, Lcom/thegwchr/fuzzy/mods/Rpf7;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .line 286
    .local v6, "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    if-nez v3, :cond_0

    const/4 v7, 0x0

    goto :goto_1

    :cond_0
    iget-object v7, v6, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 287
    .local v7, "r":Ljava/lang/String;
    :goto_1
    if-eqz v7, :cond_1

    move-object v8, v7

    goto :goto_2

    :cond_1
    iget-object v8, v6, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->name:Ljava/lang/String;

    :goto_2
    invoke-interface {v5, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    .end local v6    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .end local v7    # "r":Ljava/lang/String;
    goto :goto_0

    .line 290
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/thegwchr/fuzzy/mods/Rpf7;->root()Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v6

    .line 291
    .local v6, "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v7, v0

    .line 293
    .local v7, "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    const/4 v0, 0x0

    .local v0, "qi":I
    :goto_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    if-ge v0, v8, :cond_4

    .line 294
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .line 295
    .local v8, "d":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    iget-boolean v9, v8, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-nez v9, :cond_3

    goto :goto_4

    .line 296
    :cond_3
    new-instance v9, Ljava/util/ArrayList;

    iget-object v10, v8, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->children:Ljava/util/List;

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 297
    .local v9, "kids":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    new-instance v10, Lcom/thegwchr/fuzzy/mods/Rpf7$1;

    invoke-direct {v10, v1, v5}, Lcom/thegwchr/fuzzy/mods/Rpf7$1;-><init>(Lcom/thegwchr/fuzzy/mods/Rpf7;Ljava/util/Map;)V

    invoke-static {v9, v10}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 302
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v11

    filled-new-array {v10, v11}, [I

    move-result-object v10

    invoke-interface {v7, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    invoke-interface {v4, v9}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 293
    .end local v8    # "d":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .end local v9    # "kids":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 306
    .end local v0    # "qi":I
    :cond_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v8, v0

    .line 307
    .local v8, "nm":Ljava/io/ByteArrayOutputStream;
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v9, v0

    .line 308
    .local v9, "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    new-array v10, v0, [I

    .line 309
    .local v10, "offs":[I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x0

    if-ge v0, v11, :cond_7

    .line 310
    if-nez v0, :cond_5

    const-string v11, ""

    goto :goto_6

    :cond_5
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 311
    .local v11, "n":Ljava/lang/String;
    :goto_6
    invoke-interface {v9, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    .line 312
    .local v13, "at":Ljava/lang/Integer;
    if-nez v13, :cond_6

    .line 313
    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 314
    invoke-interface {v9, v11, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    sget-object v14, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v11, v14}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v14

    .line 316
    .local v14, "b":[B
    array-length v15, v14

    invoke-virtual {v8, v14, v12, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 317
    invoke-virtual {v8, v12}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 319
    .end local v14    # "b":[B
    :cond_6
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v12

    aput v12, v10, v0

    .line 309
    .end local v11    # "n":Ljava/lang/String;
    .end local v13    # "at":Ljava/lang/Integer;
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 321
    .end local v0    # "i":I
    :cond_7
    :goto_7
    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    const/16 v11, 0x10

    rem-int/2addr v0, v11

    if-eqz v0, :cond_8

    invoke-virtual {v8, v12}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_7

    .line 322
    :cond_8
    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v13

    .line 323
    .local v13, "nb":[B
    array-length v0, v13

    const v14, 0xffff

    if-gt v0, v14, :cond_13

    .line 324
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v14, v0

    const-wide/16 v16, 0x10

    mul-long v14, v14, v16

    add-long v14, v14, v16

    array-length v0, v13

    move-object/from16 v17, v13

    .end local v13    # "nb":[B
    .local v17, "nb":[B
    int-to-long v12, v0

    add-long/2addr v14, v12

    .line 325
    .local v14, "headerLen":J
    const-wide/16 v12, 0x200

    add-long v18, v14, v12

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    .end local v5    # "newName":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;>;"
    .end local v6    # "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .local v20, "newName":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;>;"
    .local v21, "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    const-wide/16 v5, 0x1

    sub-long v18, v18, v5

    div-long v18, v18, v12

    .line 326
    .local v18, "dataBlk":J
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    mul-int/2addr v0, v11

    new-array v11, v0, [B

    .line 327
    .local v11, "ntoc":[B
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".tmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v5, v0

    .line 328
    .local v5, "tmp":Ljava/io/File;
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v6, "rw"

    invoke-direct {v0, v5, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v6, v0

    .line 329
    .local v6, "out":Ljava/io/RandomAccessFile;
    const-wide/16 v12, 0x0

    :try_start_0
    invoke-virtual {v6, v12, v13}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 330
    move-wide/from16 v26, v18

    .line 331
    .local v26, "blk":J
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 332
    .local v0, "buf":[B
    const/16 v28, 0x0

    move/from16 v12, v28

    .local v12, "i":I
    :goto_8
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    if-ge v12, v13, :cond_f

    .line 333
    :try_start_1
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    .line 334
    .local v13, "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    mul-int/lit8 v3, v12, 0x10

    .line 335
    .local v3, "o":I
    move-object/from16 v29, v8

    .end local v8    # "nm":Ljava/io/ByteArrayOutputStream;
    .local v29, "nm":Ljava/io/ByteArrayOutputStream;
    :try_start_2
    iget-boolean v8, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    if-eqz v8, :cond_9

    .line 336
    :try_start_3
    invoke-interface {v7, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 337
    .local v8, "r":[I
    move-object/from16 v30, v7

    .end local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .local v30, "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    :try_start_4
    aget v7, v10, v12

    invoke-static {v11, v3, v7}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 338
    add-int/lit8 v7, v3, 0x4

    move-object/from16 v31, v9

    .end local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local v31, "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    const v9, 0x7fffff00

    :try_start_5
    invoke-static {v11, v7, v9}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 339
    add-int/lit8 v7, v3, 0x8

    move-wide/from16 v32, v14

    const/4 v9, 0x0

    .end local v14    # "headerLen":J
    .local v32, "headerLen":J
    :try_start_6
    aget v14, v8, v9

    invoke-static {v11, v7, v14}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 340
    add-int/lit8 v7, v3, 0xc

    const/4 v9, 0x1

    aget v9, v8, v9

    invoke-static {v11, v7, v9}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 341
    move-object/from16 v38, v0

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    const-wide/16 v0, 0x1

    goto/16 :goto_d

    .line 328
    .end local v0    # "buf":[B
    .end local v3    # "o":I
    .end local v8    # "r":[I
    .end local v12    # "i":I
    .end local v13    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .end local v26    # "blk":J
    :catchall_0
    move-exception v0

    move-object/from16 v34, v4

    move-object v3, v5

    move-object/from16 v1, v17

    move-object v4, v0

    goto/16 :goto_f

    .end local v32    # "headerLen":J
    .restart local v14    # "headerLen":J
    :catchall_1
    move-exception v0

    move-wide/from16 v32, v14

    move-object/from16 v34, v4

    move-object v3, v5

    move-object/from16 v1, v17

    move-object v4, v0

    .end local v14    # "headerLen":J
    .restart local v32    # "headerLen":J
    goto/16 :goto_f

    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .restart local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v14    # "headerLen":J
    :catchall_2
    move-exception v0

    move-object/from16 v31, v9

    move-wide/from16 v32, v14

    move-object/from16 v34, v4

    move-object v3, v5

    move-object/from16 v1, v17

    move-object v4, v0

    .end local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v14    # "headerLen":J
    .restart local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v32    # "headerLen":J
    goto/16 :goto_f

    .end local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .restart local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v14    # "headerLen":J
    :catchall_3
    move-exception v0

    move-object/from16 v30, v7

    move-object/from16 v31, v9

    move-wide/from16 v32, v14

    move-object/from16 v34, v4

    move-object v3, v5

    move-object/from16 v1, v17

    move-object v4, v0

    .end local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v14    # "headerLen":J
    .restart local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v32    # "headerLen":J
    goto/16 :goto_f

    .line 343
    .end local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .restart local v0    # "buf":[B
    .restart local v3    # "o":I
    .restart local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "i":I
    .restart local v13    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .restart local v14    # "headerLen":J
    .restart local v26    # "blk":J
    :cond_9
    move-object/from16 v30, v7

    move-object/from16 v31, v9

    move-wide/from16 v32, v14

    .end local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v14    # "headerLen":J
    .restart local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v32    # "headerLen":J
    :try_start_7
    invoke-virtual {v1, v13}, Lcom/thegwchr/fuzzy/mods/Rpf7;->storedLength(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)J

    move-result-wide v7

    .line 345
    .local v7, "len":J
    iget-object v9, v1, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    iget-wide v14, v1, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    .end local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v5    # "tmp":Ljava/io/File;
    .local v34, "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .local v35, "tmp":Ljava/io/File;
    :try_start_8
    iget-wide v4, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->offsetBlocks:J

    const-wide/16 v24, 0x200

    mul-long v4, v4, v24

    add-long/2addr v14, v4

    invoke-virtual {v9, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 346
    mul-long v4, v26, v24

    invoke-virtual {v6, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 347
    move-wide v4, v7

    .line 348
    .local v4, "left":J
    :goto_9
    const-wide/16 v14, 0x0

    cmp-long v9, v4, v14

    if-lez v9, :cond_a

    .line 349
    array-length v9, v0

    int-to-long v14, v9

    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v14

    long-to-int v9, v14

    .line 350
    .local v9, "k":I
    iget-object v14, v1, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    const/4 v15, 0x0

    invoke-virtual {v14, v0, v15, v9}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 351
    invoke-virtual {v6, v0, v15, v9}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 352
    int-to-long v14, v9

    sub-long/2addr v4, v14

    .line 353
    .end local v9    # "k":I
    goto :goto_9

    .line 354
    :cond_a
    const-wide/16 v14, 0x200

    add-long v24, v7, v14

    const-wide/16 v22, 0x1

    sub-long v24, v24, v22

    div-long v24, v24, v14

    mul-long v36, v24, v14

    .line 355
    .local v36, "padTo":J
    move-wide v14, v7

    .local v14, "p":J
    :goto_a
    cmp-long v9, v14, v36

    if-gez v9, :cond_b

    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Ljava/io/RandomAccessFile;->write(I)V

    const-wide/16 v22, 0x1

    add-long v14, v14, v22

    goto :goto_a

    .line 356
    .end local v14    # "p":J
    :cond_b
    const-wide/32 v14, 0x7fffff

    cmp-long v9, v26, v14

    if-gtz v9, :cond_e

    .line 357
    iget-boolean v9, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    if-eqz v9, :cond_c

    const-wide/32 v14, 0x800000

    or-long v14, v26, v14

    goto :goto_b

    :cond_c
    move-wide/from16 v14, v26

    .line 358
    .local v14, "off":J
    :goto_b
    aget v9, v10, v12

    move-object/from16 v38, v0

    .end local v0    # "buf":[B
    .local v38, "buf":[B
    int-to-long v0, v9

    const-wide/32 v39, 0xffff

    and-long v0, v0, v39

    move-wide/from16 v39, v4

    .end local v4    # "left":J
    .local v39, "left":J
    iget-wide v4, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    const-wide/32 v41, 0xffffff

    and-long v4, v4, v41

    const/16 v9, 0x10

    shl-long/2addr v4, v9

    or-long/2addr v0, v4

    const/16 v4, 0x28

    shl-long v4, v14, v4

    or-long/2addr v0, v4

    invoke-static {v11, v3, v0, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put64([BIJ)V

    .line 359
    iget-boolean v0, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    if-eqz v0, :cond_d

    .line 360
    add-int/lit8 v0, v3, 0x8

    iget v1, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sysFlags:I

    invoke-static {v11, v0, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 361
    add-int/lit8 v0, v3, 0xc

    iget v1, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->gfxFlags:I

    invoke-static {v11, v0, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    goto :goto_c

    .line 363
    :cond_d
    add-int/lit8 v0, v3, 0x8

    iget v1, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->uncompressed:I

    invoke-static {v11, v0, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 364
    add-int/lit8 v0, v3, 0xc

    iget v1, v13, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->encFlag:I

    invoke-static {v11, v0, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 366
    :goto_c
    const-wide/16 v0, 0x200

    div-long v4, v36, v0

    const-wide/16 v0, 0x1

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    add-long v26, v26, v4

    .line 332
    .end local v3    # "o":I
    .end local v7    # "len":J
    .end local v13    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .end local v14    # "off":J
    .end local v36    # "padTo":J
    .end local v39    # "left":J
    :goto_d
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v8, v29

    move-object/from16 v7, v30

    move-object/from16 v9, v31

    move-wide/from16 v14, v32

    move-object/from16 v4, v34

    move-object/from16 v5, v35

    move-object/from16 v0, v38

    goto/16 :goto_8

    .line 356
    .end local v38    # "buf":[B
    .restart local v0    # "buf":[B
    .restart local v3    # "o":I
    .restart local v4    # "left":J
    .restart local v7    # "len":J
    .restart local v13    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .restart local v36    # "padTo":J
    :cond_e
    move-object/from16 v38, v0

    move-wide/from16 v39, v4

    .end local v0    # "buf":[B
    .end local v4    # "left":J
    .restart local v38    # "buf":[B
    .restart local v39    # "left":J
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF: result too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v6    # "out":Ljava/io/RandomAccessFile;
    .end local v10    # "offs":[I
    .end local v11    # "ntoc":[B
    .end local v17    # "nb":[B
    .end local v18    # "dataBlk":J
    .end local v20    # "newName":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;>;"
    .end local v21    # "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .end local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .end local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .end local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v35    # "tmp":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "renames":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 328
    .end local v3    # "o":I
    .end local v7    # "len":J
    .end local v12    # "i":I
    .end local v13    # "e":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .end local v26    # "blk":J
    .end local v36    # "padTo":J
    .end local v38    # "buf":[B
    .end local v39    # "left":J
    .restart local v6    # "out":Ljava/io/RandomAccessFile;
    .restart local v10    # "offs":[I
    .restart local v11    # "ntoc":[B
    .restart local v17    # "nb":[B
    .restart local v18    # "dataBlk":J
    .restart local v20    # "newName":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;>;"
    .restart local v21    # "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .restart local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .restart local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v32    # "headerLen":J
    .restart local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v35    # "tmp":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "renames":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_4
    move-exception v0

    move-object v4, v0

    move-object/from16 v1, v17

    move-object/from16 v3, v35

    goto/16 :goto_f

    .end local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v35    # "tmp":Ljava/io/File;
    .local v4, "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v5    # "tmp":Ljava/io/File;
    :catchall_5
    move-exception v0

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    move-object v4, v0

    move-object/from16 v1, v17

    move-object/from16 v3, v35

    .end local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v5    # "tmp":Ljava/io/File;
    .restart local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v35    # "tmp":Ljava/io/File;
    goto/16 :goto_f

    .end local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .end local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v35    # "tmp":Ljava/io/File;
    .restart local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v5    # "tmp":Ljava/io/File;
    .local v7, "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .local v9, "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local v14, "headerLen":J
    :catchall_6
    move-exception v0

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    move-object/from16 v30, v7

    move-object/from16 v31, v9

    move-wide/from16 v32, v14

    move-object v4, v0

    move-object/from16 v1, v17

    move-object/from16 v3, v35

    .end local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v5    # "tmp":Ljava/io/File;
    .end local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v14    # "headerLen":J
    .restart local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v32    # "headerLen":J
    .restart local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v35    # "tmp":Ljava/io/File;
    goto/16 :goto_f

    .end local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .end local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .end local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v35    # "tmp":Ljava/io/File;
    .restart local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v5    # "tmp":Ljava/io/File;
    .restart local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .local v8, "nm":Ljava/io/ByteArrayOutputStream;
    .restart local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v14    # "headerLen":J
    :catchall_7
    move-exception v0

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    move-object/from16 v30, v7

    move-object/from16 v29, v8

    move-object/from16 v31, v9

    move-wide/from16 v32, v14

    move-object v4, v0

    move-object/from16 v1, v17

    move-object/from16 v3, v35

    .end local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v5    # "tmp":Ljava/io/File;
    .end local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v8    # "nm":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v14    # "headerLen":J
    .restart local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .restart local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v32    # "headerLen":J
    .restart local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v35    # "tmp":Ljava/io/File;
    goto/16 :goto_f

    .line 332
    .end local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .end local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .end local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v35    # "tmp":Ljava/io/File;
    .restart local v0    # "buf":[B
    .restart local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v5    # "tmp":Ljava/io/File;
    .restart local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v8    # "nm":Ljava/io/ByteArrayOutputStream;
    .restart local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v12    # "i":I
    .restart local v14    # "headerLen":J
    .restart local v26    # "blk":J
    :cond_f
    move-object/from16 v38, v0

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    move-object/from16 v30, v7

    move-object/from16 v29, v8

    move-object/from16 v31, v9

    move-wide/from16 v32, v14

    .line 368
    .end local v0    # "buf":[B
    .end local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v5    # "tmp":Ljava/io/File;
    .end local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v8    # "nm":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v12    # "i":I
    .end local v14    # "headerLen":J
    .restart local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .restart local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v32    # "headerLen":J
    .restart local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v35    # "tmp":Ljava/io/File;
    .restart local v38    # "buf":[B
    const/16 v0, 0x10

    :try_start_9
    new-array v0, v0, [B

    .line 369
    .local v0, "h":[B
    const v1, 0x52504637

    const/4 v3, 0x0

    invoke-static {v0, v3, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 370
    invoke-interface/range {v34 .. v34}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x4

    invoke-static {v0, v3, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    .line 371
    move-object/from16 v1, v17

    .end local v17    # "nb":[B
    .local v1, "nb":[B
    :try_start_a
    array-length v3, v1

    const/16 v4, 0x8

    invoke-static {v0, v4, v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 372
    const v3, 0x4e45504f    # 8.2759366E8f

    const/16 v4, 0xc

    invoke-static {v0, v4, v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 373
    const-wide/16 v3, 0x0

    invoke-virtual {v6, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 374
    invoke-virtual {v6, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 375
    invoke-virtual {v6, v11}, Ljava/io/RandomAccessFile;->write([B)V

    .line 376
    invoke-virtual {v6, v1}, Ljava/io/RandomAccessFile;->write([B)V

    .line 377
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    .line 378
    .end local v0    # "h":[B
    .end local v26    # "blk":J
    .end local v38    # "buf":[B
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V

    .line 379
    .end local v6    # "out":Ljava/io/RandomAccessFile;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_e

    :cond_10
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cannot overwrite "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 380
    :cond_11
    :goto_e
    move-object/from16 v3, v35

    .end local v35    # "tmp":Ljava/io/File;
    .local v3, "tmp":Ljava/io/File;
    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 381
    return-void

    .line 380
    :cond_12
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cannot rename "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 328
    .end local v3    # "tmp":Ljava/io/File;
    .restart local v6    # "out":Ljava/io/RandomAccessFile;
    .restart local v35    # "tmp":Ljava/io/File;
    :catchall_8
    move-exception v0

    move-object/from16 v3, v35

    move-object v4, v0

    .end local v35    # "tmp":Ljava/io/File;
    .restart local v3    # "tmp":Ljava/io/File;
    goto :goto_f

    .end local v1    # "nb":[B
    .end local v3    # "tmp":Ljava/io/File;
    .restart local v17    # "nb":[B
    .restart local v35    # "tmp":Ljava/io/File;
    :catchall_9
    move-exception v0

    move-object/from16 v1, v17

    move-object/from16 v3, v35

    move-object v4, v0

    .end local v17    # "nb":[B
    .end local v35    # "tmp":Ljava/io/File;
    .restart local v1    # "nb":[B
    .restart local v3    # "tmp":Ljava/io/File;
    goto :goto_f

    .end local v1    # "nb":[B
    .end local v3    # "tmp":Ljava/io/File;
    .end local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .end local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .end local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v5    # "tmp":Ljava/io/File;
    .restart local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v8    # "nm":Ljava/io/ByteArrayOutputStream;
    .restart local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v14    # "headerLen":J
    .restart local v17    # "nb":[B
    :catchall_a
    move-exception v0

    move-object/from16 v34, v4

    move-object v3, v5

    move-object/from16 v30, v7

    move-object/from16 v29, v8

    move-object/from16 v31, v9

    move-wide/from16 v32, v14

    move-object/from16 v1, v17

    move-object v4, v0

    .end local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .end local v5    # "tmp":Ljava/io/File;
    .end local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v8    # "nm":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v14    # "headerLen":J
    .end local v17    # "nb":[B
    .restart local v1    # "nb":[B
    .restart local v3    # "tmp":Ljava/io/File;
    .restart local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .restart local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v32    # "headerLen":J
    .restart local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    :goto_f
    :try_start_b
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    goto :goto_10

    :catchall_b
    move-exception v0

    move-object v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10
    throw v4

    .line 323
    .end local v1    # "nb":[B
    .end local v3    # "tmp":Ljava/io/File;
    .end local v11    # "ntoc":[B
    .end local v18    # "dataBlk":J
    .end local v20    # "newName":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;>;"
    .end local v21    # "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .end local v29    # "nm":Ljava/io/ByteArrayOutputStream;
    .end local v30    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .end local v31    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v32    # "headerLen":J
    .end local v34    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .restart local v4    # "order":Ljava/util/List;, "Ljava/util/List<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;>;"
    .local v5, "newName":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;>;"
    .local v6, "root":Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .restart local v7    # "range":Ljava/util/Map;, "Ljava/util/Map<Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[I>;"
    .restart local v8    # "nm":Ljava/io/ByteArrayOutputStream;
    .restart local v9    # "nameOff":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local v13, "nb":[B
    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v3, "RPF: too many names to rebuild"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public replace(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;[B)V
    .locals 18
    .param p1, "e"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .param p2, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-boolean v3, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-nez v3, :cond_2

    iget-boolean v3, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    if-nez v3, :cond_2

    .line 252
    iget-wide v3, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_1

    .line 253
    iget-object v3, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    .line 254
    .local v3, "end":J
    const-wide/16 v7, 0x200

    add-long v9, v3, v7

    const-wide/16 v11, 0x1

    sub-long/2addr v9, v11

    div-long/2addr v9, v7

    .line 255
    .local v9, "blk":J
    const-wide/32 v13, 0xffffff

    cmp-long v13, v9, v13

    if-gtz v13, :cond_0

    .line 256
    array-length v13, v2

    int-to-long v13, v13

    add-long/2addr v13, v7

    sub-long/2addr v13, v11

    div-long/2addr v13, v7

    mul-long/2addr v13, v7

    long-to-int v11, v13

    new-array v11, v11, [B

    .line 257
    .local v11, "padded":[B
    array-length v12, v2

    const/4 v13, 0x0

    invoke-static {v2, v13, v11, v13, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 258
    iget-object v12, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    mul-long/2addr v7, v9

    invoke-virtual {v12, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 259
    iget-object v7, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v7, v11}, Ljava/io/RandomAccessFile;->write([B)V

    .line 260
    iput-wide v9, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->offsetBlocks:J

    .line 261
    iput-wide v5, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    .line 262
    array-length v7, v2

    iput v7, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->uncompressed:I

    .line 263
    iput v13, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->encFlag:I

    .line 264
    iget v7, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->index:I

    const/16 v8, 0x10

    mul-int/2addr v7, v8

    .line 265
    .local v7, "o":I
    iget-object v12, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    invoke-static {v12, v7}, Lcom/thegwchr/fuzzy/mods/Rpf7;->u64([BI)J

    move-result-wide v14

    const-wide/32 v16, 0xffff

    and-long v14, v14, v16

    .line 266
    .local v14, "nameOff":J
    iget-object v12, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    or-long/2addr v5, v14

    const/16 v16, 0x28

    shl-long v16, v9, v16

    or-long v5, v5, v16

    invoke-static {v12, v7, v5, v6}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put64([BIJ)V

    .line 267
    iget-object v5, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v6, v7, 0x8

    array-length v12, v2

    invoke-static {v5, v6, v12}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 268
    iget-object v5, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    add-int/lit8 v6, v7, 0xc

    invoke-static {v5, v6, v13}, Lcom/thegwchr/fuzzy/mods/Rpf7;->put32([BII)V

    .line 269
    iget-object v5, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    add-int/lit8 v6, v7, 0x10

    int-to-long v12, v6

    invoke-virtual {v5, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 270
    iget-object v5, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    iget-object v6, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->toc:[B

    invoke-virtual {v5, v6, v7, v8}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 271
    iget-object v5, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/FileDescriptor;->sync()V

    .line 272
    return-void

    .line 255
    .end local v7    # "o":I
    .end local v11    # "padded":[B
    .end local v14    # "nameOff":J
    :cond_0
    new-instance v5, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/thegwchr/fuzzy/mods/Rpf7;->file:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ": archive too large to add another file"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 252
    .end local v3    # "end":J
    .end local v9    # "blk":J
    :cond_1
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": nested archives are patched by Replacer"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 251
    :cond_2
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": only binary files can be replaced"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public root()Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->entries:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    return-object v0
.end method

.method public slotPos(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)J
    .locals 6
    .param p1, "e"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .line 112
    iget-wide v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iget v4, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->index:I

    int-to-long v4, v4

    mul-long/2addr v4, v2

    add-long/2addr v0, v4

    return-wide v0
.end method

.method public storedLength(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)J
    .locals 9
    .param p1, "e"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    iget-boolean v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->resource:Z

    if-eqz v0, :cond_1

    .line 203
    iget-wide v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    const-wide/32 v2, 0xffffff

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 204
    const/16 v0, 0x10

    new-array v1, v0, [B

    .line 205
    .local v1, "b":[B
    iget-object v2, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    iget-wide v3, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->base:J

    iget-wide v5, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->offsetBlocks:J

    const-wide/16 v7, 0x200

    mul-long/2addr v5, v7

    add-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 206
    iget-object v2, p0, Lcom/thegwchr/fuzzy/mods/Rpf7;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 207
    const/4 v2, 0x7

    aget-byte v2, v1, v2

    int-to-long v2, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    const/16 v6, 0xe

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x8

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    const/4 v6, 0x5

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    shl-long/2addr v6, v0

    or-long/2addr v2, v6

    const/4 v0, 0x2

    aget-byte v0, v1, v0

    int-to-long v6, v0

    and-long/2addr v4, v6

    const/16 v0, 0x18

    shl-long/2addr v4, v0

    or-long/2addr v2, v4

    return-wide v2

    .line 209
    .end local v1    # "b":[B
    :cond_0
    iget-wide v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    return-wide v0

    .line 211
    :cond_1
    iget-wide v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    iget v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->uncompressed:I

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    goto :goto_0

    :cond_2
    iget-wide v0, p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->sizeField:J

    :goto_0
    return-wide v0
.end method
