.class Lcom/thegwchr/fuzzy/LauncherActivity$84;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/Achievements$Synced;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->achievementsPage()V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$84;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Landroid/util/SparseArray;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/thegwchr/fuzzy/Achievements$Unlock;",
            ">;Z)V"
        }
    .end annotation

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$84;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    invoke-static {p2, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7302(Lcom/thegwchr/fuzzy/LauncherActivity;I)I

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$84;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7400(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$84;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$84;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->ACHIEVEMENTS:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$84$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$84$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$84;)V

    invoke-static {p2, v0, p1, v1}, Lcom/thegwchr/fuzzy/AchievementsPage;->show(Landroid/app/Activity;Ljava/lang/String;Landroid/util/SparseArray;Ljava/lang/Runnable;)Landroid/app/Dialog;

    return-void
.end method
