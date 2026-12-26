.class final Lcom/thegwchr/fuzzy/CrashReport$Found;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/CrashReport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Found"
.end annotation


# instance fields
.field final file:Ljava/io/File;

.field final reason:I

.field final shared:Landroid/net/Uri;

.field final sharedName:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/io/File;Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/thegwchr/fuzzy/CrashReport$Found;->reason:I

    iput-object p2, p0, Lcom/thegwchr/fuzzy/CrashReport$Found;->file:Ljava/io/File;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/CrashReport$Found;->shared:Landroid/net/Uri;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/CrashReport$Found;->sharedName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method lowMemory()Z
    .locals 1

    iget p0, p0, Lcom/thegwchr/fuzzy/CrashReport$Found;->reason:I

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
