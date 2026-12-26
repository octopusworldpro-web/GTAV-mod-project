.class public final Lcom/openiv/gtavloader/NSCameraDrag;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private ox:I

.field private oy:I

.field private root:Landroid/view/View;

.field private sx:F

.field private sy:F

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/view/WindowManager;Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSCameraDrag;->wm:Landroid/view/WindowManager;

    iput-object p2, p0, Lcom/openiv/gtavloader/NSCameraDrag;->root:Landroid/view/View;

    iput-object p3, p0, Lcom/openiv/gtavloader/NSCameraDrag;->lp:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 10

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSCameraDrag;->lp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, p0, Lcom/openiv/gtavloader/NSCameraDrag;->sx:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iput v2, p0, Lcom/openiv/gtavloader/NSCameraDrag;->sy:F

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v2, p0, Lcom/openiv/gtavloader/NSCameraDrag;->ox:I

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v2, p0, Lcom/openiv/gtavloader/NSCameraDrag;->oy:I

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Lcom/openiv/gtavloader/NSCameraDrag;->sx:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    iget v3, p0, Lcom/openiv/gtavloader/NSCameraDrag;->ox:I

    add-int/2addr v2, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget v4, p0, Lcom/openiv/gtavloader/NSCameraDrag;->sy:F

    sub-float/2addr v3, v4

    float-to-int v3, v3

    iget v4, p0, Lcom/openiv/gtavloader/NSCameraDrag;->oy:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/openiv/gtavloader/NSCameraDrag;->root:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v6, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v7

    sub-int/2addr v6, v7

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v7

    sub-int/2addr v5, v7

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v0, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/openiv/gtavloader/NSCameraDrag;->wm:Landroid/view/WindowManager;

    :try_start_0
    invoke-interface {v0, v4, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
