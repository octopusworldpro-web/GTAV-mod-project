.class final Lcom/thegwchr/fuzzy/GameImport$Doc;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GameImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Doc"
.end annotation


# instance fields
.field final size:J

.field final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/net/Uri;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GameImport$Doc;->uri:Landroid/net/Uri;

    iput-wide p2, p0, Lcom/thegwchr/fuzzy/GameImport$Doc;->size:J

    return-void
.end method
