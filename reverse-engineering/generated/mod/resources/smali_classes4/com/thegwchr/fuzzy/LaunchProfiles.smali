.class public final Lcom/thegwchr/fuzzy/LaunchProfiles;
.super Ljava/lang/Object;
.source "LaunchProfiles.java"


# static fields
.field private static final MODE_KEY:Ljava/lang/String; = "com.thegwchr.fuzzy.NS_SANDBOX"

.field private static final MOD_CONFIGS:[Ljava/lang/String;

.field private static final STORY_DLC:Ljava/lang/String; = "ns_story_dlclist.xml"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 17
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "ns_dclist.xml"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "dlclist.xml"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "gameconfig.xml"

    aput-object v2, v0, v1

    sput-object v0, Lcom/thegwchr/fuzzy/LaunchProfiles;->MOD_CONFIGS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ensureFolder(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not create "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 114
    :cond_1
    :goto_0
    return-void
.end method

.method private static ensureSandboxSave(Landroid/app/Activity;Ljava/io/File;)V
    .locals 3

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50000"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50001"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50002"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50003"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50004"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50005"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50006"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50007"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50008"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50009"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50010"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50011"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50012"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50013"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50014"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50015"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v1, "SGTA50000"

    invoke-static {p0, p1, v1}, Lcom/thegwchr/fuzzy/LaunchProfiles;->seed(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "SGTA50000.bak"

    invoke-static {p0, p1, v1}, Lcom/thegwchr/fuzzy/LaunchProfiles;->seed(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "SGTA50000"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Sandbox save missing"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    return-void
.end method

.method public static install(Ljava/io/InputStream;Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    const-string v0, ".tmp"

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, ".ns-"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 128
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 129
    const/16 v2, 0x4000

    :try_start_1
    new-array v2, v2, [B

    .line 131
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v3, v4, :cond_0

    .line 132
    invoke-virtual {v1, v2, v5, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 134
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 135
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/nio/file/CopyOption;

    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v2, v1, v5

    sget-object v2, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {p0, p1, v1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    invoke-interface {p1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSFileAccess;->file(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 138
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 139
    nop

    .line 140
    return-void

    .line 128
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 138
    :catchall_2
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 139
    throw p0
.end method

.method public static matchesStorySafeList(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "savedata/ns_story_dlclist.xml"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 100
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p1

    .line 101
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-byte v3, p1, v2

    .line 102
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 v3, v3, 0xff

    if-eq v4, v3, :cond_1

    .line 103
    nop

    .line 107
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 103
    :cond_0
    return v1

    .line 101
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 106
    :cond_2
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, -0x1

    if-ne p1, v0, :cond_3

    const/4 v1, 0x1

    .line 107
    :cond_3
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 106
    :cond_4
    return v1

    .line 99
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_5

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    throw p1
.end method

.method private static moveAllSaves(Ljava/io/File;Ljava/io/File;)V
    .locals 1

    const-string v0, "SGTA50000"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50000.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50001"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50001.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50002"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50002.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50003"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50003.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50004"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50004.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50005"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50005.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50006"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50006.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50007"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50007.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50008"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50008.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50009"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50009.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50010"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50010.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50011"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50011.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50012"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50012.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50013"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50013.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50014"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50014.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50015"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50015.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static moveAutosaves(Ljava/io/File;Ljava/io/File;)V
    .locals 1

    const-string v0, "SGTA50015"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "SGTA50015.bak"

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static moveSave(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Autosave move failed or destination exists"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method private static nsProfileFile(Landroid/app/Activity;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ns_gameconfig_profile"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x0

    return-object v1

    :cond_0
    const-string v1, "custom_ns"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v1, "custom_ns_gameconfig.xml"

    return-object v1

    :cond_1
    const-string v1, "balanced_plus"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v1, "balanced_plus_gameconfig.xml"

    return-object v1

    :cond_2
    const-string v1, "extreme"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v1, "extreme_gameconfig.xml"

    return-object v1

    :cond_3
    const-string v1, "balanced"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v1, "balanced_gameconfig.xml"

    return-object v1

    :cond_4
    const/4 v1, 0x0

    return-object v1
.end method

.method public static prepare(Landroid/app/Activity;Ljava/io/File;Z)Z
    .locals 10

    .line 46
    const/4 v0, 0x0

    const-string v1, "ns_story_dlclist.xml"

    const/4 v2, 0x1

    if-eqz p2, :cond_0

    .line 47
    :try_start_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/LaunchProfiles;->ensureFolder(Ljava/io/File;)V

    nop

    nop

    nop

    nop

    nop

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 66
    goto :goto_0

    .line 67
    :cond_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/LaunchProfiles;->ensureFolder(Ljava/io/File;)V

    .line 68
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "savedata/ns_story_dlclist.xml"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    :try_start_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/LaunchProfiles;->install(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 70
    if-eqz v3, :cond_1

    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    .line 72
    :cond_1
    :goto_0
    return v2

    .line 68
    :catchall_0
    move-exception p1

    if-eqz v3, :cond_2

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0

    .line 73
    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 74
    :goto_2
    const-string v1, "NSLaunchProfiles"

    const-string v3, "Could not prepare game profile"

    invoke-static {v1, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 75
    if-eqz p2, :cond_3

    const-string p1, "Could not prepare GTA Sandbox save data."

    goto :goto_3

    .line 76
    :cond_3
    const-string p1, "Could not enable Story Safe."

    :goto_3
    nop

    .line 75
    invoke-static {p0, p1, v2}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    .line 77
    return v0
.end method

.method private static protectAutosave(Ljava/io/File;Z)V
    .locals 4

    new-instance v0, Ljava/io/File;

    const-string v1, ".ns_story_autosave"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz p1, :cond_0

    if-nez v1, :cond_1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->ensureFolder(Ljava/io/File;)V

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveAutosaves(Ljava/io/File;Ljava/io/File;)V

    return-void

    :cond_0
    if-eqz v1, :cond_2

    :cond_1
    const-string v2, ".ns_sandbox_autosave_"

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v3, v2, v1}, Ljava/nio/file/Files;->createTempDirectory(Ljava/nio/file/Path;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v2

    invoke-interface {v2}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveAutosaves(Ljava/io/File;Ljava/io/File;)V

    if-nez p1, :cond_2

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->moveAutosaves(Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_2
    return-void
.end method

.method public static resolve(Landroid/app/Activity;Ljava/io/File;)Ljava/io/File;
    .locals 4

    .line 26
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 27
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "com.thegwchr.fuzzy.NS_SANDBOX"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 28
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/LaunchProfiles;->ensureFolder(Ljava/io/File;)V

    .line 31
    invoke-static {p0, p1, v1}, Lcom/thegwchr/fuzzy/LaunchProfiles;->switchSaves(Landroid/app/Activity;Ljava/io/File;Z)V

    new-instance v0, Ljava/io/File;

    const-string v2, "ns_gameconfig.xml"

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 32
    if-eqz v1, :cond_2

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->nsProfileFile(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Could not remove Sandbox gameconfig override"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    return-object p1

    :cond_2
    const-string v1, "ori_gameconfig.xml"

    .line 34
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savedata/test/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :try_start_1
    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->install(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    if-eqz p0, :cond_4

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    .line 40
    :cond_4
    nop

    .line 41
    return-object p1

    .line 34
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_5

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0

    .line 38
    :catch_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    .line 39
    :goto_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Could not prepare NS gameconfig"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static seed(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    .line 119
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "savedata/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 120
    :try_start_0
    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/LaunchProfiles;->install(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    goto :goto_1

    .line 119
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_0

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw p1

    .line 123
    :cond_1
    :goto_1
    return-void
.end method

.method public static setGameconfigProfile(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 3

    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ns_gameconfig_profile"

    const-string v2, "default"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method

.method public static setSandbox(Landroid/content/Intent;Z)V
    .locals 1

    .line 22
    const-string v0, "com.thegwchr.fuzzy.NS_SANDBOX"

    invoke-virtual {p0, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 23
    return-void
.end method

.method private static switchSaves(Landroid/app/Activity;Ljava/io/File;Z)V
    .locals 6

    if-eqz p2, :cond_0

    new-instance v2, Ljava/io/File;

    const-string v3, "save_sandbox"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/thegwchr/fuzzy/LaunchProfiles;->ensureFolder(Ljava/io/File;)V

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/LaunchProfiles;->ensureSandboxSave(Landroid/app/Activity;Ljava/io/File;)V

    :cond_0
    return-void
.end method
