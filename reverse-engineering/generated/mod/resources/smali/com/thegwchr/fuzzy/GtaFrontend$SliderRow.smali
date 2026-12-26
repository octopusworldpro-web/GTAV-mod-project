.class final Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;
.super Lcom/thegwchr/fuzzy/GtaFrontend$Row;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GtaFrontend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SliderRow"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;,
        Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;
    }
.end annotation


# instance fields
.field private final bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

.field listener:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/CharSequence;F)V
    .locals 2

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    new-instance p2, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    invoke-direct {p2, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    iput p3, p2, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->fraction:F

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x42f00000    # 120.0f

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-direct {p3, v0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->refresh()V

    return-void
.end method


# virtual methods
.method handle(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    if-ne v0, v1, :cond_2

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr p1, v2

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p1, v2

    invoke-virtual {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->setFraction(F)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    iget p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->fraction:F

    if-ne v0, v1, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;->changed(FZ)V

    :cond_2
    return v1
.end method

.method nudge(I)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    iget v0, v0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->fraction:F

    int-to-float p1, p1

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->setFraction(F)V

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    iget p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->fraction:F

    const/4 v0, 0x1

    invoke-interface {p1, p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;->changed(FZ)V

    :cond_0
    return-void
.end method

.method refresh()V
    .locals 2

    invoke-super {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->refresh()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    iput-boolean v1, v0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->selected:Z

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    iput-boolean v1, v0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->enabled:Z

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method setFraction(F)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->fraction:F

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->bar:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
