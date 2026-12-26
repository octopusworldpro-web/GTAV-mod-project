.class public final Lcom/thegwchr/fuzzy/NSDocumentsProvider;
.super Landroid/provider/DocumentsProvider;
.source "NSDocumentsProvider.java"


# static fields
.field private static final DIR:Ljava/lang/String; = "vnd.android.document/directory"

.field private static final DOC_COLS:[Ljava/lang/String;

.field private static final GAME:Ljava/lang/String; = "ns/game"

.field private static final GAME_FILE:Ljava/util/regex/Pattern;

.field private static final ROOT:Ljava/lang/String; = "ns"

.field private static final ROOT_COLS:[Ljava/lang/String;

.field private static final SANDBOX:Ljava/lang/String; = "ns/userdata/save_sandbox"

.field private static final SAVE_FILE:Ljava/util/regex/Pattern;

.field private static final USER:Ljava/lang/String; = "ns/userdata"

.field private static final USER_FILE:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 15
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "root_id"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v3, "document_id"

    aput-object v3, v0, v1

    const-string v4, "title"

    const/4 v5, 0x2

    aput-object v4, v0, v5

    const-string v4, "summary"

    const/4 v6, 0x3

    aput-object v4, v0, v6

    const/4 v4, 0x4

    const-string v7, "flags"

    aput-object v7, v0, v4

    const-string v8, "icon"

    const/4 v9, 0x5

    aput-object v8, v0, v9

    const-string v8, "mime_types"

    const/4 v10, 0x6

    aput-object v8, v0, v10

    sput-object v0, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->ROOT_COLS:[Ljava/lang/String;

    .line 16
    new-array v0, v10, [Ljava/lang/String;

    aput-object v3, v0, v2

    const-string v2, "_display_name"

    aput-object v2, v0, v1

    const-string v1, "mime_type"

    aput-object v1, v0, v5

    aput-object v7, v0, v6

    const-string v1, "_size"

    aput-object v1, v0, v4

    const-string v1, "last_modified"

    aput-object v1, v0, v9

    sput-object v0, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->DOC_COLS:[Ljava/lang/String;

    .line 17
    const-string v0, "custom_(vehicles|skins)\\.txt"

    invoke-static {v0, v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->GAME_FILE:Ljava/util/regex/Pattern;

    .line 18
    const-string v0, "SGTA5[0-9]{4}(\\.bak)?"

    invoke-static {v0, v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->SAVE_FILE:Ljava/util/regex/Pattern;

    .line 19
    const-string v0, "(SGTA5[0-9]{4}(\\.bak)?|ns_(story_|test_)?dlclist\\.xml|ns_gameconfig\\.xml|ns_indonesia\\.rpf|pc_settings\\.bin|settings\\.xml)"

    invoke-static {v0, v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->USER_FILE:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/provider/DocumentsProvider;-><init>()V

    return-void
.end method

.method private add(Landroid/database/MatrixCursor;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 44
    invoke-static {p3}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->dir(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "ns"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "NS Trainer Files"

    goto :goto_0

    :cond_0
    invoke-static {p3}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v3, v1

    sget-object v1, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->DOC_COLS:[Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const/16 v0, 0x8

    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v4, "vnd.android.document/directory"

    move-object v2, p3

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {p1, p2, v1, p3}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->row(Landroid/database/MatrixCursor;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 45
    :cond_2
    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->DOC_COLS:[Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->mime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    move-object v2, p3

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {p1, p2, v1, p3}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->row(Landroid/database/MatrixCursor;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/Object;)V

    .line 46
    return-void

    .line 45
    :cond_3
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1
.end method

.method private static bad()Ljava/io/FileNotFoundException;
    .locals 2

    .line 25
    new-instance v0, Ljava/io/FileNotFoundException;

    const-string v1, "Not an exposed NS Trainer document"

    invoke-direct {v0, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static dir(Ljava/lang/String;)Z
    .locals 1

    .line 21
    const-string v0, "ns"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ns/game"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ns/userdata"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ns/userdata/save_sandbox"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private folder(Ljava/lang/String;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 28
    const-string v0, "ns/game"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "game"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    goto :goto_0

    .line 29
    :cond_0
    const-string v0, "ns/userdata"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "userdata"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    goto :goto_0

    .line 30
    :cond_1
    const-string v1, "ns/userdata/save_sandbox"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->folder(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    const-string v1, "save_sandbox"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_3

    move-object p1, v0

    .line 32
    :goto_0
    if-eqz p1, :cond_2

    return-object p1

    :cond_2
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1

    .line 30
    :cond_3
    :try_start_1
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1

    .line 31
    :cond_4
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1
.end method

.method private static mime(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".txt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "text/plain"

    goto :goto_0

    :cond_0
    const-string v0, ".xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "text/xml"

    goto :goto_0

    :cond_1
    const-string p0, "application/octet-stream"

    :goto_0
    return-object p0
.end method

.method private static name(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 23
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parent(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 22
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static permitted(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 24
    if-eqz p1, :cond_2

    const-string v0, "ns/game"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->GAME_FILE:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_2

    :goto_0
    goto :goto_1

    :cond_0
    const-string v0, "ns/userdata"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->USER_FILE:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_1
    const-string v0, "ns/userdata/save_sandbox"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->SAVE_FILE:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :goto_1
    const/4 p0, 0x1

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    return p0
.end method

.method private resolve(Ljava/lang/String;)Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 35
    if-eqz p1, :cond_2

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->dir(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->parent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 36
    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->permitted(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 37
    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->folder(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object v1

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1

    .line 36
    :cond_1
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1

    .line 35
    :cond_2
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1
.end method

.method private static row(Landroid/database/MatrixCursor;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .line 41
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    move v3, v1

    :goto_1
    array-length v4, p2

    if-ge v3, v4, :cond_1

    aget-object v4, p1, v2

    aget-object v5, p2, v3

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    aget-object v3, p3, v3

    aput-object v3, v0, v2

    goto :goto_2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public createDocument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 55
    invoke-static {p1, p3}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->permitted(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    :try_start_0
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->folder(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    :goto_0
    throw p1

    :cond_1
    :goto_1
    invoke-virtual {p3}, Ljava/io/File;->createNewFile()Z

    move-result p1

    if-eqz p1, :cond_2

    return-object p2

    :cond_2
    new-instance p1, Ljava/io/FileNotFoundException;

    const-string p2, "File already exists; open existing file to edit"

    invoke-direct {p1, p2}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/io/FileNotFoundException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_3
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1
.end method

.method public isChildDocument(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 53
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    :try_start_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->dir(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p2}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->dir(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    return v1

    :cond_1
    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->resolve(Ljava/lang/String;)Ljava/io/File;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception p1

    :cond_2
    :goto_0
    return v0
.end method

.method public onCreate()Z
    .locals 1

    .line 20
    const/4 v0, 0x1

    return v0
.end method

.method public openDocument(Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 54
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p3

    if-eqz p3, :cond_1

    const/4 p3, 0x6

    new-array p3, p3, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "r"

    aput-object v1, p3, v0

    const/4 v0, 0x1

    const-string v1, "w"

    aput-object v1, p3, v0

    const/4 v0, 0x2

    const-string v1, "wt"

    aput-object v1, p3, v0

    const/4 v0, 0x3

    const-string v1, "wa"

    aput-object v1, p3, v0

    const/4 v0, 0x4

    const-string v1, "rw"

    aput-object v1, p3, v0

    const/4 v0, 0x5

    const-string v1, "rwt"

    aput-object v1, p3, v0

    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-static {p2}, Landroid/os/ParcelFileDescriptor;->parseMode(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1

    :cond_1
    invoke-static {}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->bad()Ljava/io/FileNotFoundException;

    move-result-object p1

    throw p1
.end method

.method public queryChildDocuments(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 49
    if-nez p2, :cond_0

    sget-object p2, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->DOC_COLS:[Ljava/lang/String;

    :cond_0
    new-instance p3, Landroid/database/MatrixCursor;

    invoke-direct {p3, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 50
    const-string v0, "ns"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "ns/userdata"

    if-eqz v0, :cond_1

    const-string p1, "ns/game"

    invoke-direct {p0, p3, p2, p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->add(Landroid/database/MatrixCursor;[Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p3, p2, v1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->add(Landroid/database/MatrixCursor;[Ljava/lang/String;Ljava/lang/String;)V

    return-object p3

    .line 51
    :cond_1
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->folder(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "ns/userdata/save_sandbox"

    invoke-direct {p0, p3, p2, v1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->add(Landroid/database/MatrixCursor;[Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    sget-object v1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    invoke-static {p1, v3}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->permitted(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p3, p2, v3}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->add(Landroid/database/MatrixCursor;[Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object p3
.end method

.method public queryDocument(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 47
    if-nez p2, :cond_0

    sget-object p2, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->DOC_COLS:[Ljava/lang/String;

    :cond_0
    new-instance v0, Landroid/database/MatrixCursor;

    invoke-direct {v0, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    invoke-direct {p0, v0, p2, p1}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->add(Landroid/database/MatrixCursor;[Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public queryRoots([Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10

    .line 42
    if-nez p1, :cond_0

    sget-object p1, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->ROOT_COLS:[Ljava/lang/String;

    :cond_0
    new-instance v0, Landroid/database/MatrixCursor;

    invoke-direct {v0, p1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    sget-object v1, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->ROOT_COLS:[Ljava/lang/String;

    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v9, "*/*"

    const-string v3, "ns"

    const-string v4, "ns"

    const-string v5, "NS Trainer Files"

    const-string v6, "Editable game files and saves"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, p1, v1, v2}, Lcom/thegwchr/fuzzy/NSDocumentsProvider;->row(Landroid/database/MatrixCursor;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method
