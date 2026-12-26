.class public final Lcom/thegwchr/fuzzy/NSNestedZip;
.super Ljava/util/zip/ZipInputStream;
.source "NSNestedZip.java"


# static fields
.field private static final LIMIT:J = 0x400000000L

.field private static final MAX_DEPTH:I = 0x4

.field private static final MAX_ENTRIES:I = 0xc350


# instance fields
.field private active:Z

.field private bytes:J

.field private closed:Z

.field private final drain:[B

.field private entries:I

.field private final prefixes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final streams:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/zip/ZipInputStream;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 2

    .line 16
    new-instance v0, Ljava/io/ByteArrayInputStream;

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-direct {v0, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p0, v0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    .line 11
    const/16 v0, 0x2000

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->drain:[B

    .line 17
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/zip/ZipInputStream;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 18
    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/NSNestedZip;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSNestedZip;->count(I)V

    return-void
.end method

.method private static checked(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 23
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "Invalid ZIP path"

    if-nez v1, :cond_2

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_2

    .line 24
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v4, v0, v1

    const-string v5, ".."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 25
    :cond_1
    return-object p0

    .line 23
    :cond_2
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private count(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    if-lez p1, :cond_1

    iget-wide v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->bytes:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->bytes:J

    const-wide v2, 0x400000000L

    cmp-long p1, v0, v2

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "ZIP import exceeds 16 GiB safety limit"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method private current()Ljava/util/zip/ZipInputStream;
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipInputStream;

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->closed:Z

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v0, 0x0

    :goto_0
    if-ltz v1, :cond_2

    :try_start_0
    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipInputStream;

    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    if-nez v0, :cond_1

    move-object v0, v2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :try_start_1
    invoke-super {p0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    if-nez v0, :cond_3

    move-object v0, v1

    :cond_3
    :goto_2
    if-nez v0, :cond_4

    return-void

    :cond_4
    throw v0
.end method

.method public closeEntry()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->active:Z

    if-eqz v0, :cond_1

    :goto_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->drain:[B

    invoke-virtual {p0, v0}, Lcom/thegwchr/fuzzy/NSNestedZip;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSNestedZip;->current()Ljava/util/zip/ZipInputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->active:Z

    :cond_1
    return-void
.end method

.method public getNextEntry()Ljava/util/zip/ZipEntry;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->closed:Z

    if-nez v0, :cond_b

    .line 29
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->active:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/NSNestedZip;->closeEntry()V

    .line 30
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 31
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSNestedZip;->current()Ljava/util/zip/ZipInputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    .line 32
    const/4 v3, 0x1

    if-nez v2, :cond_3

    .line 33
    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v2, v3, :cond_1

    return-object v1

    .line 34
    :cond_1
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 35
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSNestedZip;->current()Ljava/util/zip/ZipInputStream;

    move-result-object v0

    .line 36
    :goto_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->drain:[B

    invoke-virtual {v0, v1}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/NSNestedZip;->count(I)V

    goto :goto_1

    .line 37
    :cond_2
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    goto :goto_0

    .line 39
    :cond_3
    iget v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->entries:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->entries:I

    const v4, 0xc350

    if-gt v1, v4, :cond_9

    .line 40
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSNestedZip;->checked(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 41
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, ".zip"

    invoke-virtual {v4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, ".oiv"

    invoke-virtual {v4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 42
    :cond_4
    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x4

    if-ge v2, v4, :cond_7

    .line 43
    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-virtual {v1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 44
    const-string v2, "[a-zA-Z0-9_.+-]+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nested_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->entries:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 45
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 46
    new-instance v2, Lcom/thegwchr/fuzzy/NSNestedZip$1;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/NSNestedZip$1;-><init>(Lcom/thegwchr/fuzzy/NSNestedZip;Ljava/io/InputStream;)V

    .line 51
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->streams:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/zip/ZipInputStream;

    invoke-direct {v3, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 42
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Nested ZIP depth limit reached"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 53
    :cond_8
    iput-boolean v3, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->active:Z

    .line 54
    new-instance v0, Ljava/util/zip/ZipEntry;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->prefixes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 39
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Too many ZIP entries"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 56
    :cond_a
    return-object v1

    .line 28
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ZIP closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->drain:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lcom/thegwchr/fuzzy/NSNestedZip;->read([BII)I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->drain:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    :goto_0
    return v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/thegwchr/fuzzy/NSNestedZip;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->closed:Z

    if-nez v0, :cond_2

    if-nez p3, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip;->active:Z

    if-nez v0, :cond_1

    const/4 p1, -0x1

    return p1

    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSNestedZip;->current()Ljava/util/zip/ZipInputStream;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSNestedZip;->count(I)V

    return p1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "ZIP closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
