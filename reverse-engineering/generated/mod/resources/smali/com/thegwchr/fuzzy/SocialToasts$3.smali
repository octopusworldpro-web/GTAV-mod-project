.class Lcom/thegwchr/fuzzy/SocialToasts$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialToasts;->next()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialToasts;

.field final synthetic val$card:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialToasts;Landroid/view/View;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialToasts$3;->val$card:Landroid/view/View;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialToasts$3;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts$3;->val$card:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialToasts$3;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    const/16 v2, 0x3c

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/SocialToasts;->access$400(Lcom/thegwchr/fuzzy/SocialToasts;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x104

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/SocialToasts$3$1;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialToasts$3;->val$card:Landroid/view/View;

    invoke-direct {v1, p0, v2}, Lcom/thegwchr/fuzzy/SocialToasts$3$1;-><init>(Lcom/thegwchr/fuzzy/SocialToasts$3;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method
