.class Lcom/thegwchr/fuzzy/LauncherActivity$98;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->requestGameLaunch(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$online:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;)V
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

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->val$online:Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->val$host:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$8502(Lcom/thegwchr/fuzzy/LauncherActivity;Z)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, ""

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "ticket"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string p1, "[A-Za-z0-9_-]{43}"

    invoke-virtual {v0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    const/16 p1, 0x191

    if-ne p3, p1, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    :cond_2
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN_FIRST:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    iget-boolean p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->val$online:Z

    if-eqz p1, :cond_4

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_4
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$8600(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/thegwchr/fuzzy/b;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " -rosHost="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->val$host:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$8700(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result p2

    if-eqz p2, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -rlsslnocert"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_6
    iget-boolean p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->val$online:Z

    if-eqz p2, :cond_7

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -StraightIntoFreemode"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_7
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$98;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$8800(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, v1, p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$8900(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
