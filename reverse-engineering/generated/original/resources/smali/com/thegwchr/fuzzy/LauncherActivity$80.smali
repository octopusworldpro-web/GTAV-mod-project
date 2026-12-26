.class Lcom/thegwchr/fuzzy/LauncherActivity$80;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->confirmSignOutEverywhere()V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$80;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$80;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5900(Lcom/thegwchr/fuzzy/LauncherActivity;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object p1

    new-instance p2, Lcom/thegwchr/fuzzy/LauncherActivity$80$1;

    invoke-direct {p2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$80$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$80;)V

    const-string v0, "POST"

    const-string v1, "/logout-all"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2, p2}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$80;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method
