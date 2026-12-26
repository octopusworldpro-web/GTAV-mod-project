.class final Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;
.super Ljava/lang/Object;
.source "NSArchiveImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSArchiveImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Budget"
.end annotation


# instance fields
.field count:I

.field n:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method add(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7
    iget-wide v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->n:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->n:J

    iget-wide v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->n:J

    const-wide v2, 0x80000000L

    cmp-long p1, v0, v2

    if-gtz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Archive expands beyond 2 GiB"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method entry()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7
    iget v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Budget;->count:I

    const/16 v1, 0x1000

    if-gt v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Too many archive entries"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
