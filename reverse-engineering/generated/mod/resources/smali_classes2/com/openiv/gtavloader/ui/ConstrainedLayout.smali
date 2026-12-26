.class public final Lcom/openiv/gtavloader/ui/ConstrainedLayout;
.super Landroid/widget/LinearLayout;
.source "ConstrainedLayout.java"


# instance fields
.field private final maxWidthPx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;F)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "maxWidthDp"    # F

    .line 11
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 12
    invoke-static {p1, p2}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->maxWidthPx:I

    .line 13
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->setOrientation(I)V

    .line 14
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 3
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 18
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 19
    .local v0, "mode":I
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 20
    .local v1, "size":I
    if-eqz v0, :cond_0

    iget v2, p0, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->maxWidthPx:I

    if-le v1, v2, :cond_0

    .line 21
    iget v2, p0, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->maxWidthPx:I

    invoke-static {v2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 23
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 24
    return-void
.end method
