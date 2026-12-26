.class Lcom/thegwchr/fuzzy/Avatars$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/Avatars;->load(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;

.field final synthetic val$round:Z

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$view:Landroid/view/View;

    iput-boolean p4, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$round:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/thegwchr/fuzzy/GwscClient;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    const/16 v2, 0x1388

    invoke-virtual {v0, v2}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x2710

    invoke-virtual {v0, v2}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_1
    :goto_1
    move-object v6, v1

    if-nez v6, :cond_2

    return-void

    :cond_2
    invoke-static {}, Lcom/thegwchr/fuzzy/Avatars;->access$000()Landroid/util/LruCache;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$url:Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/thegwchr/fuzzy/Avatars;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/thegwchr/fuzzy/Avatars$2$1;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$url:Ljava/lang/String;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$view:Landroid/view/View;

    iget-boolean v7, p0, Lcom/thegwchr/fuzzy/Avatars$2;->val$round:Z

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/thegwchr/fuzzy/Avatars$2$1;-><init>(Lcom/thegwchr/fuzzy/Avatars$2;Ljava/lang/String;Landroid/view/View;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
