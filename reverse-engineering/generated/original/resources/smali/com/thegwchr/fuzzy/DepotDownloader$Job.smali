.class final Lcom/thegwchr/fuzzy/DepotDownloader$Job;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/DepotDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Job"
.end annotation


# instance fields
.field final chunk:I

.field final target:Lcom/thegwchr/fuzzy/DepotDownloader$Target;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/DepotDownloader$Target;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->target:Lcom/thegwchr/fuzzy/DepotDownloader$Target;

    iput p2, p0, Lcom/thegwchr/fuzzy/DepotDownloader$Job;->chunk:I

    return-void
.end method
