.class Lcom/thegwchr/fuzzy/LauncherMusic$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherMusic;->stop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$100()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->release()V

    :cond_0
    return-void
.end method
