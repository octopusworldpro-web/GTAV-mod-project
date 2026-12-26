.class Lcom/thegwchr/fuzzy/NSAutoPed$N;
.super Ljava/lang/Object;
.source "NSAutoPed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSAutoPed;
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
            "Lcom/thegwchr/fuzzy/NSAutoPed$N;",
            ">;"
        }
    .end annotation
.end field

.field file:Ljava/nio/file/Path;

.field gfx:I

.field index:I

.field name:Ljava/lang/String;

.field off:I

.field res:Z

.field sector:J

.field size:J

.field sys:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoPed$N;->children:Ljava/util/List;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSAutoPed$N;->name:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSAutoPed$N;->file:Ljava/nio/file/Path;

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/NSAutoPed$N;->res:Z

    return-void
.end method


# virtual methods
.method add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoPed$N;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method
