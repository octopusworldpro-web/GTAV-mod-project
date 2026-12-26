.class public Lcom/openiv/gtavloader/rpf/GtaCrypto;
.super Ljava/lang/Object;
.source "GtaCrypto.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GtaCrypto"

.field private static aesKey:[B

.field private static keysLoaded:Z

.field private static ngSubKeys:[[I

.field private static ngTables:[[[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const/4 v0, 0x0

    sput-boolean v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->keysLoaded:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decryptAes([B)[B
    .locals 8

    .line 111
    sget-boolean v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->keysLoaded:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->aesKey:[B

    if-nez v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    :try_start_0
    const-string v0, "AES/ECB/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    .line 114
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    sget-object v2, Lcom/openiv/gtavloader/rpf/GtaCrypto;->aesKey:[B

    const-string v3, "AES"

    invoke-direct {v0, v2, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 115
    array-length v0, p0

    new-array v0, v0, [B

    .line 116
    array-length v2, p0

    div-int/lit8 v2, v2, 0x10

    mul-int/lit8 v7, v2, 0x10

    .line 117
    if-lez v7, :cond_1

    .line 118
    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move v4, v7

    move-object v5, v0

    invoke-virtual/range {v1 .. v6}, Ljavax/crypto/Cipher;->doFinal([BII[BI)I

    .line 120
    :cond_1
    array-length v1, p0

    if-le v1, v7, :cond_2

    .line 121
    array-length v1, p0

    sub-int/2addr v1, v7

    invoke-static {p0, v7, v0, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    :cond_2
    return-object v0

    .line 124
    :catchall_0
    move-exception v0

    .line 125
    const-string v1, "GtaCrypto"

    const-string v2, "AES decryption error"

    invoke-static {v1, v2, v0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 126
    return-object p0

    .line 111
    :cond_3
    :goto_0
    return-object p0
.end method

.method public static decryptNg([BLjava/lang/String;I)[B
    .locals 7

    .line 154
    sget-boolean v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->keysLoaded:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngSubKeys:[[I

    if-eqz v0, :cond_3

    sget-object v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngTables:[[[I

    if-nez v0, :cond_0

    goto :goto_1

    .line 158
    :cond_0
    invoke-static {p1, p2}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->getNgKeyIndex(Ljava/lang/String;I)I

    move-result p1

    .line 159
    sget-object p2, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngSubKeys:[[I

    aget-object p1, p2, p1

    .line 161
    array-length p2, p0

    new-array p2, p2, [B

    .line 162
    array-length v0, p0

    const/16 v1, 0x10

    div-int/2addr v0, v1

    .line 164
    new-array v2, v1, [B

    .line 165
    new-array v3, v1, [B

    .line 167
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_1

    .line 168
    mul-int/lit8 v6, v5, 0x10

    invoke-static {p0, v6, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 169
    invoke-static {v2, p1, v3}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->decryptNgBlock([B[I[B)V

    .line 170
    invoke-static {v3, v4, p2, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 167
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 174
    :cond_1
    array-length p1, p0

    rem-int/2addr p1, v1

    .line 175
    if-eqz p1, :cond_2

    .line 176
    array-length v0, p0

    sub-int/2addr v0, p1

    .line 177
    invoke-static {p0, v0, p2, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 180
    :cond_2
    return-object p2

    .line 155
    :cond_3
    :goto_1
    return-object p0
.end method

.method private static decryptNgBlock([B[I[B)V
    .locals 3

    .line 184
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 185
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, v0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->roundA([B[III)V

    .line 186
    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-static {p0, p1, v1, v2}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->roundA([B[III)V

    .line 187
    const/4 v1, 0x2

    :goto_0
    const/16 v2, 0xf

    if-gt v1, v2, :cond_0

    .line 188
    mul-int/lit8 v2, v1, 0x4

    invoke-static {p0, p1, v1, v2}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->roundB([B[III)V

    .line 187
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 190
    :cond_0
    const/16 v1, 0x40

    const/16 v2, 0x10

    invoke-static {p0, p1, v2, v1}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->roundA([B[III)V

    .line 191
    invoke-static {p0, v0, p2, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 192
    return-void
.end method

.method public static getNgKeyIndex(Ljava/lang/String;I)I
    .locals 4

    .line 148
    invoke-static {p0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->jenkinsHash(Ljava/lang/String;)I

    move-result p0

    .line 149
    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    int-to-long p0, p1

    and-long/2addr p0, v2

    add-long/2addr v0, p0

    const-wide/16 p0, 0x3d

    add-long/2addr v0, p0

    .line 150
    const-wide/16 p0, 0x65

    rem-long/2addr v0, p0

    long-to-int p0, v0

    return p0
.end method

.method public static declared-synchronized init(Ljava/io/InputStream;Ljava/io/InputStream;Ljava/io/InputStream;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;

    monitor-enter v0

    .line 60
    :try_start_0
    invoke-static {p0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->readFully(Ljava/io/InputStream;)[B

    move-result-object p0

    sput-object p0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->aesKey:[B

    .line 61
    sget-object p0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->aesKey:[B

    array-length p0, p0

    const/16 v1, 0x20

    if-ne p0, v1, :cond_7

    .line 66
    invoke-static {p1}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->readFully(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 67
    array-length p1, p0

    const/16 v1, 0x6b50

    if-lt p1, v1, :cond_6

    .line 70
    const/4 p1, 0x2

    new-array v1, p1, [I

    const/16 v2, 0x44

    const/4 v3, 0x1

    aput v2, v1, v3

    const/16 v4, 0x65

    const/4 v5, 0x0

    aput v4, v1, v5

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    sput-object v1, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngSubKeys:[[I

    .line 71
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 72
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v4, :cond_1

    .line 73
    const/4 v6, 0x0

    :goto_1
    if-ge v6, v2, :cond_0

    .line 74
    sget-object v7, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngSubKeys:[[I

    aget-object v7, v7, v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    aput v8, v7, v6

    .line 73
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 72
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 79
    :cond_1
    invoke-static {p2}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->readFully(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 80
    array-length p2, p0

    const v1, 0x44000

    if-lt p2, v1, :cond_5

    .line 83
    const/4 p2, 0x3

    new-array p2, p2, [I

    const/16 v1, 0x100

    aput v1, p2, p1

    const/16 p1, 0x10

    aput p1, p2, v3

    const/16 v2, 0x11

    aput v2, p2, v5

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, p2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[[I

    sput-object p2, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngTables:[[[I

    .line 84
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object p2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 85
    const/4 p2, 0x0

    :goto_2
    if-ge p2, v2, :cond_4

    .line 86
    const/4 v4, 0x0

    :goto_3
    if-ge v4, p1, :cond_3

    .line 87
    const/4 v6, 0x0

    :goto_4
    if-ge v6, v1, :cond_2

    .line 88
    sget-object v7, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngTables:[[[I

    aget-object v7, v7, p2

    aget-object v7, v7, v4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    aput v8, v7, v6

    .line 87
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 86
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 85
    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 93
    :cond_4
    sput-boolean v3, Lcom/openiv/gtavloader/rpf/GtaCrypto;->keysLoaded:Z

    .line 94
    const-string p0, "GtaCrypto"

    const-string p1, "GTA V Cryptographic Keys loaded successfully!"

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->logI(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    monitor-exit v0

    return-void

    .line 81
    :cond_5
    :try_start_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "gtav_ng_decrypt_tables.dat must be 278800 bytes"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 68
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "gtav_ng_key.dat must be at least 27472 bytes"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 62
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object p1, Lcom/openiv/gtavloader/rpf/GtaCrypto;->aesKey:[B

    array-length p1, p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "gtav_aes_key.dat must be 32 bytes, got "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    :catchall_0
    move-exception p0

    monitor-exit v0

    goto :goto_6

    :goto_5
    throw p0

    :goto_6
    goto :goto_5
.end method

.method public static declared-synchronized init(Landroid/content/Context;)Z
    .locals 5

    const-class v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;

    monitor-enter v0

    .line 45
    :try_start_0
    sget-boolean v1, Lcom/openiv/gtavloader/rpf/GtaCrypto;->keysLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    monitor-exit v0

    return v2

    .line 47
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v3, "keys/gtav_aes_key.dat"

    invoke-virtual {v1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "keys/gtav_ng_key.dat"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 49
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v4, "keys/gtav_ng_decrypt_tables.dat"

    invoke-virtual {p0, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 50
    invoke-static {v1, v3, p0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->init(Ljava/io/InputStream;Ljava/io/InputStream;Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    monitor-exit v0

    return v2

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    :try_start_2
    const-string v1, "GtaCrypto"

    const-string v2, "Failed to load keys from assets"

    invoke-static {v1, v2, p0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 54
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 44
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized isKeysLoaded()Z
    .locals 2

    const-class v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-boolean v1, Lcom/openiv/gtavloader/rpf/GtaCrypto;->keysLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 41
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static jenkinsHash(Ljava/lang/String;)I
    .locals 4

    .line 133
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 134
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 135
    nop

    .line 136
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-byte v3, p0, v1

    .line 137
    and-int/lit16 v3, v3, 0xff

    add-int/2addr v2, v3

    .line 138
    shl-int/lit8 v3, v2, 0xa

    add-int/2addr v2, v3

    .line 139
    ushr-int/lit8 v3, v2, 0x6

    xor-int/2addr v2, v3

    .line 136
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 141
    :cond_0
    shl-int/lit8 p0, v2, 0x3

    add-int/2addr v2, p0

    .line 142
    ushr-int/lit8 p0, v2, 0xb

    xor-int/2addr p0, v2

    .line 143
    shl-int/lit8 v0, p0, 0xf

    add-int/2addr p0, v0

    .line 144
    return p0
.end method

.method private static logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 34
    :try_start_0
    invoke-static {p0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    goto :goto_1

    .line 35
    :catchall_0
    move-exception v0

    .line 36
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "] "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 38
    :goto_1
    return-void
.end method

.method private static logI(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 26
    :try_start_0
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    goto :goto_0

    .line 27
    :catchall_0
    move-exception v0

    .line 28
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "] "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 30
    :goto_0
    return-void
.end method

.method private static putIntLe([BII)V
    .locals 2

    .line 236
    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 237
    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 238
    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 239
    add-int/lit8 p1, p1, 0x3

    ushr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 240
    return-void
.end method

.method private static readFully(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 98
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 99
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 101
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 102
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 104
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 105
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static roundA([B[III)V
    .locals 11

    .line 195
    sget-object v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngTables:[[[I

    aget-object p2, v0, p2

    .line 196
    const/4 v0, 0x0

    aget-object v1, p2, v0

    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    aget v1, v1, v2

    const/4 v2, 0x1

    aget-object v3, p2, v2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    aget v2, v3, v2

    xor-int/2addr v1, v2

    const/4 v2, 0x2

    aget-object v3, p2, v2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    aget v2, v3, v2

    xor-int/2addr v1, v2

    const/4 v2, 0x3

    aget-object v3, p2, v2

    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xff

    aget v3, v3, v4

    xor-int/2addr v1, v3

    aget v3, p1, p3

    xor-int/2addr v1, v3

    .line 197
    const/4 v3, 0x4

    aget-object v4, p2, v3

    aget-byte v5, p0, v3

    and-int/lit16 v5, v5, 0xff

    aget v4, v4, v5

    const/4 v5, 0x5

    aget-object v6, p2, v5

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    aget v5, v6, v5

    xor-int/2addr v4, v5

    const/4 v5, 0x6

    aget-object v6, p2, v5

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    aget v5, v6, v5

    xor-int/2addr v4, v5

    const/4 v5, 0x7

    aget-object v6, p2, v5

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    aget v5, v6, v5

    xor-int/2addr v4, v5

    add-int/lit8 v5, p3, 0x1

    aget v5, p1, v5

    xor-int/2addr v4, v5

    .line 198
    const/16 v5, 0x8

    aget-object v6, p2, v5

    aget-byte v7, p0, v5

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    const/16 v7, 0x9

    aget-object v8, p2, v7

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    aget v7, v8, v7

    xor-int/2addr v6, v7

    const/16 v7, 0xa

    aget-object v8, p2, v7

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    aget v7, v8, v7

    xor-int/2addr v6, v7

    const/16 v7, 0xb

    aget-object v8, p2, v7

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    aget v7, v8, v7

    xor-int/2addr v6, v7

    add-int/lit8 v7, p3, 0x2

    aget v7, p1, v7

    xor-int/2addr v6, v7

    .line 199
    const/16 v7, 0xc

    aget-object v8, p2, v7

    aget-byte v9, p0, v7

    and-int/lit16 v9, v9, 0xff

    aget v8, v8, v9

    const/16 v9, 0xd

    aget-object v10, p2, v9

    aget-byte v9, p0, v9

    and-int/lit16 v9, v9, 0xff

    aget v9, v10, v9

    xor-int/2addr v8, v9

    const/16 v9, 0xe

    aget-object v10, p2, v9

    aget-byte v9, p0, v9

    and-int/lit16 v9, v9, 0xff

    aget v9, v10, v9

    xor-int/2addr v8, v9

    const/16 v9, 0xf

    aget-object p2, p2, v9

    aget-byte v9, p0, v9

    and-int/lit16 v9, v9, 0xff

    aget p2, p2, v9

    xor-int/2addr p2, v8

    add-int/2addr p3, v2

    aget p1, p1, p3

    xor-int/2addr p1, p2

    .line 201
    invoke-static {p0, v0, v1}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->putIntLe([BII)V

    .line 202
    invoke-static {p0, v3, v4}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->putIntLe([BII)V

    .line 203
    invoke-static {p0, v5, v6}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->putIntLe([BII)V

    .line 204
    invoke-static {p0, v7, p1}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->putIntLe([BII)V

    .line 205
    return-void
.end method

.method private static roundB([B[III)V
    .locals 17

    .line 208
    sget-object v0, Lcom/openiv/gtavloader/rpf/GtaCrypto;->ngTables:[[[I

    aget-object v0, v0, p2

    .line 209
    const/4 v1, 0x0

    aget-object v2, v0, v1

    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    aget v2, v2, v3

    const/4 v3, 0x7

    aget-object v4, v0, v3

    aget-byte v5, p0, v3

    and-int/lit16 v5, v5, 0xff

    aget v4, v4, v5

    xor-int/2addr v2, v4

    const/16 v4, 0xa

    aget-object v5, v0, v4

    aget-byte v6, p0, v4

    and-int/lit16 v6, v6, 0xff

    aget v5, v5, v6

    xor-int/2addr v2, v5

    const/16 v5, 0xd

    aget-object v6, v0, v5

    aget-byte v7, p0, v5

    and-int/lit16 v7, v7, 0xff

    aget v6, v6, v7

    xor-int/2addr v2, v6

    aget v6, p1, p3

    xor-int/2addr v2, v6

    .line 210
    const/4 v6, 0x1

    aget-object v7, v0, v6

    aget-byte v8, p0, v6

    and-int/lit16 v8, v8, 0xff

    aget v7, v7, v8

    const/4 v8, 0x4

    aget-object v9, v0, v8

    aget-byte v10, p0, v8

    and-int/lit16 v10, v10, 0xff

    aget v9, v9, v10

    xor-int/2addr v7, v9

    const/16 v9, 0xb

    aget-object v10, v0, v9

    aget-byte v11, p0, v9

    and-int/lit16 v11, v11, 0xff

    aget v10, v10, v11

    xor-int/2addr v7, v10

    const/16 v10, 0xe

    aget-object v11, v0, v10

    aget-byte v12, p0, v10

    and-int/lit16 v12, v12, 0xff

    aget v11, v11, v12

    xor-int/2addr v7, v11

    add-int/lit8 v11, p3, 0x1

    aget v11, p1, v11

    xor-int/2addr v7, v11

    .line 211
    const/4 v11, 0x2

    aget-object v12, v0, v11

    aget-byte v13, p0, v11

    and-int/lit16 v13, v13, 0xff

    aget v12, v12, v13

    const/4 v13, 0x5

    aget-object v14, v0, v13

    aget-byte v15, p0, v13

    and-int/lit16 v15, v15, 0xff

    aget v14, v14, v15

    xor-int/2addr v12, v14

    const/16 v14, 0x8

    aget-object v15, v0, v14

    aget-byte v10, p0, v14

    and-int/lit16 v10, v10, 0xff

    aget v10, v15, v10

    xor-int/2addr v10, v12

    const/16 v12, 0xf

    aget-object v15, v0, v12

    aget-byte v5, p0, v12

    and-int/lit16 v5, v5, 0xff

    aget v5, v15, v5

    xor-int/2addr v5, v10

    add-int/lit8 v10, p3, 0x2

    aget v10, p1, v10

    xor-int/2addr v5, v10

    .line 212
    const/4 v10, 0x3

    aget-object v15, v0, v10

    aget-byte v12, p0, v10

    and-int/lit16 v12, v12, 0xff

    aget v12, v15, v12

    const/4 v15, 0x6

    aget-object v16, v0, v15

    aget-byte v9, p0, v15

    and-int/lit16 v9, v9, 0xff

    aget v9, v16, v9

    xor-int/2addr v9, v12

    const/16 v12, 0x9

    aget-object v16, v0, v12

    aget-byte v4, p0, v12

    and-int/lit16 v4, v4, 0xff

    aget v4, v16, v4

    xor-int/2addr v4, v9

    const/16 v9, 0xc

    aget-object v0, v0, v9

    aget-byte v12, p0, v9

    and-int/lit16 v12, v12, 0xff

    aget v0, v0, v12

    xor-int/2addr v0, v4

    add-int/lit8 v4, p3, 0x3

    aget v4, p1, v4

    xor-int/2addr v0, v4

    .line 214
    and-int/lit16 v4, v2, 0xff

    int-to-byte v4, v4

    aput-byte v4, p0, v1

    .line 215
    ushr-int/lit8 v1, v2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v6

    .line 216
    ushr-int/lit8 v1, v2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v11

    .line 217
    ushr-int/lit8 v1, v2, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v10

    .line 219
    and-int/lit16 v1, v7, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v8

    .line 220
    ushr-int/lit8 v1, v7, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v13

    .line 221
    ushr-int/lit8 v1, v7, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v15

    .line 222
    ushr-int/lit8 v1, v7, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v3

    .line 224
    and-int/lit16 v1, v5, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v14

    .line 225
    ushr-int/lit8 v1, v5, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x9

    aput-byte v1, p0, v2

    .line 226
    ushr-int/lit8 v1, v5, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xa

    aput-byte v1, p0, v2

    .line 227
    ushr-int/lit8 v1, v5, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xb

    aput-byte v1, p0, v2

    .line 229
    and-int/lit16 v1, v0, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v9

    .line 230
    ushr-int/lit8 v1, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xd

    aput-byte v1, p0, v2

    .line 231
    ushr-int/lit8 v1, v0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xe

    aput-byte v1, p0, v2

    .line 232
    ushr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/16 v1, 0xf

    aput-byte v0, p0, v1

    .line 233
    return-void
.end method
