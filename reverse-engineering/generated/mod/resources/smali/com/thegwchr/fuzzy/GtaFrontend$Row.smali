.class Lcom/thegwchr/fuzzy/GtaFrontend$Row;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GtaFrontend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Row"
.end annotation


# instance fields
.field private fade:Landroid/animation/ValueAnimator;

.field final label:Landroid/widget/TextView;

.field onSelect:Ljava/lang/Runnable;

.field selectedRow:Z

.field private shown:Z

.field private shownBackground:I

.field private shownText:I

.field final value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/CharSequence;)V
    .locals 8

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {p1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0, v3, v0, v2, v0}, Landroid/view/View;->setPadding(IIII)V

    const/high16 v2, 0x41800000    # 16.0f

    const/4 v3, -0x1

    invoke-static {p1, p2, v2, v3, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->label:Landroid/widget/TextView;

    const/4 v4, 0x1

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v5, v0, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string p2, ""

    invoke-static {p1, p2, v2, v3, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    const v2, 0x800015

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p2, 0x42300000    # 44.0f

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->refresh()V

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/GtaFrontend$Row;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->paint(II)V

    return-void
.end method

.method private paint(II)V
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->shownBackground:I

    iput p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->shownText:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->label:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method handle(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :cond_1
    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->columnOf(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->setActiveColumn(Landroid/view/View;)V

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v3, 0x3f7c28f6    # 0.985f

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0x46

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v2, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_4

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0x78

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_4
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->onSelect:Ljava/lang/Runnable;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_5
    invoke-virtual {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->handle(Landroid/view/MotionEvent;)Z

    move-result p0

    if-nez p0, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p0

    if-nez p0, :cond_6

    goto :goto_1

    :cond_6
    return v1

    :cond_7
    :goto_1
    return v2
.end method

.method refresh()V
    .locals 9

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    move v6, v1

    goto :goto_0

    :cond_0
    const/high16 v0, -0x60000000

    move v6, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-eqz v0, :cond_1

    const/high16 v1, -0x1000000

    :cond_1
    :goto_1
    move v8, v1

    goto :goto_2

    :cond_2
    const v1, -0x656566

    goto :goto_1

    :goto_2
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->shown:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    move-object v3, p0

    goto :goto_3

    :cond_4
    iget v5, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->shownBackground:I

    if-ne v6, v5, :cond_5

    iget v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->shownText:I

    if-ne v8, v0, :cond_5

    return-void

    :cond_5
    iget v7, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->shownText:I

    new-instance v4, Landroid/animation/ArgbEvaluator;

    invoke-direct {v4}, Landroid/animation/ArgbEvaluator;-><init>()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->fade:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_6
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->fade:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x6e

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->fade:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;-><init>(Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/animation/ArgbEvaluator;IIII)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object p0, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->fade:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :goto_3
    iget-object p0, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->fade:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_7
    invoke-direct {v3, v6, v8}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->paint(II)V

    const/4 p0, 0x1

    iput-boolean p0, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->shown:Z

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setEnabled(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->refresh()V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setFocusable(Z)V

    return-void
.end method

.method setSelectedRow(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->refresh()V

    return-void
.end method
