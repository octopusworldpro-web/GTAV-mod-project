.class final Lcom/thegwchr/fuzzy/b;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a()Ljava/lang/String;
    .locals 1

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/b;->b([I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x60
        0x2b
        0x38
        0x37
        0x37
        0x34
        0xf
        0x38
        0x24
        0x21
        0x29
        0x70
    .end array-data
.end method

.method private static varargs b([I)Ljava/lang/String;
    .locals 3

    array-length v0, p0

    new-array v0, v0, [C

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget v2, p0, v1

    xor-int/lit8 v2, v2, 0x4d

    int-to-char v2, v2

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method static c()Ljava/lang/String;
    .locals 1

    const/16 v0, 0xb

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/b;->b([I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x2f
        0x38
        0x24
        0x21
        0x29
        0x1f
        0x28
        0x3d
        0x22
        0x3f
        0x39
    .end array-data
.end method

.method static d(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    const-string p1, "[0-9a-f]{64}"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "v1_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "invalid"

    return-object p0
.end method

.method static e()Ljava/lang/String;
    .locals 1

    const/16 v0, 0x40

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/b;->b([I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x7f
        0x75
        0x2f
        0x7d
        0x78
        0x79
        0x2f
        0x2e
        0x7f
        0x74
        0x2b
        0x74
        0x2e
        0x74
        0x28
        0x29
        0x7f
        0x75
        0x7c
        0x7d
        0x78
        0x75
        0x7a
        0x28
        0x29
        0x28
        0x28
        0x7b
        0x7a
        0x2c
        0x7e
        0x28
        0x7c
        0x74
        0x29
        0x2b
        0x7e
        0x7c
        0x2b
        0x78
        0x2e
        0x74
        0x2e
        0x7c
        0x7c
        0x2f
        0x2b
        0x7c
        0x7c
        0x7a
        0x7f
        0x7f
        0x79
        0x74
        0x7d
        0x7e
        0x2b
        0x78
        0x7d
        0x74
        0x7b
        0x2f
        0x7d
        0x2f
    .end array-data
.end method
