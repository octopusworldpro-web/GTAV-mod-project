.class Lcom/thegwchr/fuzzy/UpdateActivity$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity;->startDownload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/UpdateActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$11;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/thegwchr/fuzzy/UpdateActivity$11;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1700(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->ALL_DOWNLOADED:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/DownloadService;->finish(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$11;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$11$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$11$1;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity$11;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v3

    goto :goto_1

    :catch_0
    move-exception v3

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->DOWNLOAD_STOPPED:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/thegwchr/fuzzy/UpdateActivity$11;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v3, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$100(Lcom/thegwchr/fuzzy/UpdateActivity;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->ALL_DOWNLOADED:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_0
    if-nez v2, :cond_1

    move v0, v1

    :cond_1
    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/DownloadService;->finish(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$11;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$11$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$11$1;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity$11;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :goto_1
    if-eqz v2, :cond_2

    move-object v4, v2

    goto :goto_2

    :cond_2
    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->ALL_DOWNLOADED:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_2
    if-nez v2, :cond_3

    move v0, v1

    :cond_3
    invoke-static {v4, v0}, Lcom/thegwchr/fuzzy/DownloadService;->finish(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$11;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$11$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$11$1;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity$11;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw v3
.end method
