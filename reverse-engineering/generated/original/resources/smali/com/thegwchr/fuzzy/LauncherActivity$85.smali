.class Lcom/thegwchr/fuzzy/LauncherActivity$85;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->friendAchievements(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$nickname:Ljava/lang/String;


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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$85;->val$nickname:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$85;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$85;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$85;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-eqz p2, :cond_1

    return-void

    :cond_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$85;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$85;->val$nickname:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  \u2022  "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->ACHIEVEMENTS:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Achievements;->parse(Lorg/json/JSONObject;)Landroid/util/SparseArray;

    move-result-object p1

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherActivity$85$1;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$85$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$85;)V

    invoke-static {p2, p3, p1, v0}, Lcom/thegwchr/fuzzy/AchievementsPage;->show(Landroid/app/Activity;Ljava/lang/String;Landroid/util/SparseArray;Ljava/lang/Runnable;)Landroid/app/Dialog;

    return-void
.end method
