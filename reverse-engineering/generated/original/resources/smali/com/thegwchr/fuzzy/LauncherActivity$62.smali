.class Lcom/thegwchr/fuzzy/LauncherActivity$62;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->refreshOnline()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$62;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;IZ)V
    .locals 1

    const/16 v0, 0x191

    if-ne p3, v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$62;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p4, :cond_1

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$62;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5200(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result p3

    if-nez p3, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$62;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p3, 0x1

    invoke-static {p1, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5202(Lcom/thegwchr/fuzzy/LauncherActivity;Z)Z

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$62;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5300(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_1
    if-eqz p1, :cond_2

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$62;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p3, 0x0

    invoke-static {p2, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5202(Lcom/thegwchr/fuzzy/LauncherActivity;Z)Z

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string p3, "profile"

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$62;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5400(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$62;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5500(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    :cond_2
    return-void
.end method
