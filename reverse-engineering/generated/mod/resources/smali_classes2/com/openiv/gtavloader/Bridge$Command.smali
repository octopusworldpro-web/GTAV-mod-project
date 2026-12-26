.class final Lcom/openiv/gtavloader/Bridge$Command;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/openiv/gtavloader/Bridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Command"
.end annotation


# static fields
.field private static transport:I


# instance fields
.field private final callback:Lcom/openiv/gtavloader/Bridge$Callback;

.field private final queuedAt:J

.field private final session:Ljava/lang/Object;

.field private final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/Object;)V
    .locals 2

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/openiv/gtavloader/Bridge$Command;->queuedAt:J

    .line 101
    iput-object p1, p0, Lcom/openiv/gtavloader/Bridge$Command;->text:Ljava/lang/String;

    .line 102
    iput-object p2, p0, Lcom/openiv/gtavloader/Bridge$Command;->callback:Lcom/openiv/gtavloader/Bridge$Callback;

    .line 103
    iput-object p3, p0, Lcom/openiv/gtavloader/Bridge$Command;->session:Ljava/lang/Object;

    .line 104
    return-void
.end method

.method static synthetic access$0(Lcom/openiv/gtavloader/Bridge$Command;)Lcom/openiv/gtavloader/Bridge$Callback;
    .locals 0

    .line 96
    iget-object p0, p0, Lcom/openiv/gtavloader/Bridge$Command;->callback:Lcom/openiv/gtavloader/Bridge$Callback;

    return-object p0
.end method

.method private cancellationReason()Ljava/lang/String;
    .locals 4

    .line 122
    invoke-static {}, Lcom/openiv/gtavloader/Bridge;->access$0()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/Bridge$Command;->session:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    .line 123
    const-string v0, "err game paused"

    return-object v0

    .line 125
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/openiv/gtavloader/Bridge$Command;->queuedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 126
    const-string v0, "err command expired before sending"

    return-object v0

    .line 128
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private exchange()Ljava/lang/String;
    .locals 2

    invoke-direct {p0}, Lcom/openiv/gtavloader/Bridge$Command;->cancellationReason()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    nop

    nop

    nop

    nop

    const/4 v0, 0x2

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->shvEngineReady()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1
    :try_end_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :cond_1
    :goto_0
    sput v0, Lcom/openiv/gtavloader/Bridge$Command;->transport:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    invoke-direct {p0}, Lcom/openiv/gtavloader/Bridge$Command;->exchangeNative()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    invoke-direct {p0}, Lcom/openiv/gtavloader/Bridge$Command;->exchangeSocket()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private exchangeNative()Ljava/lang/String;
    .locals 2

    invoke-direct {p0}, Lcom/openiv/gtavloader/Bridge$Command;->cancellationReason()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    :try_start_0
    iget-object v1, p0, Lcom/openiv/gtavloader/Bridge$Command;->text:Ljava/lang/String;

    invoke-static {v1}, Lcom/openiv/gtavloader/NativeDispatch;->execute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    :catch_0
    move-exception v0

    const-string v0, "err native trainer unavailable"

    return-object v0
.end method

.method private exchangeSocket()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 133
    :try_start_1
    new-instance v2, Ljava/net/InetSocketAddress;

    const-string v3, "127.0.0.1"

    const/16 v4, 0x6987

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v3, 0x258

    invoke-virtual {v1, v2, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 134
    invoke-direct {p0}, Lcom/openiv/gtavloader/Bridge$Command;->cancellationReason()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 135
    if-eqz v2, :cond_0

    .line 136
    nop

    .line 146
    :try_start_2
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 136
    return-object v2

    .line 138
    :cond_0
    const/16 v2, 0x1194

    :try_start_3
    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 139
    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 140
    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/openiv/gtavloader/Bridge$Command;->text:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write([B)V

    .line 141
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 142
    new-instance v2, Ljava/io/BufferedReader;

    .line 143
    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 142
    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 144
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 145
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    const-string v2, "err empty response"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 146
    :cond_2
    :try_start_4
    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    .line 145
    return-object v2

    :catchall_0
    move-exception v0

    .line 146
    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v1

    if-eqz v0, :cond_3

    if-eq v0, v1, :cond_4

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_3
    move-object v0, v1

    :cond_4
    :goto_0
    throw v0
.end method

.method static nsProbe(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    const/4 v3, 0x2

    :cond_0
    invoke-static {p0}, Lcom/openiv/gtavloader/NativeDispatch;->nsAwaitRecovery(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    sput v0, Lcom/openiv/gtavloader/Bridge$Command;->transport:I

    new-instance v1, Lcom/openiv/gtavloader/Bridge$Command;

    const-string v2, "player"

    invoke-direct {v1, v2, v0, p0}, Lcom/openiv/gtavloader/Bridge$Command;-><init>(Ljava/lang/String;Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/Object;)V

    invoke-direct {v1}, Lcom/openiv/gtavloader/Bridge$Command;->exchange()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ok"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "id="

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v0, "err unexpected recovery response"

    :cond_1
    add-int/lit8 v3, v3, -0x1

    if-lez v3, :cond_2

    const-string v1, "err engine dispatch timeout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "err native command still pending"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "err empty response"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "err unexpected recovery response"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    :cond_2
    return-object v0

    :cond_3
    invoke-static {}, Lcom/openiv/gtavloader/Bridge;->access$0()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_4

    const-string v0, "err native still pending; restart game if it persists"

    return-object v0

    :cond_4
    const-string v0, "err game paused"

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    :goto_0
    :try_start_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/Bridge$Command;->exchange()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fcm0"

    iget-object v2, p0, Lcom/openiv/gtavloader/Bridge$Command;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "err freecam retry"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "err native command still pending"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const-wide/16 v1, 0xfa

    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    nop
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_1

    :catchall_0
    move-exception v0

    const-string v0, "err trainer connection failed"

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v0, "err trainer connection timeout"

    :goto_1
    iget-object v1, p0, Lcom/openiv/gtavloader/Bridge$Command;->callback:Lcom/openiv/gtavloader/Bridge$Callback;

    invoke-static {}, Lcom/openiv/gtavloader/Bridge;->access$0()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/openiv/gtavloader/Bridge$Command;->session:Ljava/lang/Object;

    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    const-string v0, "err game paused"

    :goto_2
    invoke-static {v1, v0}, Lcom/openiv/gtavloader/Bridge;->access$1(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/String;)V

    return-void
.end method
