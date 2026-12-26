.class Lcom/thegwchr/fuzzy/NSBanner$3;
.super Ljava/lang/Object;
.source "NSBanner.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/NSBanner;->render(Landroid/app/Activity;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$card:Landroid/widget/LinearLayout;

.field final synthetic val$exit:Ljava/lang/Runnable;

.field final synthetic val$travel:I


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;ILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    iput p2, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$travel:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$exit:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 3

    .line 92
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$travel:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$exit:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$exit:Ljava/lang/Runnable;

    const-wide/16 v1, 0xb54

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 93
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$exit:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$3;->val$card:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    return-void
.end method
