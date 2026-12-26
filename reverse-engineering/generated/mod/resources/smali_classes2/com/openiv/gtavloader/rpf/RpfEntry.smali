.class public abstract Lcom/openiv/gtavloader/rpf/RpfEntry;
.super Ljava/lang/Object;
.source "RpfEntry.java"


# instance fields
.field protected index:I

.field protected name:Ljava/lang/String;

.field protected nameOffset:I

.field protected parent:Lcom/openiv/gtavloader/rpf/RpfDirectory;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const-string v0, ""

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getIndex()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->index:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNameOffset()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->nameOffset:I

    return v0
.end method

.method public getParent()Lcom/openiv/gtavloader/rpf/RpfDirectory;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->parent:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 4

    .line 46
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->parent:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    const-string v1, "/"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->parent:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    iget-object v0, v0, Lcom/openiv/gtavloader/rpf/RpfDirectory;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->parent:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 47
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract isDirectory()Z
.end method

.method public setIndex(I)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->index:I

    .line 33
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 16
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->name:Ljava/lang/String;

    .line 17
    return-void
.end method

.method public setNameOffset(I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->nameOffset:I

    .line 25
    return-void
.end method

.method public setParent(Lcom/openiv/gtavloader/rpf/RpfDirectory;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEntry;->parent:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 41
    return-void
.end method

.method public abstract write(Ljava/nio/ByteBuffer;)V
.end method
