.class final Lcom/thegwchr/fuzzy/NSArchiveImport$Part;
.super Ljava/lang/Object;
.source "NSArchiveImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSArchiveImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Part"
.end annotation


# instance fields
.field crc:J

.field file:Ljava/nio/file/Path;

.field size:J


# direct methods
.method constructor <init>(Ljava/nio/file/Path;JJ)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;->file:Ljava/nio/file/Path;

    iput-wide p2, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;->crc:J

    iput-wide p4, p0, Lcom/thegwchr/fuzzy/NSArchiveImport$Part;->size:J

    return-void
.end method
