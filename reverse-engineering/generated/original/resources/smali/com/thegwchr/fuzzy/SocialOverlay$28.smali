.class Lcom/thegwchr/fuzzy/SocialOverlay$28;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/Achievements$Synced;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->buildAchievements()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$left:Landroid/widget/LinearLayout;

.field final synthetic val$list:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->val$left:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->val$list:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Landroid/util/SparseArray;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/thegwchr/fuzzy/Achievements$Unlock;",
            ">;Z)V"
        }
    .end annotation

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object p2

    invoke-static {p2}, Lcom/thegwchr/fuzzy/Achievements;->count(Landroid/content/Context;)I

    move-result p2

    const/16 v0, 0x4d

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, -0x173fb6

    const/4 v3, 0x1

    const/16 v4, 0x22

    invoke-static {v0, v1, v4, v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2600(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/16 v2, 0x12

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->val$left:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->val$left:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->ACH_PROGRESS:[Ljava/lang/String;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xd

    const v5, -0x636364

    invoke-static {v1, v3, v4, v5, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2600(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->val$left:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-static {v1, v2, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2800(Lcom/thegwchr/fuzzy/SocialOverlay;II)Landroid/view/View;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->val$list:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/AchievementsPage;->rows(Landroid/app/Activity;Landroid/util/SparseArray;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$28;->val$list:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
