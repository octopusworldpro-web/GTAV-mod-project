.class Lcom/thegwchr/fuzzy/LauncherActivity$68$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity$68;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/LauncherActivity$68;

.field final synthetic val$dialog:Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

.field final synthetic val$mail:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity$68;Lcom/thegwchr/fuzzy/GtaFrontend$Shown;Ljava/lang/String;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->val$dialog:Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->val$mail:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$68;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;IZ)V
    .locals 0

    if-nez p1, :cond_1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->val$dialog:Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;->dismiss()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$68;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5300(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$68;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->val$dialog:Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    invoke-virtual {p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;->dismiss()V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$68;

    iget-object p2, p2, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->val$mail:Ljava/lang/String;

    invoke-static {p2, p1, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5400(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$68;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5500(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$68;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2400(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$68;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->WELCOME:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3900(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string p3, "nickname"

    const-string p4, ""

    invoke-interface {p2, p3, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
