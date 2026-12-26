.class final Lcom/thegwchr/fuzzy/NSArchiveImport$Group;
.super Ljava/lang/Object;
.source "NSArchiveImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSArchiveImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Group"
.end annotation


# instance fields
.field model:Ljava/lang/String;

.field parts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/NSArchiveImport$Part;",
            ">;"
        }
    .end annotation
.end field

.field path:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->path:Ljava/lang/String;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->model:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method complete()Z
    .locals 6

    .line 17
    sget-object v0, Lcom/thegwchr/fuzzy/NSArchiveImport;->EXT:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Group;->parts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method
