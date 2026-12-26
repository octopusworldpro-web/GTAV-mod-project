.class public final Lcom/thegwchr/fuzzy/NSRepairTools;
.super Ljava/lang/Object;


# direct methods
.method public static backup(Landroid/content/Context;Ljava/io/File;Z)V
    .locals 9

    move-object v0, p1

    if-eqz p2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "save_sandbox"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_5

    const/4 v2, 0x0

    array-length v3, v1

    :goto_0
    if-ge v2, v3, :cond_4

    aget-object v4, v1, v2

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "SGTA500(0[0-9]|1[0-5])([.]bak)?"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/io/File;

    const-string v2, "ns_repair_backups"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "Story-"

    if-eqz p2, :cond_3

    const-string v2, "Sandbox-"

    :cond_3
    const-string v3, ".zip"

    invoke-static {v2, v3, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/NSSaveBackup;->repairZip(Ljava/io/File;Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_4
    return-void

    :catchall_0
    move-exception v4

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v4

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    throw v4

    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot read or back up save folder"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static clearTemp(Landroid/content/Context;)V
    .locals 4

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "driver-import.zip"

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSRepairTools;->removeTemp(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "fuzzy-update.download"

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSRepairTools;->removeTemp(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "fuzzy-update.apk"

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSRepairTools;->removeTemp(Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static removeTemp(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_0
    return-void
.end method
