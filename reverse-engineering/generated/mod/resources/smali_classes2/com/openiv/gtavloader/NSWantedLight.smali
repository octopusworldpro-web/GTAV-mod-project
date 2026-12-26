.class final Lcom/openiv/gtavloader/NSWantedLight;
.super Landroid/view/View;


# instance fields
.field private added:Z

.field private blue:Landroid/graphics/drawable/GradientDrawable;

.field private level:I

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private red:Landroid/graphics/drawable/GradientDrawable;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V
    .locals 8

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/openiv/gtavloader/NSWantedLight;->wm:Landroid/view/WindowManager;

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x1

    iget v3, p3, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v4, 0x318

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iget-object v1, p3, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    const/4 v2, 0x3

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    goto :goto_0

    :cond_0
    const/16 v2, 0x1c

    if-lt v1, v2, :cond_1

    const/4 v2, 0x1

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    :cond_1
    :goto_0
    const-string v1, "NS Wanted Lighting"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->params:Landroid/view/WindowManager$LayoutParams;

    const/16 v0, 0x9

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3, v0, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v3, p0, Lcom/openiv/gtavloader/NSWantedLight;->red:Landroid/graphics/drawable/GradientDrawable;

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3, v0, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v3, p0, Lcom/openiv/gtavloader/NSWantedLight;->blue:Landroid/graphics/drawable/GradientDrawable;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    return-void

    nop

    :array_0
    .array-data 4
        0x50ff2030
        0x1aff2030
        0xff2030
        0x0
        0x0
        0x0
        0x2050ff
        0x1a2050ff
        0x502050ff
    .end array-data

    :array_1
    .array-data 4
        0x502050ff
        0x1a2050ff
        0x2050ff
        0x0
        0x0
        0x0
        0xff2030
        0x1aff2030
        0x50ff2030
    .end array-data
.end method


# virtual methods
.method public hide()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->level:I

    iget-boolean v1, p0, Lcom/openiv/gtavloader/NSWantedLight;->added:Z

    if-eqz v1, :cond_0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->added:Z

    :try_start_0
    iget-object v1, p0, Lcom/openiv/gtavloader/NSWantedLight;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, p0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v1

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->added:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->level:I

    if-lez v0, :cond_1

    mul-int/lit8 v0, v0, 0x64

    rsub-int v0, v0, 0x5dc

    int-to-long v1, v0

    add-long v3, v1, v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    rem-long/2addr v5, v3

    cmp-long v7, v5, v1

    if-lez v7, :cond_0

    sub-long v5, v3, v5

    :cond_0
    long-to-int v7, v5

    mul-int/lit16 v7, v7, 0xff

    div-int/2addr v7, v0

    rsub-int v8, v7, 0xff

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->red:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->blue:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->postInvalidateDelayed(J)V

    :cond_1
    return-void
.end method

.method public show(I)V
    .locals 2

    iput p1, p0, Lcom/openiv/gtavloader/NSWantedLight;->level:I

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->added:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSWantedLight;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSWantedLight;->added:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :catch_0
    move-exception v0

    const-string v1, "NS_WANTED"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
