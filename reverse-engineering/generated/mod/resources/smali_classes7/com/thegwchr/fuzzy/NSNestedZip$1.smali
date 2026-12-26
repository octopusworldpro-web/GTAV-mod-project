.class Lcom/thegwchr/fuzzy/NSNestedZip$1;
.super Ljava/io/FilterInputStream;
.source "NSNestedZip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/NSNestedZip;->getNextEntry()Ljava/util/zip/ZipEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/NSNestedZip;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/NSNestedZip;Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSNestedZip$1;->this$0:Lcom/thegwchr/fuzzy/NSNestedZip;

    invoke-direct {p0, p2}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .line 47
    return-void
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip$1;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSNestedZip$1;->this$0:Lcom/thegwchr/fuzzy/NSNestedZip;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSNestedZip;->access$000(Lcom/thegwchr/fuzzy/NSNestedZip;I)V

    :cond_0
    return v0
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSNestedZip$1;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSNestedZip$1;->this$0:Lcom/thegwchr/fuzzy/NSNestedZip;

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/NSNestedZip;->access$000(Lcom/thegwchr/fuzzy/NSNestedZip;I)V

    return p1
.end method
