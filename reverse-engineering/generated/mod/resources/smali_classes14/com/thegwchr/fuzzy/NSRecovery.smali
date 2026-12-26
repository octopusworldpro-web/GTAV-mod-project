.class public final Lcom/thegwchr/fuzzy/NSRecovery;
.super Ljava/lang/Object;
.source "NSRecovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/NSRecovery$State;
    }
.end annotation


# static fields
.field static final MAX:I = 0x100000

.field static final WINDOW:J = 0x1d4c0L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static added([B[B)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 15
    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSRecovery;->names([B)Ljava/util/Set;

    move-result-object p1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->names([B)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    return-object p1
.end method

.method public static attach(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->recover(Landroid/content/Context;)V

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/NSHistory;->attach(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public static declared-synchronized beforeApply(Landroid/content/Context;)V
    .locals 4

    const-class v0, Lcom/thegwchr/fuzzy/NSRecovery;

    monitor-enter v0

    .line 27
    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->recover(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->dir(Landroid/content/Context;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSRecovery;->load(Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSRecovery$State;

    move-result-object v2

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->list(Landroid/content/Context;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->read(Ljava/nio/file/Path;)[B

    move-result-object p0

    iget-object v3, v2, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    if-nez v3, :cond_0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->names([B)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    iput-object p0, v2, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSRecovery;->save(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSRecovery$State;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 27
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 27
    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    monitor-exit v0

    return-void
.end method

.method static decide(Lcom/thegwchr/fuzzy/NSRecovery$State;Ljava/nio/file/Path;IIJ)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    iget-wide v0, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-lez v0, :cond_8

    iget-wide v4, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    cmp-long v0, p4, v4

    if-gez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSRecovery;->read(Ljava/nio/file/Path;)[B

    move-result-object v0

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-eq p2, v4, :cond_2

    const/4 v4, 0x5

    if-eq p2, v4, :cond_2

    const/4 v4, 0x2

    if-ne p2, v4, :cond_1

    const/16 v4, 0xb

    if-eq p3, v4, :cond_2

    const/4 v4, 0x6

    if-eq p3, v4, :cond_2

    const/4 v4, 0x7

    if-ne p3, v4, :cond_1

    goto :goto_0

    :cond_1
    move p3, v1

    goto :goto_1

    :cond_2
    :goto_0
    move p3, v5

    :goto_1
    iget-wide v6, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    sub-long v6, p4, v6

    const-wide/32 v8, 0x1d4c0

    cmp-long v4, v6, v8

    if-gtz v4, :cond_3

    move v1, v5

    :cond_3
    iget-object v4, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    iget-object v6, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    invoke-static {v4, v6}, Lcom/thegwchr/fuzzy/NSRecovery;->added([B[B)Ljava/util/Set;

    move-result-object v4

    .line 19
    if-eqz p3, :cond_4

    if-eqz v1, :cond_4

    iget-object v6, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    if-eqz v6, :cond_4

    iget-object v6, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    if-eqz v6, :cond_4

    iget-object v6, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    invoke-static {v0, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    .line 21
    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/NSRecovery;->write(Ljava/nio/file/Path;[B)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Auto disabled "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSRecovery;->summarize(Ljava/util/Set;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ". Previous DLC list restored after startup crash. Suspected DLC; no files deleted."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->notice:Ljava/lang/String;

    goto :goto_2

    .line 22
    :cond_4
    if-eqz p3, :cond_5

    if-eqz v1, :cond_5

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    if-nez p1, :cond_5

    const-string p1, "Startup crash detected. No previous DLC list available; no automatic changes."

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->notice:Ljava/lang/String;

    goto :goto_2

    .line 23
    :cond_5
    if-nez p3, :cond_7

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_7

    if-eq p2, v5, :cond_6

    iget-wide p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    sub-long/2addr p4, p1

    cmp-long p1, p4, v8

    if-lez p1, :cond_7

    :cond_6
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    .line 24
    :cond_7
    :goto_2
    iput-wide v2, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    return v5

    .line 18
    :cond_8
    :goto_3
    return v1
.end method

.method static dir(Landroid/content/Context;)Ljava/nio/file/Path;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 6
    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v4, v0, v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "%02x"

    invoke-static {v5, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ns-recovery-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized launch(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    const-class v0, Lcom/thegwchr/fuzzy/NSRecovery;

    monitor-enter v0

    .line 28
    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->recover(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->dir(Landroid/content/Context;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSRecovery;->load(Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSRecovery$State;

    move-result-object v2

    const-wide/16 v3, 0x0

    iput-wide v3, v2, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    const-string v3, "com.thegwchr.fuzzy.NS_SANDBOX"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->list(Landroid/content/Context;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->read(Ljava/nio/file/Path;)[B

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->names([B)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    iput-object p0, v2, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    :cond_0
    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSRecovery;->save(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSRecovery$State;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 28
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 28
    :catch_0
    move-exception p0

    :goto_0
    monitor-exit v0

    return-void
.end method

.method static list(Landroid/content/Context;)Ljava/nio/file/Path;
    .locals 1

    .line 7
    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const-string v0, "ns_dlclist.xml"

    invoke-interface {p0, v0}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0
.end method

.method static load(Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSRecovery$State;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    new-instance v0, Lcom/thegwchr/fuzzy/NSRecovery$State;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/NSRecovery$State;-><init>()V

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v2}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v0

    :cond_0
    new-instance v2, Ljava/io/DataInputStream;

    new-array v1, v1, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v1}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :try_start_0
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    const v1, 0x4e535232    # 8.8634483E8f

    if-ne p0, v1, :cond_1

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSRecovery;->loadBytes(Ljava/io/DataInputStream;)[B

    move-result-object p0

    iput-object p0, v0, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSRecovery;->loadBytes(Ljava/io/DataInputStream;)[B

    move-result-object p0

    iput-object p0, v0, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/thegwchr/fuzzy/NSRecovery$State;->notice:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V

    return-object v0

    :cond_1
    :try_start_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid recovery state"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method static loadBytes(Ljava/io/DataInputStream;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-ltz v0, :cond_1

    const/high16 v1, 0x100000

    if-gt v0, v1, :cond_1

    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Ljava/io/DataInputStream;->readFully([B)V

    return-object v0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid state"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static names([B)Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 14
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "(?i)<Item>\\s*dlcpacks:/([a-z0-9_.+-]+)/?\\s*</Item>"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method static notice(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 29
    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->dir(Landroid/content/Context;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->load(Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSRecovery$State;

    move-result-object p0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->notice:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string p0, "Recovery status unavailable"

    return-object p0
.end method

.method static put(Ljava/io/DataOutputStream;[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    if-nez p1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    array-length v0, p1

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->write([B)V

    :cond_1
    return-void
.end method

.method static read(Ljava/nio/file/Path;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static declared-synchronized recover(Landroid/content/Context;)V
    .locals 11

    const-class v0, Lcom/thegwchr/fuzzy/NSRecovery;

    monitor-enter v0

    .line 26
    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->dir(Landroid/content/Context;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSRecovery;->load(Ljava/nio/file/Path;)Lcom/thegwchr/fuzzy/NSRecovery$State;

    move-result-object v8

    iget-wide v2, v8, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :cond_1
    :try_start_1
    const-string v2, "activity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x10

    invoke-virtual {v2, v3, v4, v5}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ApplicationExitInfo;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":game"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    iget-wide v9, v8, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    cmp-long v5, v5, v9

    if-ltz v5, :cond_3

    if-eqz v3, :cond_4

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v9

    cmp-long v5, v5, v9

    if-lez v5, :cond_3

    :cond_4
    move-object v3, v4

    goto :goto_1

    :cond_5
    if-eqz v3, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRecovery;->list(Landroid/content/Context;)Ljava/nio/file/Path;

    move-result-object v2

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v5

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v6

    move-object v3, v2

    move-object v2, v8

    const-string v9, ""

    iput-object v9, v8, Lcom/thegwchr/fuzzy/NSRecovery$State;->notice:Ljava/lang/String;

    invoke-static/range {v2 .. v7}, Lcom/thegwchr/fuzzy/NSRecovery;->decide(Lcom/thegwchr/fuzzy/NSRecovery$State;Ljava/nio/file/Path;IIJ)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1, v8}, Lcom/thegwchr/fuzzy/NSRecovery;->save(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSRecovery$State;)V

    iget-object v2, v8, Lcom/thegwchr/fuzzy/NSRecovery$State;->notice:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/NSHistory;->crash(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    .line 26
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 26
    :catch_0
    move-exception p0

    goto/16 :goto_0
.end method

.method static save(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSRecovery$State;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const v2, 0x4e535232    # 8.8634483E8f

    :try_start_0
    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget-wide v2, p1, Lcom/thegwchr/fuzzy/NSRecovery$State;->started:J

    invoke-virtual {v1, v2, v3}, Ljava/io/DataOutputStream;->writeLong(J)V

    iget-object v2, p1, Lcom/thegwchr/fuzzy/NSRecovery$State;->baseline:[B

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSRecovery;->put(Ljava/io/DataOutputStream;[B)V

    iget-object v2, p1, Lcom/thegwchr/fuzzy/NSRecovery$State;->trial:[B

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSRecovery;->put(Ljava/io/DataOutputStream;[B)V

    iget-object p1, p1, Lcom/thegwchr/fuzzy/NSRecovery$State;->notice:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/NSRecovery;->write(Ljava/nio/file/Path;[B)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method static summarize(Ljava/util/Set;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    const/16 v4, 0xc

    if-lt v1, v4, :cond_0

    const-string p0, ", ..."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v1, v3

    goto :goto_0

    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static write(Ljava/nio/file/Path;[B)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/nio/file/attribute/FileAttribute;

    const-string v3, ".ns-recover-"

    const-string v4, ".tmp"

    invoke-static {v0, v3, v4, v2}, Ljava/nio/file/Files;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v0

    :try_start_0
    new-array v2, v1, [Ljava/nio/file/OpenOption;

    invoke-static {v0, p1, v2}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x2

    const/4 v2, 0x1

    :try_start_1
    new-array p1, p1, [Ljava/nio/file/CopyOption;

    sget-object v3, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v3, p1, v1

    sget-object v3, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v3, p1, v2

    invoke-static {v0, p0, p1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSFileAccess;->path(Ljava/nio/file/Path;)V
    :try_end_1
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    new-array p1, v2, [Ljava/nio/file/CopyOption;

    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v2, p1, v1

    invoke-static {v0, p0, p1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSFileAccess;->path(Ljava/nio/file/Path;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    return-void

    :catchall_0
    move-exception p0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    throw p0
.end method
