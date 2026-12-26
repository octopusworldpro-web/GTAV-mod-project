.class Lcom/thegwchr/fuzzy/LauncherActivity$22;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->startChecks()V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$22;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 0

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$22;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    if-eqz p1, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    invoke-static {p2, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2302(Lcom/thegwchr/fuzzy/LauncherActivity;I)I

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$22;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1500(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$22;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1200(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$22;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2400(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    :cond_1
    return-void
.end method
