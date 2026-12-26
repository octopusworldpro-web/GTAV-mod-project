.class Lcom/thegwchr/fuzzy/LauncherActivity$78$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity$78;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/LauncherActivity$78;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity$78;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$78;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    const/16 v0, 0x191

    if-ne p3, v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$78;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$78;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string p3, "profile"

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$78;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/LauncherActivity$78;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5400(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$78;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/LauncherActivity$78;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5500(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$78;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$78;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->NICKNAME_SAVED:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
