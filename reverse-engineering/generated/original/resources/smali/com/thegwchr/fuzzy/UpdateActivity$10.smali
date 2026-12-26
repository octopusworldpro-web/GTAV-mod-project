.class Lcom/thegwchr/fuzzy/UpdateActivity$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

.field final synthetic val$tree:Landroid/net/Uri;

.field final synthetic val$zip:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity;ZLandroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->val$zip:Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->val$tree:Landroid/net/Uri;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1200(Lcom/thegwchr/fuzzy/UpdateActivity;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot create "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    goto :goto_2

    :cond_1
    :goto_0
    new-instance v7, Lcom/thegwchr/fuzzy/UpdateActivity$10$1;

    invoke-direct {v7, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$10$1;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity$10;)V

    new-instance v6, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-direct {v6, v1}, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;-><init>(Landroid/content/Context;)V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->val$zip:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "files"

    if-eqz v1, :cond_2

    move-object v1, v2

    :try_start_1
    iget-object v2, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->val$tree:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static/range {v2 .. v7}, Lcom/thegwchr/fuzzy/GameImport;->fromZip(Landroid/content/Context;Landroid/net/Uri;Lorg/json/JSONArray;Ljava/io/File;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Progress;)Lcom/thegwchr/fuzzy/GameImport$Result;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v1, v2

    iget-object v2, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->val$tree:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static/range {v2 .. v7}, Lcom/thegwchr/fuzzy/GameImport;->fromFolder(Landroid/content/Context;Landroid/net/Uri;Lorg/json/JSONArray;Ljava/io/File;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;Lcom/thegwchr/fuzzy/GameImport$Progress;)Lcom/thegwchr/fuzzy/GameImport$Result;

    move-result-object v0

    :goto_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/DepotState;->ready(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1002(Lcom/thegwchr/fuzzy/UpdateActivity;Z)Z

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->IMPORT_DONE:[Ljava/lang/String;

    iget v2, v0, Lcom/thegwchr/fuzzy/GameImport$Result;->imported:I

    iget v3, v0, Lcom/thegwchr/fuzzy/GameImport$Result;->alreadyThere:I

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, v0, Lcom/thegwchr/fuzzy/GameImport$Result;->missing:I

    iget v0, v0, Lcom/thegwchr/fuzzy/GameImport$Result;->rejected:I

    add-int/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->DOWNLOAD_STOPPED:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    iget-object v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$100(Lcom/thegwchr/fuzzy/UpdateActivity;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity$10;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
