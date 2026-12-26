.class final Lcom/thegwchr/fuzzy/GameImport$Depot;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GameImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Depot"
.end annotation


# instance fields
.field handled:Z

.field final path:Ljava/lang/String;

.field rejected:Z

.field final sha:Ljava/lang/String;

.field final size:J

.field final target:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/lang/String;JLjava/lang/String;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->path:Ljava/lang/String;

    iput-wide p2, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->size:J

    iput-object p4, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->sha:Ljava/lang/String;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/GameImport$Depot;->target:Ljava/io/File;

    return-void
.end method
