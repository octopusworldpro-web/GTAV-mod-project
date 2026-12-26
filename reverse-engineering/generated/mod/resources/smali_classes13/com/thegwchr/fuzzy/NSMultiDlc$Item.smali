.class final Lcom/thegwchr/fuzzy/NSMultiDlc$Item;
.super Ljava/lang/Object;
.source "NSMultiDlc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSMultiDlc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field final file:Ljava/nio/file/Path;

.field final label:Ljava/lang/String;

.field final named:Z

.field final parent:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSMultiDlc$Item;->file:Ljava/nio/file/Path;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSMultiDlc$Item;->parent:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/NSMultiDlc$Item;->label:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/thegwchr/fuzzy/NSMultiDlc$Item;->named:Z

    return-void
.end method
