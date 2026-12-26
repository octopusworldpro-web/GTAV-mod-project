.class final Lcom/thegwchr/fuzzy/NSRpfImport;
.super Ljava/lang/Object;
.source "NSRpfImport.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static prepare(Ljava/nio/file/Path;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSCompatibility;->check(Ljava/nio/file/Path;)V

    .line 11
    const-string v0, "<"

    const-string v1, "content.xml"

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 12
    new-instance v3, Lcom/thegwchr/fuzzy/mods/Rpf7;

    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/thegwchr/fuzzy/mods/Rpf7;-><init>(Ljava/io/File;Z)V

    .line 13
    :try_start_0
    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->root()Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v4

    const-string v6, "setup2.xml"

    invoke-virtual {v3, v4, v6}, Lcom/thegwchr/fuzzy/mods/Rpf7;->child(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;)Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v4

    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->root()Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v6

    invoke-virtual {v3, v6, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->child(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;)Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v6

    .line 14
    if-eqz v4, :cond_7

    if-eqz v6, :cond_7

    iget-boolean v7, v4, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-nez v7, :cond_7

    iget-boolean v7, v6, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-nez v7, :cond_7

    .line 15
    new-instance v7, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/thegwchr/fuzzy/mods/Rpf7;->read(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)[B

    move-result-object v4

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v4, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 16
    new-instance v4, Ljava/lang/String;

    invoke-virtual {v3, v6}, Lcom/thegwchr/fuzzy/mods/Rpf7;->read(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)[B

    move-result-object v6

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v6, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 17
    const-string v6, "(?i)<nameHash>\\s*([a-z0-9_.+-]+)\\s*</nameHash>"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 18
    const/4 v8, 0x1

    if-eqz p2, :cond_0

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 19
    :cond_0
    if-eqz p2, :cond_2

    if-eqz p1, :cond_1

    const-string p2, "dlc"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot identify DLC name"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :cond_2
    :goto_0
    invoke-virtual {v7, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 21
    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->root()Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object p2

    const-string v0, "x64"

    invoke-virtual {v3, p2, v0}, Lcom/thegwchr/fuzzy/mods/Rpf7;->child(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;)Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 22
    const-string v0, "android"

    if-eqz p2, :cond_3

    :try_start_1
    iget-boolean v6, p2, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->dir:Z

    if-eqz v6, :cond_3

    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->root()Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v6

    invoke-virtual {v3, v6, v0}, Lcom/thegwchr/fuzzy/mods/Rpf7;->child(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;)Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v6

    if-nez v6, :cond_3

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "%platform%"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object p2, p2, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->path:Ljava/lang/String;

    invoke-interface {v2, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    :cond_3
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_5

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSRpfRename;->rename(Ljava/nio/file/Path;)Z

    move-result p2

    if-nez p2, :cond_5

    .line 24
    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object p2

    const-string v4, "adapt-"

    const-string v6, ".rpf"

    new-array v7, v5, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {p2, v4, v6, v7}, Ljava/nio/file/Files;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 25
    :try_start_2
    invoke-interface {p2}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->rebuild(Ljava/io/File;Ljava/util/Map;)V

    new-instance v2, Lcom/thegwchr/fuzzy/mods/Rpf7;

    invoke-interface {p2}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v4

    invoke-direct {v2, v4, v5}, Lcom/thegwchr/fuzzy/mods/Rpf7;-><init>(Ljava/io/File;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->root()Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v4

    invoke-virtual {v2, v4, v0}, Lcom/thegwchr/fuzzy/mods/Rpf7;->child(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;)Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->root()Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v0

    invoke-virtual {v2, v0, v1}, Lcom/thegwchr/fuzzy/mods/Rpf7;->child(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Ljava/lang/String;)Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_4

    :try_start_4
    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->close()V

    .line 26
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/nio/file/CopyOption;

    sget-object v1, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v1, v0, v5

    sget-object v1, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v1, v0, v8

    invoke-static {p2, p0, v0}, Lcom/thegwchr/fuzzy/NSRpfRename;->replace(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 27
    :try_start_5
    invoke-static {p2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    .line 25
    :cond_4
    :try_start_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Adaptation verification failed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :catchall_0
    move-exception p0

    :try_start_7
    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 27
    :catchall_2
    move-exception p0

    :try_start_9
    invoke-static {p2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    throw p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 29
    :cond_5
    :goto_2
    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->close()V

    .line 30
    return-object p1

    .line 20
    :cond_6
    :try_start_a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid DLC metadata"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 14
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Missing setup2.xml or content.xml"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 12
    :catchall_3
    move-exception p0

    :try_start_b
    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/mods/Rpf7;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
.end method
