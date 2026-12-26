.class Lcom/thegwchr/fuzzy/LauncherActivity$68;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->createAccountDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$confirm:Landroid/widget/EditText;

.field final synthetic val$dialog:Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

.field final synthetic val$email:Landroid/widget/EditText;

.field final synthetic val$nickname:Landroid/widget/EditText;

.field final synthetic val$password:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/thegwchr/fuzzy/GtaFrontend$Shown;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$password:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$confirm:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$email:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$nickname:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$dialog:Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$password:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$confirm:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->PASSWORDS_MISMATCH:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$email:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$password:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "email"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "nickname"

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$nickname:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "password"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "client"

    const-string v3, "launcher"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {}, Lcom/thegwchr/fuzzy/b;->c()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/a;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5900(Lcom/thegwchr/fuzzy/LauncherActivity;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object v0

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$68;->val$dialog:Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    invoke-direct {v2, p0, v3, p1}, Lcom/thegwchr/fuzzy/LauncherActivity$68$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$68;Lcom/thegwchr/fuzzy/GtaFrontend$Shown;Ljava/lang/String;)V

    const-string p0, "POST"

    const-string p1, "/register"

    invoke-virtual {v0, p0, p1, v1, v2}, Lcom/thegwchr/fuzzy/GwscClient;->callWithApproval(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;)V

    :catch_0
    return-void
.end method
