.class final Lcom/thegwchr/fuzzy/NSAutoGpuJob;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private activity:Lcom/thegwchr/fuzzy/LauncherActivity;

.field private arg1:Ljava/lang/String;

.field private arg2:Ljava/lang/String;

.field private dialog:Landroid/app/ProgressDialog;

.field private message:Ljava/lang/String;

.field private mode:Z

.field private success:Z

.field private ui:Z


# direct methods
.method private constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;Ljava/lang/String;Landroid/app/ProgressDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->mode:Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->arg1:Ljava/lang/String;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->arg2:Ljava/lang/String;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->dialog:Landroid/app/ProgressDialog;

    return-void
.end method

.method static make(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;Ljava/lang/String;Landroid/app/ProgressDialog;)Lcom/thegwchr/fuzzy/NSAutoGpuJob;
    .locals 6

    new-instance v0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/NSAutoGpuJob;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;Ljava/lang/String;Landroid/app/ProgressDialog;)V

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->ui:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->install(Landroid/content/Context;)Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->success:Z

    const-string v0, "Automatic Turnip driver installed. Starting game..."

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->message:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->message:Ljava/lang/String;

    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->ui:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/NSAutoGpu;->done()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->message:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->success:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->mode:Z

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->arg1:Ljava/lang/String;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSAutoGpuJob;->arg2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsResumeAutoLaunch(ZLjava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
