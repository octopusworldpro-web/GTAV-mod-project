.class final Lcom/thegwchr/fuzzy/NSCatalogJob;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private a:Lcom/thegwchr/fuzzy/LauncherActivity;

.field private dialog:Landroid/app/ProgressDialog;

.field private gpu:Ljava/lang/String;

.field private idx:I

.field private msg:Ljava/lang/String;

.field private success:Z

.field private ui:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;ILandroid/app/ProgressDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->a:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput p2, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->idx:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->dialog:Landroid/app/ProgressDialog;

    return-void
.end method

.method static start(Lcom/thegwchr/fuzzy/LauncherActivity;I)V
    .locals 4

    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const/4 v1, -0x3

    if-ne p1, v1, :cond_0

    const-string v1, "Detecting GPU..."

    goto :goto_0

    :cond_0
    const-string v1, "Verifying and installing selected driver..."

    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    new-instance v1, Lcom/thegwchr/fuzzy/NSCatalogJob;

    invoke-direct {v1, p0, p1, v0}, Lcom/thegwchr/fuzzy/NSCatalogJob;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;ILandroid/app/ProgressDialog;)V

    new-instance v2, Ljava/lang/Thread;

    invoke-direct {v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->ui:Z

    if-nez v0, :cond_2

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/NSAutoGpu;->gpu()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->gpu:Ljava/lang/String;

    iget v1, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->idx:I

    const/4 v2, -0x3

    if-eq v1, v2, :cond_0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->group(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->allowed(II)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->a:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->ensure(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->choose(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    const-string v0, "Driver installed and selected. Start the game when ready."

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->msg:Ljava/lang/String;

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->success:Z

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Selected driver is not supported by detected GPU."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->msg:Ljava/lang/String;

    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->ui:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->a:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->a:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->success:Z

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->idx:I

    const/4 v2, -0x3

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->gpu:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->show(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_3
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->msg:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/NSCatalogJob;->success:Z

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    :cond_4
    return-void
.end method
