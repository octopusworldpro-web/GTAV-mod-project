.class Lcom/thegwchr/fuzzy/LauncherActivity$42;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42;->val$uri:Landroid/net/Uri;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/VulkanDrivers;->importPack(Landroid/content/Context;Landroid/net/Uri;)Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3900(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "vulkanDriver"

    iget-object v3, v0, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->folder:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->DRIVER_IMPORTED:[Ljava/lang/String;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->label()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->DRIVER_IMPORT_FAILED:[Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$42;Ljava/lang/String;Z)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
