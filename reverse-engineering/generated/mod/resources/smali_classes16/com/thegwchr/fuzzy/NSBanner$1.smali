.class Lcom/thegwchr/fuzzy/NSBanner$1;
.super Ljava/lang/Object;
.source "NSBanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$duration:I

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;ILandroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$message:Ljava/lang/String;

    iput p3, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$duration:I

    iput-object p4, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 64
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$message:Ljava/lang/String;

    iget v2, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$duration:I

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/NSBanner;->access$200(Landroid/app/Activity;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$message:Ljava/lang/String;

    iget v2, p0, Lcom/thegwchr/fuzzy/NSBanner$1;->val$duration:I

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/NSBanner;->access$300(Landroid/content/Context;Ljava/lang/String;I)V

    .line 65
    :goto_0
    return-void

    .line 63
    :cond_1
    :goto_1
    return-void
.end method
