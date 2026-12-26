.class Lcom/thegwchr/fuzzy/LauncherActivity$65;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->signIn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$email:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->val$email:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;IZ)V
    .locals 2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$6200(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/Button;

    move-result-object p3

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$6200(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/Button;

    move-result-object p3

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    if-eqz p4, :cond_0

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5300(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->val$email:Ljava/lang/String;

    invoke-static {p2, p1, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5400(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$6300(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5500(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$65;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2400(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
