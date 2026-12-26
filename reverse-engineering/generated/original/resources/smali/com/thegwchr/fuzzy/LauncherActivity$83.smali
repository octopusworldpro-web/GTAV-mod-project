.class Lcom/thegwchr/fuzzy/LauncherActivity$83;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/Achievements$Synced;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->refreshAchievements()V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$83;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Landroid/util/SparseArray;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/thegwchr/fuzzy/Achievements$Unlock;",
            ">;Z)V"
        }
    .end annotation

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$83;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7302(Lcom/thegwchr/fuzzy/LauncherActivity;I)I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$83;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7400(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
