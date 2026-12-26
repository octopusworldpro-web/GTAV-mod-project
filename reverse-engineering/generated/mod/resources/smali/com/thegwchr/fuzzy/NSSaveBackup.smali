.class public final Lcom/thegwchr/fuzzy/NSSaveBackup;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private code:I

.field private host:Lcom/thegwchr/fuzzy/LauncherActivity;

.field private message:Ljava/lang/String;

.field private notify:Z

.field private progress:Landroid/app/ProgressDialog;

.field private uri:Landroid/net/Uri;


# direct methods
.method private constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput p2, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->code:I

    return-void
.end method

.method private static cleanWork(Ljava/io/File;)V
    .locals 6

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSSaveBackup;->valid(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception v5

    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    .locals 4

    const/16 v0, 0x2000

    new-array v0, v0, [B

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_1

    add-int/2addr v1, v2

    const v3, 0x400000

    if-le v1, v3, :cond_0

    const-string v3, "Save file exceeds 4 MB"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSSaveBackup;->fail(Ljava/lang/String;)V

    :cond_0
    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    return v1
.end method

.method private displayName()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->uri:Landroid/net/Uri;

    const-string v6, "_display_name"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_0
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v6, :cond_1

    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x0

    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    if-eqz v7, :cond_1

    return-object v7

    :cond_0
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception v7

    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catch_0
    move-exception v7

    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    :cond_2
    return-object v7
.end method

.method private exportSave(Ljava/io/File;)V
    .locals 10

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v1, "Save folder is empty"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSSaveBackup;->fail(Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->uri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1

    new-instance v2, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    array-length v5, v0

    :goto_0
    :try_start_0
    if-ge v3, v5, :cond_2

    aget-object v6, v0, v3

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSSaveBackup;->valid(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    new-instance v8, Ljava/util/zip/ZipEntry;

    invoke-direct {v8, v7}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v8, v2}, Lcom/thegwchr/fuzzy/NSSaveBackup;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result v9

    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V

    invoke-static {v9}, Lcom/thegwchr/fuzzy/NSSaveBackup;->nonempty(I)V

    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    add-int/lit8 v4, v4, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSSaveBackup;->nonempty(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V

    throw v0
.end method

.method private static fail(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static finishBackup(Ljava/io/File;Ljava/io/File;)V
    .locals 5

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v0, v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".ns_save_backup_r3_pending_"

    const-string v2, ".ns_save_backup_r3_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v1, "[.]ns_save_backup_r3_[0-9a-fA-F-]{36}"

    invoke-static {p0, v1, v3}, Lcom/thegwchr/fuzzy/NSSaveBackup;->pruneWork(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    :cond_1
    return-void
.end method

.method private folder()Ljava/io/File;
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    iget v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->code:I

    const/16 v2, 0x6532

    if-lt v1, v2, :cond_0

    new-instance v1, Ljava/io/File;

    const-string v2, "save_sandbox"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    return-object v0
.end method

.method private importSave(Ljava/io/File;)V
    .locals 3

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSSaveBackup;->makeDir(Ljava/io/File;)V

    const-string v0, "[.]ns_import_[0-9a-fA-F-]{36}"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/thegwchr/fuzzy/NSSaveBackup;->pruneWork(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    const-string v0, ".ns_import_"

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :try_start_0
    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->importStaged(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->cleanWork(Ljava/io/File;)V

    return-void

    :catchall_0
    move-exception v1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->cleanWork(Ljava/io/File;)V

    throw v1
.end method

.method private importStaged(Ljava/io/File;Ljava/io/File;)V
    .locals 12

    move-object v0, p2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->displayName()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_0

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSSaveBackup;->valid(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-direct {p0, v0, v7}, Lcom/thegwchr/fuzzy/NSSaveBackup;->stageRaw(Ljava/io/File;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->uri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/util/zip/ZipInputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    :try_start_0
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    const-string v8, "story/"

    invoke-virtual {v11, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    const-string v8, "sandbox/"

    invoke-virtual {v11, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    :cond_2
    move-object v3, v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    goto :goto_0

    :cond_3
    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSSaveBackup;->valid(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_4

    invoke-static {v2, v8}, Lcom/thegwchr/fuzzy/NSSaveBackup;->writeStage(Ljava/io/InputStream;Ljava/io/File;)V

    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    const-string v7, "Invalid or mixed-mode backup ZIP"

    invoke-static/range {v7 .. v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSSaveBackup;->fail(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSSaveBackup;->nonempty(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V

    :goto_1
    const-string v1, ".ns_save_backup_r3_pending_"

    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/NSSaveBackup;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v3, :cond_7

    aget-object v5, v2, v4

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_6

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {v9, v10}, Lcom/thegwchr/fuzzy/NSSaveBackup;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_7
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_c

    aget-object v5, v2, v4

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v8

    if-nez v8, :cond_b

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_a

    aget-object v5, v2, v4

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_9

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-virtual {v8, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    goto :goto_5

    :cond_8
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    :cond_9
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_a
    const-string v8, "Could not restore save; previous files backed up"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/thegwchr/fuzzy/NSSaveBackup;->fail(Ljava/lang/String;)V

    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_c
    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/NSSaveBackup;->finishBackup(Ljava/io/File;Ljava/io/File;)V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V

    throw v0
.end method

.method private static makeDir(Ljava/io/File;)V
    .locals 1

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Could not create save folder"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->fail(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static nonempty(I)V
    .locals 1

    if-gtz p0, :cond_0

    const-string v0, "No valid save files found"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->fail(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static prefix(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x6532

    if-lt p0, v0, :cond_0

    const-string v0, "sandbox/"

    return-object v0

    :cond_0
    const-string v0, "story/"

    return-object v0
.end method

.method private static pruneWork(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 6

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSSaveBackup;->cleanWork(Ljava/io/File;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v5

    return-void
.end method

.method public static repairZip(Ljava/io/File;Ljava/io/OutputStream;)V
    .locals 10

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v1, "Save folder is empty"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSSaveBackup;->fail(Ljava/lang/String;)V

    :cond_0
    move-object v1, p1

    new-instance v2, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    array-length v5, v0

    :goto_0
    :try_start_0
    if-ge v3, v5, :cond_2

    aget-object v6, v0, v3

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSSaveBackup;->valid(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    new-instance v8, Ljava/util/zip/ZipEntry;

    invoke-direct {v8, v7}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v8, v2}, Lcom/thegwchr/fuzzy/NSSaveBackup;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result v9

    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V

    invoke-static {v9}, Lcom/thegwchr/fuzzy/NSSaveBackup;->nonempty(I)V

    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    add-int/lit8 v4, v4, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSSaveBackup;->nonempty(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V

    throw v0
.end method

.method public static result(Lcom/thegwchr/fuzzy/LauncherActivity;IILandroid/content/Intent;)Z
    .locals 4

    const/16 v0, 0x6530

    if-lt p1, v0, :cond_1

    const/16 v0, 0x6533

    if-gt p1, v0, :cond_1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/thegwchr/fuzzy/NSSaveBackup;

    invoke-direct {v1, p0, p1}, Lcom/thegwchr/fuzzy/NSSaveBackup;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;I)V

    iput-object v0, v1, Lcom/thegwchr/fuzzy/NSSaveBackup;->uri:Landroid/net/Uri;

    const-string v0, "Save Data"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Please wait..."

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 p2, 0x0

    invoke-static {p0, v0, v2, v3, p2}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, v1, Lcom/thegwchr/fuzzy/NSSaveBackup;->progress:Landroid/app/ProgressDialog;

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static rows(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;)V
    .locals 5

    const-string v0, "STORY SAVE DATA"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x0

    :goto_0
    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    const-string v1, "Export Story Data"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :pswitch_1
    const-string v1, "Import Story Data"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :pswitch_2
    const-string v1, "SANDBOX SAVE DATA"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Export Sandbox Data"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :pswitch_3
    const-string v1, "Import Sandbox Data"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    new-instance v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v2, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSSaveBackup;

    add-int/lit16 v4, v0, 0x6530

    invoke-direct {v3, p0, v4}, Lcom/thegwchr/fuzzy/NSSaveBackup;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v1, -0x2

    invoke-direct {v3, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private stageRaw(Ljava/io/File;Ljava/lang/String;)V
    .locals 5

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->uri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v4, "Could not open save file"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSSaveBackup;->fail(Ljava/lang/String;)V

    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSSaveBackup;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSSaveBackup;->nonempty(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception v4

    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v4

    :goto_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v4
.end method

.method private static unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->makeDir(Ljava/io/File;)V

    return-object v0
.end method

.method private static valid(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "SGTA500(0[0-9]|1[0-5])([.]bak)?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static writeStage(Ljava/io/InputStream;Ljava/io/File;)V
    .locals 3

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    move-result v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSSaveBackup;->nonempty(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception v2

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    throw v2
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    :try_start_0
    iget v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->code:I

    and-int/lit8 v1, v0, 0x1

    new-instance v2, Landroid/content/Intent;

    if-nez v1, :cond_1

    const-string v3, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "NS_Story_Save.zip"

    const/16 v4, 0x6532

    if-lt v0, v4, :cond_0

    const-string v3, "NS_Sandbox_Save.zip"

    :cond_0
    const-string v4, "android.intent.extra.TITLE"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_1
    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    :goto_0
    const-string v3, "android.intent.category.OPENABLE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "application/zip"

    if-eqz v1, :cond_2

    const-string v3, "*/*"

    :cond_2
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v3, v2, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string v2, "Could not open file picker"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void
.end method

.method public run()V
    .locals 4

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->notify:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->message:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->folder()Ljava/io/File;

    move-result-object v0

    iget v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->code:I

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_1

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->exportSave(Ljava/io/File;)V

    const-string v0, "Export successful"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSSaveBackup;->importSave(Ljava/io/File;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSFileAccess;->apply(Landroid/content/Context;)V

    const-string v0, "Import successful; matching saves replaced"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->message:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Save operation failed: "

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_2

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_2
    iput-object v2, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->message:Ljava/lang/String;

    :goto_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->notify:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSaveBackup;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
