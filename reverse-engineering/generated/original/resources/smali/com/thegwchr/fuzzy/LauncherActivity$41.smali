.class Lcom/thegwchr/fuzzy/LauncherActivity$41;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->removeDriverDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$drivers:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$41;->val$drivers:Ljava/util/List;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$41;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$41;->val$drivers:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;

    iget-object p2, p1, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->folder:Ljava/lang/String;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$41;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3900(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, ""

    const-string v2, "vulkanDriver"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$41;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3900(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$41;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v0, p1, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->folder:Ljava/lang/String;

    invoke-static {p2, v0}, Lcom/thegwchr/fuzzy/VulkanDrivers;->remove(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$41;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->DRIVER_REMOVED:[Ljava/lang/String;

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->label()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$41;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    return-void
.end method
