.class Lcom/thegwchr/fuzzy/NSPackMaker$N;
.super Ljava/lang/Object;
.source "NSPackMaker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSPackMaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "N"
.end annotation


# instance fields
.field children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/NSPackMaker$N;",
            ">;"
        }
    .end annotation
.end field

.field file:Ljava/nio/file/Path;

.field gfx:I

.field index:I

.field name:Ljava/lang/String;

.field nameOffset:I

.field resource:Z

.field sector:J

.field size:J

.field sys:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->children:Ljava/util/List;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->file:Ljava/nio/file/Path;

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->resource:Z

    return-void
.end method


# virtual methods
.method add(Lcom/thegwchr/fuzzy/NSPackMaker$N;)Lcom/thegwchr/fuzzy/NSPackMaker$N;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSPackMaker$N;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method
