.class final Lcom/thegwchr/fuzzy/NSAutoGpuReady;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private count:I

.field private handler:Landroid/os/Handler;

.field private stable:I

.field private trial:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->trial:Ljava/io/File;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->handler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->trial:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvEngineReady()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->stable:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->stable:I

    const/16 v2, 0x6

    if-lt v1, v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void

    :catch_0
    move-exception v1

    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->stable:I

    :cond_1
    iget v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->count:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->count:I

    const/16 v2, 0x3c

    if-ge v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->start()V

    :cond_2
    return-void
.end method

.method public start()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
