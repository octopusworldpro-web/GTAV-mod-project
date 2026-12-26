.class public final Lcom/openiv/gtavloader/NSCameraCollapse;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private collapsed:Z

.field private height:I

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private root:Landroid/widget/LinearLayout;

.field private width:I

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->root:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->wm:Landroid/view/WindowManager;

    iput-object p3, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->lp:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->root:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->collapsed:Z

    if-nez v1, :cond_0

    iget-object v2, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v2, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->width:I

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    iput v2, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->height:I

    const/4 v1, 0x1

    const/16 v2, 0x8

    const-string v3, "\u25bc"

    const-string v4, "Expand Free Cam controls"

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "\u25b2"

    const-string v4, "Minimize Free Cam controls"

    :goto_0
    iput-boolean v1, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->collapsed:Z

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v4, 0x1

    :goto_1
    if-ge v4, v3, :cond_1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_2

    :cond_2
    iget-object v1, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->width:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->width:I

    sub-int/2addr v3, v4

    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v5, 0x0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v3, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v4, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->height:I

    sub-int/2addr v3, v4

    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    :goto_2
    iget-object v2, p0, Lcom/openiv/gtavloader/NSCameraCollapse;->wm:Landroid/view/WindowManager;

    :try_start_0
    invoke-interface {v2, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v2

    :goto_3
    return-void
.end method
