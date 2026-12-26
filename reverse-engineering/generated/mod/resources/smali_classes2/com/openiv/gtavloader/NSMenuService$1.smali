.class Lcom/openiv/gtavloader/NSMenuService$1;
.super Ljava/lang/Object;
.source "NSMenuService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/NSMenuService;->installTouch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downRawX:F

.field private downRawY:F

.field private moved:Z

.field private startLpX:I

.field private startLpY:I

.field final synthetic this$0:Lcom/openiv/gtavloader/NSMenuService;

.field final synthetic val$slop:I


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 387
    iput-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    iput p2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->val$slop:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 394
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 426
    return v1

    .line 403
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->downRawX:F

    sub-float/2addr p1, v2

    .line 404
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->downRawY:F

    sub-float/2addr p2, v2

    .line 405
    iget-boolean v2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->moved:Z

    if-nez v2, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Lcom/openiv/gtavloader/NSMenuService$1;->val$slop:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Lcom/openiv/gtavloader/NSMenuService$1;->val$slop:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    .line 406
    :cond_0
    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService$1;->moved:Z

    .line 408
    :cond_1
    iget-boolean v2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->moved:Z

    if-eqz v2, :cond_2

    .line 409
    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v2}, Lcom/openiv/gtavloader/NSMenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 410
    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v3}, Lcom/openiv/gtavloader/NSMenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 411
    iget-object v4, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    iget v5, p0, Lcom/openiv/gtavloader/NSMenuService$1;->startLpX:I

    float-to-int p1, p1

    add-int/2addr v5, p1

    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    const/high16 v6, 0x42480000    # 50.0f

    invoke-static {p1, v6}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$mdp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p1

    sub-int/2addr v2, p1

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v4, p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fputknobX(Lcom/openiv/gtavloader/NSMenuService;I)V

    .line 412
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    iget v2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->startLpY:I

    float-to-int p2, p2

    add-int/2addr v2, p2

    iget-object p2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p2, v6}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$mdp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p2

    sub-int/2addr v3, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fputknobY(Lcom/openiv/gtavloader/NSMenuService;I)V

    .line 413
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fgetlp(Lcom/openiv/gtavloader/NSMenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p2}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fgetknobX(Lcom/openiv/gtavloader/NSMenuService;)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 414
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fgetlp(Lcom/openiv/gtavloader/NSMenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p2}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fgetknobY(Lcom/openiv/gtavloader/NSMenuService;)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 415
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$msink(Lcom/openiv/gtavloader/NSMenuService;)V

    .line 417
    :cond_2
    return v0

    .line 420
    :pswitch_1
    iget-boolean p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->moved:Z

    if-nez p1, :cond_3

    .line 421
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$mtoggle(Lcom/openiv/gtavloader/NSMenuService;)V

    .line 423
    :cond_3
    return v0

    .line 396
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->downRawX:F

    .line 397
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->downRawY:F

    .line 398
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fgetlp(Lcom/openiv/gtavloader/NSMenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->startLpX:I

    .line 399
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fgetlp(Lcom/openiv/gtavloader/NSMenuService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->startLpY:I

    .line 400
    iput-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService$1;->moved:Z

    .line 401
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
