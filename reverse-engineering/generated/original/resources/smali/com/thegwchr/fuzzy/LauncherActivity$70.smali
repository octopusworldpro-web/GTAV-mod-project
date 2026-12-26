.class Lcom/thegwchr/fuzzy/LauncherActivity$70;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->serverDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$host:Landroid/widget/EditText;

.field final synthetic val$selfSigned:Landroid/widget/CheckBox;

.field final synthetic val$workarounds:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->val$host:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->val$selfSigned:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->val$workarounds:Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->val$host:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, ".*[\\s\"/].*"

    invoke-virtual {p1, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->BAD_HOST:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$6000(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5900(Lcom/thegwchr/fuzzy/LauncherActivity;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object p2

    iget-object p2, p2, Lcom/thegwchr/fuzzy/GwscClient;->defaultHost:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3900(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "server"

    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->val$selfSigned:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p2

    const-string v1, "selfSigned"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->val$workarounds:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p2

    const-string v1, "workarounds"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$6400(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1200(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->SERVER_CHANGED:[Ljava/lang/String;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5500(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$70;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2400(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
