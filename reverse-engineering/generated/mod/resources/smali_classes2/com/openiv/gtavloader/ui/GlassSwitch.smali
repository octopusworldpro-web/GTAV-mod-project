.class public final Lcom/openiv/gtavloader/ui/GlassSwitch;
.super Landroid/view/View;
.source "GlassSwitch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/openiv/gtavloader/ui/GlassSwitch$OnCheckedChangeListener;
    }
.end annotation


# static fields
.field private static final OFF_TRACK:I = 0x33ffffff

.field private static final ON_TRACK:I = -0x4ca11e01


# instance fields
.field private final argb:Landroid/animation/ArgbEvaluator;

.field private final box:Landroid/graphics/RectF;

.field private checked:Z

.field private final knob:Landroid/graphics/Paint;

.field private final knobShadow:Landroid/graphics/Paint;

.field private listener:Lcom/openiv/gtavloader/ui/GlassSwitch$OnCheckedChangeListener;

.field private position:F

.field private final rim:Landroid/graphics/Paint;

.field private final track:Landroid/graphics/Paint;


# direct methods
.method public static synthetic $r8$lambda$NsJ5QbgPeGPBd0TdVgR5xJlvTyc(Lcom/openiv/gtavloader/ui/GlassSwitch;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/ui/GlassSwitch;->lambda$new$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rCyGDKYOQPuY28aE5y6Y726ijvk(Lcom/openiv/gtavloader/ui/GlassSwitch;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/ui/GlassSwitch;->lambda$setChecked$1(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 31
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 20
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->track:Landroid/graphics/Paint;

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->rim:Landroid/graphics/Paint;

    .line 22
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->knobShadow:Landroid/graphics/Paint;

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->knob:Landroid/graphics/Paint;

    .line 24
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->box:Landroid/graphics/RectF;

    .line 25
    new-instance v0, Landroid/animation/ArgbEvaluator;

    invoke-direct {v0}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->argb:Landroid/animation/ArgbEvaluator;

    .line 32
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->rim:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 33
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->rim:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p1, v2}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 34
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->rim:Landroid/graphics/Paint;

    const v2, 0x66ffffff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 35
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->knob:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->knobShadow:Landroid/graphics/Paint;

    const/high16 v2, 0x33000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 37
    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/ui/GlassSwitch;->setClickable(Z)V

    .line 38
    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/ui/GlassSwitch;->setFocusable(Z)V

    .line 39
    new-instance v0, Lcom/openiv/gtavloader/ui/GlassSwitch$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/ui/GlassSwitch$$ExternalSyntheticLambda0;-><init>(Lcom/openiv/gtavloader/ui/GlassSwitch;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    return-void
.end method

.method private synthetic lambda$new$0(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 39
    iget-boolean v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->checked:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-direct {p0, v0, v1}, Lcom/openiv/gtavloader/ui/GlassSwitch;->setChecked(ZZ)V

    return-void
.end method

.method private synthetic lambda$setChecked$1(Landroid/animation/ValueAnimator;)V
    .locals 1
    .param p1, "an"    # Landroid/animation/ValueAnimator;

    .line 64
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->position:F

    .line 65
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->invalidate()V

    .line 66
    return-void
.end method

.method private setChecked(ZZ)V
    .locals 4
    .param p1, "value"    # Z
    .param p2, "animate"    # Z

    .line 55
    iget-boolean v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->checked:Z

    if-ne v0, p1, :cond_0

    .line 56
    return-void

    .line 58
    :cond_0
    iput-boolean p1, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->checked:Z

    .line 59
    if-eqz p1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 60
    .local v0, "target":F
    :goto_0
    if-eqz p2, :cond_2

    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 61
    iget v1, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->position:F

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v1, v2, v3

    const/4 v1, 0x1

    aput v0, v2, v1

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 62
    .local v1, "a":Landroid/animation/ValueAnimator;
    const-wide/16 v2, 0xb4

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 63
    new-instance v2, Lcom/openiv/gtavloader/ui/GlassSwitch$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/openiv/gtavloader/ui/GlassSwitch$$ExternalSyntheticLambda1;-><init>(Lcom/openiv/gtavloader/ui/GlassSwitch;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 67
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 68
    .end local v1    # "a":Landroid/animation/ValueAnimator;
    goto :goto_1

    .line 69
    :cond_2
    iput v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->position:F

    .line 70
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->invalidate()V

    .line 72
    :goto_1
    iget-object v1, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->listener:Lcom/openiv/gtavloader/ui/GlassSwitch$OnCheckedChangeListener;

    if-eqz v1, :cond_3

    .line 73
    iget-object v1, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->listener:Lcom/openiv/gtavloader/ui/GlassSwitch$OnCheckedChangeListener;

    invoke-interface {v1, p0, p1}, Lcom/openiv/gtavloader/ui/GlassSwitch$OnCheckedChangeListener;->onCheckedChanged(Lcom/openiv/gtavloader/ui/GlassSwitch;Z)V

    .line 75
    :cond_3
    return-void
.end method


# virtual methods
.method public isChecked()Z
    .locals 1

    .line 47
    iget-boolean v0, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->checked:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 84
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 85
    .local v0, "w":F
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 86
    .local v1, "h":F
    iget-object v2, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->rim:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 87
    .local v2, "inset":F
    iget-object v4, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->box:Landroid/graphics/RectF;

    sub-float v5, v0, v2

    sub-float v6, v1, v2

    invoke-virtual {v4, v2, v2, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 88
    iget-object v4, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->track:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->argb:Landroid/animation/ArgbEvaluator;

    iget v6, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->position:F

    const v7, 0x33ffffff

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const v8, -0x4ca11e01

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v6, v7, v8}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    iget-object v4, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->box:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v4, v3

    .line 90
    .local v4, "r":F
    iget-object v5, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->box:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->track:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 91
    iget-object v5, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->box:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 92
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v5, v6}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    .line 93
    .local v5, "pad":F
    div-float v6, v1, v3

    sub-float/2addr v6, v5

    .line 94
    .local v6, "knobR":F
    add-float v7, v5, v6

    iget v8, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->position:F

    mul-float v9, v5, v3

    sub-float v9, v0, v9

    mul-float v10, v6, v3

    sub-float/2addr v9, v10

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    .line 95
    .local v7, "cx":F
    div-float v3, v1, v3

    .line 96
    .local v3, "cy":F
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->getContext()Landroid/content/Context;

    move-result-object v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v8, v9}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v8, v3

    iget-object v9, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->knobShadow:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v8, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 97
    iget-object v8, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->knob:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v3, v6, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 98
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 79
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42580000    # 54.0f

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/openiv/gtavloader/ui/GlassSwitch;->setMeasuredDimension(II)V

    .line 80
    return-void
.end method

.method public setChecked(Z)V
    .locals 1
    .param p1, "value"    # Z

    .line 51
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->setChecked(ZZ)V

    .line 52
    return-void
.end method

.method public setOnCheckedChangeListener(Lcom/openiv/gtavloader/ui/GlassSwitch$OnCheckedChangeListener;)V
    .locals 0
    .param p1, "l"    # Lcom/openiv/gtavloader/ui/GlassSwitch$OnCheckedChangeListener;

    .line 43
    iput-object p1, p0, Lcom/openiv/gtavloader/ui/GlassSwitch;->listener:Lcom/openiv/gtavloader/ui/GlassSwitch$OnCheckedChangeListener;

    .line 44
    return-void
.end method
