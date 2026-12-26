.class final Lcom/thegwchr/fuzzy/DepotDownloader$Item;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/DepotDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final file:Ljava/io/File;

.field final relative:Ljava/lang/String;

.field final sha256:Ljava/lang/String;

.field final size:J

.field final url:Ljava/net/URL;


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;Ljava/net/URL;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->file:Ljava/io/File;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->relative:Ljava/lang/String;

    iput-wide p3, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->size:J

    iput-object p5, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->sha256:Ljava/lang/String;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Item;->url:Ljava/net/URL;

    return-void
.end method
