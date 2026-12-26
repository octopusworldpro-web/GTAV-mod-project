.class public final Lcom/thegwchr/fuzzy/NSAutoPause;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static handler:Landroid/os/Handler;

.field private static task:Lcom/thegwchr/fuzzy/NSAutoPause;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/thegwchr/fuzzy/NSAutoPause;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/thegwchr/fuzzy/NSAutoPause;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/NSAutoPause;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/NSAutoPause;->task:Lcom/thegwchr/fuzzy/NSAutoPause;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancel()V
    .locals 2

    sget-object v0, Lcom/thegwchr/fuzzy/NSAutoPause;->handler:Landroid/os/Handler;

    sget-object v1, Lcom/thegwchr/fuzzy/NSAutoPause;->task:Lcom/thegwchr/fuzzy/NSAutoPause;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static start()V
    .locals 4

    invoke-static {}, Lcom/thegwchr/fuzzy/NSAutoPause;->cancel()V

    sget-object v0, Lcom/thegwchr/fuzzy/NSAutoPause;->handler:Landroid/os/Handler;

    sget-object v1, Lcom/thegwchr/fuzzy/NSAutoPause;->task:Lcom/thegwchr/fuzzy/NSAutoPause;

    const-wide/32 v2, 0xc350

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method
