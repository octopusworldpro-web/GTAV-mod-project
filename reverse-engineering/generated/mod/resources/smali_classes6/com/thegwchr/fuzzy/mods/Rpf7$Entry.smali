.class public final Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
.super Ljava/lang/Object;
.source "Rpf7.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/mods/Rpf7;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public childCount:I

.field public childIndex:I

.field public final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;",
            ">;"
        }
    .end annotation
.end field

.field public dir:Z

.field public encFlag:I

.field public gfxFlags:I

.field public index:I

.field public name:Ljava/lang/String;

.field public offsetBlocks:J

.field public parent:Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

.field public path:Ljava/lang/String;

.field public resource:Z

.field public sizeField:J

.field public sysFlags:I

.field public uncompressed:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;->children:Ljava/util/List;

    return-void
.end method
