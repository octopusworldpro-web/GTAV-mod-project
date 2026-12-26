.class Lcom/thegwchr/fuzzy/GwscClient$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GwscClient;->callWithApproval(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GwscClient;

.field final synthetic val$body:Lorg/json/JSONObject;

.field final synthetic val$callback:Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$method:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$selfSigned:Z

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$host:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$path:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$selfSigned:Z

    iput-object p5, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$method:Ljava/lang/String;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$token:Ljava/lang/String;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$body:Lorg/json/JSONObject;

    iput-object p8, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$callback:Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->this$0:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, "application/json"

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$host:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_8

    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$host:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/gwsc/api"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$path:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$selfSigned:Z

    if-eqz v4, :cond_0

    instance-of v4, v3, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/GwscClient;->access$000(Ljavax/net/ssl/HttpsURLConnection;)V

    goto :goto_0

    :catch_0
    move-exception v0

    move v4, v2

    goto/16 :goto_7

    :catch_1
    move v4, v2

    goto/16 :goto_9

    :cond_0
    :goto_0
    const/16 v4, 0x1388

    invoke-virtual {v3, v4}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x2710

    invoke-virtual {v3, v4}, Ljava/net/URLConnection;->setReadTimeout(I)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$method:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v4, "Accept"

    invoke-virtual {v3, v4, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$token:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "Authorization"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bearer "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$token:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v4, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$body:Lorg/json/JSONObject;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->setDoOutput(Z)V

    const-string v5, "Content-Type"

    invoke-virtual {v3, v5, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    array-length v0, v4

    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    invoke-virtual {v3}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v5, v4}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v3, v0

    if-eqz v5, :cond_2

    :try_start_3
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v3

    :cond_3
    :goto_2
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const/16 v0, 0x190

    if-lt v4, v0, :cond_4

    :try_start_5
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    goto :goto_3

    :catch_2
    move-exception v0

    goto :goto_7

    :cond_4
    invoke-virtual {v3}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    :goto_3
    if-nez v3, :cond_5

    const-string v3, ""

    goto :goto_4

    :cond_5
    invoke-static {v3}, Lcom/thegwchr/fuzzy/GwscClient;->access$100(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    :goto_4
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    goto :goto_5

    :cond_6
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v3, v5

    :goto_5
    if-lt v4, v0, :cond_7

    const-string v0, "error"

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->SERVER_ANSWERED:[Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "approvalRequired"

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_6

    :cond_7
    move-object v0, v1

    move-object v1, v3

    :goto_6
    move-object v9, v0

    move-object v8, v1

    move v11, v2

    move v10, v4

    goto :goto_a

    :cond_8
    :try_start_6
    new-instance v0, Ljava/io/IOException;

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->NO_SERVER_SET:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :goto_7
    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->CANT_REACH:[Ljava/lang/String;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$host:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->THE_SERVER:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_8

    :cond_9
    iget-object v5, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$host:Ljava/lang/String;

    :goto_8
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :catch_3
    :goto_9
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->NOT_GWSC:[Ljava/lang/String;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$host:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :goto_a
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->this$0:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GwscClient;->access$200(Lcom/thegwchr/fuzzy/GwscClient;)Landroid/os/Handler;

    move-result-object v0

    new-instance v5, Lcom/thegwchr/fuzzy/GwscClient$2$1;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/GwscClient$2;->val$callback:Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;

    move-object v6, p0

    invoke-direct/range {v5 .. v11}, Lcom/thegwchr/fuzzy/GwscClient$2$1;-><init>(Lcom/thegwchr/fuzzy/GwscClient$2;Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;Lorg/json/JSONObject;Ljava/lang/String;IZ)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
