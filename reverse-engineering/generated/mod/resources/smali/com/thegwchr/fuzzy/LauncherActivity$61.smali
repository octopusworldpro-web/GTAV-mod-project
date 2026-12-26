.class Lcom/thegwchr/fuzzy/LauncherActivity$61;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4700(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4700(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v3, v2, :cond_1

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4800(Lcom/thegwchr/fuzzy/LauncherActivity;)I

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4800(Lcom/thegwchr/fuzzy/LauncherActivity;)I

    move-result v4

    add-int/2addr v4, v1

    iget-object v5, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4700(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    rem-int/2addr v4, v5

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4802(Lcom/thegwchr/fuzzy/LauncherActivity;I)I

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4900(Lcom/thegwchr/fuzzy/LauncherActivity;)[Landroid/widget/ImageView;

    move-result-object v3

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4900(Lcom/thegwchr/fuzzy/LauncherActivity;)[Landroid/widget/ImageView;

    move-result-object v4

    aget-object v4, v4, v1

    iget-object v5, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4700(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/util/List;

    move-result-object v5

    iget-object v6, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4800(Lcom/thegwchr/fuzzy/LauncherActivity;)I

    move-result v6

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleY(F)V

    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    sget-object v6, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v7, v2, [F

    fill-array-data v7, :array_0

    invoke-static {v4, v6, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v7

    new-array v8, v2, [F

    fill-array-data v8, :array_1

    invoke-static {v3, v6, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    new-array v2, v2, [Landroid/animation/Animator;

    aput-object v7, v2, v0

    aput-object v6, v2, v1

    invoke-virtual {v5, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v6, 0x578

    invoke-virtual {v5, v6, v7}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;

    invoke-direct {v0, p0, v4, v3}, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$61;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v5, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v5}, Landroid/animation/AnimatorSet;->start()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4700(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v1, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2328

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
