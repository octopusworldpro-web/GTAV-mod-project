.class final Lcom/openiv/gtavloader/NativeDispatch;
.super Ljava/lang/Object;


# static fields
.field private static replyGeneration:I

.field private static waitingForReply:Z


# direct methods
.method static execute(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvEngineReady()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "err native engine not ready"

    return-object v0

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvOnlineLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "err offline only"

    return-object v0

    :cond_1
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvTickCount()I

    move-result v0

    sget-boolean v1, Lcom/openiv/gtavloader/NativeDispatch;->waitingForReply:Z

    if-eqz v1, :cond_2

    sget v1, Lcom/openiv/gtavloader/NativeDispatch;->replyGeneration:I

    if-ne v0, v1, :cond_2

    const-string v0, "err native command still pending"

    return-object v0

    :cond_2
    sput v0, Lcom/openiv/gtavloader/NativeDispatch;->replyGeneration:I

    const/4 v1, 0x1

    sput-boolean v1, Lcom/openiv/gtavloader/NativeDispatch;->waitingForReply:Z

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvQueue(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0xbb8

    add-long/2addr v1, v3

    :goto_0
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvTickCount()I

    move-result v3

    if-ne v3, v0, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    cmp-long v3, v3, v1

    if-ltz v3, :cond_3

    const-string v0, "err engine dispatch timeout"

    return-object v0

    :cond_3
    const-wide/16 v3, 0x14

    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    sput-boolean v0, Lcom/openiv/gtavloader/NativeDispatch;->waitingForReply:Z

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvReply()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    return-object v0

    :cond_5
    const-string v0, "err empty response"

    return-object v0
.end method

.method static nsAwaitRecovery(Ljava/lang/Object;)Z
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0xfa0

    add-long/2addr v0, v2

    :goto_0
    invoke-static {}, Lcom/openiv/gtavloader/Bridge;->access$0()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, p0, :cond_1

    invoke-static {}, Lcom/openiv/gtavloader/NativeDispatch;->nsCanRecover()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-gez v4, :cond_1

    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_0
    const/4 v4, 0x1

    return v4

    :cond_1
    const/4 v4, 0x0

    return v4
.end method

.method static nsCanRecover()Z
    .locals 2

    sget-boolean v0, Lcom/openiv/gtavloader/NativeDispatch;->waitingForReply:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvTickCount()I

    move-result v0

    sget v1, Lcom/openiv/gtavloader/NativeDispatch;->replyGeneration:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/openiv/gtavloader/NativeDispatch;->waitingForReply:Z

    :cond_1
    const/4 v0, 0x1

    return v0
.end method
