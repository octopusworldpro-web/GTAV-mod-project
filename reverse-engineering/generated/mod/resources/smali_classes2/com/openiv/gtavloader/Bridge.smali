.class public final Lcom/openiv/gtavloader/Bridge;
.super Ljava/lang/Object;
.source "Bridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/openiv/gtavloader/Bridge$Callback;,
        Lcom/openiv/gtavloader/Bridge$Command;
    }
.end annotation


# static fields
.field private static final BUSY:Ljava/lang/String; = "err trainer busy"

.field private static final COMMANDS:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static final CONNECT_TIMEOUT_MS:I = 0x258

.field private static final EXPIRED:Ljava/lang/String; = "err command expired before sending"

.field private static final MAX_QUEUE_AGE_MS:I = 0x7d0

.field private static volatile MAX_WAITING_COMMANDS:I = 0x2

.field private static final PAUSED:Ljava/lang/String; = "err game paused"

.field public static final POOL:Ljava/util/concurrent/ExecutorService;

.field public static final PORT:I = 0x6987

.field private static final REPLY_TIMEOUT_MS:I = 0x1194

.field private static volatile gameSession:Ljava/lang/Object;

.field private static volatile nsRecovering:Z


# direct methods
.method public static synthetic $r8$lambda$eXPGXOOpY3pm0dA6boxOR3rNewQ(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    invoke-static {p0}, Lcom/openiv/gtavloader/Bridge;->newWorker(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/openiv/gtavloader/Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/openiv/gtavloader/Bridge$$ExternalSyntheticLambda0;-><init>()V

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/openiv/gtavloader/Bridge;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x2

    invoke-direct {v7, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/openiv/gtavloader/Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v8}, Lcom/openiv/gtavloader/Bridge$$ExternalSyntheticLambda0;-><init>()V

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/openiv/gtavloader/Bridge;->COMMANDS:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v0, 0x0

    sput v0, Lcom/openiv/gtavloader/Bridge;->MAX_WAITING_COMMANDS:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Ljava/lang/Object;
    .locals 1

    .line 38
    sget-object v0, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/openiv/gtavloader/Bridge;->MAX_WAITING_COMMANDS:I

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/Bridge;->reply(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/String;)V

    return-void
.end method

.method static isQueueFailure(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "err trainer recovering"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 79
    const-string v0, "err trainer busy"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "err command expired before sending"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "err game paused"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static newWorker(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 83
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ns-bridge"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 84
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 85
    return-object v0
.end method

.method public static nsR2Idle()Z
    .locals 1

    sget-boolean v0, Lcom/openiv/gtavloader/Bridge;->nsRecovering:Z

    if-nez v0, :cond_0

    sget v0, Lcom/openiv/gtavloader/Bridge;->MAX_WAITING_COMMANDS:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static nsRecover(Lcom/openiv/gtavloader/Bridge$Callback;)Z
    .locals 4

    sget-object v0, Lcom/openiv/gtavloader/Bridge;->COMMANDS:Ljava/util/concurrent/ThreadPoolExecutor;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/openiv/gtavloader/Bridge;->nsRecovering:Z

    if-nez v1, :cond_0

    sget-object v1, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    sput-boolean v2, Lcom/openiv/gtavloader/Bridge;->nsRecovering:Z

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    new-instance v3, Lcom/openiv/gtavloader/NSRecoveryWorker;

    invoke-direct {v3, p0, v2}, Lcom/openiv/gtavloader/NSRecoveryWorker;-><init>(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v2

    sput-object v1, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    const/4 v2, 0x0

    sput-boolean v2, Lcom/openiv/gtavloader/Bridge;->nsRecovering:Z

    :cond_0
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :catchall_0
    move-exception v1

    const/4 v2, 0x0

    sput-boolean v2, Lcom/openiv/gtavloader/Bridge;->nsRecovering:Z

    monitor-exit v0

    throw v1
.end method

.method static nsRecoveryCancelled(Lcom/openiv/gtavloader/Bridge$Callback;)V
    .locals 2

    const/4 v0, 0x0

    sput-boolean v0, Lcom/openiv/gtavloader/Bridge;->nsRecovering:Z

    const-string v1, "err game paused"

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/Bridge;->reply(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/String;)V

    return-void
.end method

.method static nsRecoveryRun(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/Object;)V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    if-ne v0, p1, :cond_0

    invoke-static {p1}, Lcom/openiv/gtavloader/Bridge$Command;->nsProbe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    if-ne v1, p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "err game paused"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v0, "err recovery connection failed"

    :goto_0
    const/4 v1, 0x0

    sput v1, Lcom/openiv/gtavloader/Bridge;->MAX_WAITING_COMMANDS:I

    sput-boolean v1, Lcom/openiv/gtavloader/Bridge;->nsRecovering:Z

    invoke-static {p0, v0}, Lcom/openiv/gtavloader/Bridge;->reply(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/String;)V

    return-void
.end method

.method private static reply(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/String;)V
    .locals 0

    .line 89
    if-eqz p0, :cond_0

    .line 90
    invoke-interface {p0, p1}, Lcom/openiv/gtavloader/Bridge$Callback;->onResult(Ljava/lang/String;)V

    .line 92
    :cond_0
    return-void
.end method

.method public static send(Ljava/lang/String;Lcom/openiv/gtavloader/Bridge$Callback;)V
    .locals 3

    const-string v0, "err game paused"

    sget-object v1, Lcom/openiv/gtavloader/Bridge;->COMMANDS:Ljava/util/concurrent/ThreadPoolExecutor;

    monitor-enter v1

    :try_start_0
    sget-boolean v2, Lcom/openiv/gtavloader/Bridge;->nsRecovering:Z

    if-nez v2, :cond_0

    sget-object v2, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    if-eqz v2, :cond_2

    sget v2, Lcom/openiv/gtavloader/Bridge;->MAX_WAITING_COMMANDS:I

    if-nez v2, :cond_1

    const/4 v2, 0x1

    sput v2, Lcom/openiv/gtavloader/Bridge;->MAX_WAITING_COMMANDS:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v0, Lcom/openiv/gtavloader/Bridge$Command;

    sget-object v2, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    invoke-direct {v0, p0, p1, v2}, Lcom/openiv/gtavloader/Bridge$Command;-><init>(Ljava/lang/String;Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    return-void

    :catch_0
    move-exception v2

    const/4 v2, 0x0

    sput v2, Lcom/openiv/gtavloader/Bridge;->MAX_WAITING_COMMANDS:I

    goto :goto_0

    :cond_0
    const-string v0, "err trainer recovering"

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "err trainer busy"

    :cond_2
    :goto_1
    monitor-exit v1

    invoke-static {p1, v0}, Lcom/openiv/gtavloader/Bridge;->reply(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    const/4 v2, 0x0

    sput v2, Lcom/openiv/gtavloader/Bridge;->MAX_WAITING_COMMANDS:I

    monitor-exit v1

    throw p0

    :catchall_1
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method static setGameVisible(Z)V
    .locals 2

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 48
    sget-object v1, Lcom/openiv/gtavloader/Bridge;->COMMANDS:Ljava/util/concurrent/ThreadPoolExecutor;

    monitor-enter v1

    .line 49
    if-eqz p0, :cond_1

    .line 50
    :try_start_0
    sget-object p0, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    if-nez p0, :cond_0

    .line 51
    new-instance p0, Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sput-object p0, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    .line 53
    :cond_0
    monitor-exit v1

    return-void

    .line 55
    :cond_1
    const/4 p0, 0x0

    sput-object p0, Lcom/openiv/gtavloader/Bridge;->gameSession:Ljava/lang/Object;

    .line 56
    invoke-virtual {v1}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/concurrent/BlockingQueue;->drainTo(Ljava/util/Collection;)I

    .line 48
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    .line 61
    return-void

    .line 58
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    instance-of v1, v0, Lcom/openiv/gtavloader/NSRecoveryWorker;

    if-eqz v1, :cond_3

    check-cast v0, Lcom/openiv/gtavloader/NSRecoveryWorker;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/NSRecoveryWorker;->cancel()V

    goto :goto_0

    .line 59
    :cond_3
    check-cast v0, Lcom/openiv/gtavloader/Bridge$Command;

    invoke-static {v0}, Lcom/openiv/gtavloader/Bridge$Command;->access$0(Lcom/openiv/gtavloader/Bridge$Command;)Lcom/openiv/gtavloader/Bridge$Callback;

    move-result-object v0

    const-string v1, "err game paused"

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/Bridge;->access$1(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/String;)V

    goto :goto_0

    .line 48
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static startForeground(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 37
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 38
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt p1, v1, :cond_0

    .line 39
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 43
    :goto_0
    return-void
.end method
