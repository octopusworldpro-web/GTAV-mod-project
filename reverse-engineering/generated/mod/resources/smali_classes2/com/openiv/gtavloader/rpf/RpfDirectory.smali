.class public Lcom/openiv/gtavloader/rpf/RpfDirectory;
.super Lcom/openiv/gtavloader/rpf/RpfEntry;
.source "RpfDirectory.java"


# instance fields
.field private final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/openiv/gtavloader/rpf/RpfEntry;",
            ">;"
        }
    .end annotation
.end field

.field private entriesCount:I

.field private entriesIndex:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEntry;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->children:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addChild(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 1

    .line 35
    invoke-virtual {p1, p0}, Lcom/openiv/gtavloader/rpf/RpfEntry;->setParent(Lcom/openiv/gtavloader/rpf/RpfDirectory;)V

    .line 36
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    return-void
.end method

.method public findChild(Ljava/lang/String;)Lcom/openiv/gtavloader/rpf/RpfEntry;
    .locals 3

    .line 45
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->children:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 46
    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 47
    return-object v1

    .line 49
    :cond_0
    goto :goto_0

    .line 50
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/openiv/gtavloader/rpf/RpfEntry;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->children:Ljava/util/List;

    return-object v0
.end method

.method public getEntriesCount()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->entriesCount:I

    return v0
.end method

.method public getEntriesIndex()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->entriesIndex:I

    return v0
.end method

.method public isDirectory()Z
    .locals 1

    .line 64
    const/4 v0, 0x1

    return v0
.end method

.method public removeChild(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 41
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/openiv/gtavloader/rpf/RpfEntry;->setParent(Lcom/openiv/gtavloader/rpf/RpfDirectory;)V

    .line 42
    return-void
.end method

.method public setEntriesCount(I)V
    .locals 0

    .line 27
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->entriesCount:I

    .line 28
    return-void
.end method

.method public setEntriesIndex(I)V
    .locals 0

    .line 19
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->entriesIndex:I

    .line 20
    return-void
.end method

.method public sortChildren()V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->children:Ljava/util/List;

    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfDirectory$1;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/rpf/RpfDirectory$1;-><init>(Lcom/openiv/gtavloader/rpf/RpfDirectory;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 60
    return-void
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 70
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->nameOffset:I

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 72
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 73
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 74
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 76
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 77
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 78
    const/16 v0, 0x7f

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 80
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->entriesIndex:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 82
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->entriesCount:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 83
    return-void
.end method
