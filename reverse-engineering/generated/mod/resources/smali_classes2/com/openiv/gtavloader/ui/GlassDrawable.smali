.class public final Lcom/openiv/gtavloader/ui/GlassDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "GlassDrawable.java"


# instance fields
.field private alpha:I

.field private final box:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field private corner:F

.field private final fillPaint:Landroid/graphics/Paint;

.field private pressed:Z

.field private final radius:F

.field private final rimPaint:Landroid/graphics/Paint;

.field private final rimWidth:F

.field private final sheenPaint:Landroid/graphics/Paint;

.field private final strength:F

.field private final tint:I


# direct methods
.method public constructor <init>(FFIF)V
    .locals 2
    .param p1, "radiusPx"    # F
    .param p2, "rimWidthPx"    # F
    .param p3, "tint"    # I
    .param p4, "strength"    # F

    .line 33
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 20
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->fillPaint:Landroid/graphics/Paint;

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimPaint:Landroid/graphics/Paint;

    .line 22
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->sheenPaint:Landroid/graphics/Paint;

    .line 23
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    .line 24
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->clip:Landroid/graphics/Path;

    .line 31
    const/16 v0, 0xff

    iput v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->alpha:I

    .line 34
    iput p1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->radius:F

    .line 35
    iput p2, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimWidth:F

    .line 36
    iput p3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->tint:I

    .line 37
    iput p4, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->strength:F

    .line 38
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 39
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 40
    return-void
.end method

.method private rebuild()V
    .locals 15

    .line 49
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 50
    .local v0, "b":Landroid/graphics/Rect;
    iget v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimWidth:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 51
    .local v1, "half":F
    iget-object v3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    add-float/2addr v4, v1

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float/2addr v5, v1

    iget v6, v0, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    sub-float/2addr v6, v1

    iget v7, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v7

    sub-float/2addr v7, v1

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 52
    iget-object v3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-lez v3, :cond_2

    iget-object v3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_0

    goto/16 :goto_1

    .line 55
    :cond_0
    iget v3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->radius:F

    iget-object v4, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    div-float/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->corner:F

    .line 56
    iget-object v2, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 57
    iget-object v2, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->clip:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v4, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->corner:F

    iget v5, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->corner:F

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 59
    iget-boolean v2, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->pressed:Z

    if-eqz v2, :cond_1

    const v2, 0x3fc66666    # 1.55f

    goto :goto_0

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    .line 60
    .local v2, "k":F
    :goto_0
    iget v3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->tint:I

    const v4, 0xffffff

    and-int/2addr v3, v4

    .line 61
    .local v3, "rgb":I
    iget v4, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->strength:F

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v4, v5

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v4, v6

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v6, 0xff

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 62
    .local v4, "topAlpha":I
    iget v7, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->strength:F

    mul-float/2addr v7, v5

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float/2addr v7, v5

    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 63
    .local v5, "bottomAlpha":I
    iget-object v6, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->fillPaint:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/LinearGradient;

    iget-object v8, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v9, v8, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v11, v8, Landroid/graphics/RectF;->bottom:F

    shl-int/lit8 v8, v4, 0x18

    or-int v12, v8, v3

    shl-int/lit8 v8, v5, 0x18

    or-int v13, v8, v3

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 65
    iget-object v6, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimPaint:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/LinearGradient;

    iget-object v8, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    iget-object v9, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    iget-object v10, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->right:F

    iget-object v11, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->bottom:F

    const v12, 0x14ffffff

    const v13, 0x4dffffff    # 5.3687088E8f

    const v14, -0x66000001

    filled-new-array {v14, v12, v13}, [I

    move-result-object v12

    const/4 v13, 0x3

    new-array v13, v13, [F

    fill-array-data v13, :array_0

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 68
    iget-object v6, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->sheenPaint:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/LinearGradient;

    iget-object v8, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v9, v8, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    iget-object v10, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v10

    const v11, 0x3f0ccccd    # 0.55f

    mul-float/2addr v10, v11

    add-float v11, v8, v10

    const v13, 0xffffff

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const v12, 0x2effffff

    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 70
    iget-object v6, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->fillPaint:Landroid/graphics/Paint;

    iget v7, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->alpha:I

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 71
    iget-object v6, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimPaint:Landroid/graphics/Paint;

    iget v7, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->alpha:I

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 72
    iget-object v6, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->sheenPaint:Landroid/graphics/Paint;

    iget v7, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->alpha:I

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 73
    return-void

    .line 53
    .end local v2    # "k":F
    .end local v3    # "rgb":I
    .end local v4    # "topAlpha":I
    .end local v5    # "bottomAlpha":I
    :cond_2
    :goto_1
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 77
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    move-object v2, p1

    goto :goto_0

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->corner:F

    iget v2, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->corner:F

    iget-object v3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 81
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 82
    .local v0, "save":I
    iget-object v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 83
    iget-object v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const v6, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v6

    add-float v6, v1, v2

    iget-object v7, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->sheenPaint:Landroid/graphics/Paint;

    move-object v2, p1

    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .local v2, "canvas":Landroid/graphics/Canvas;
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 84
    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 85
    iget-object p1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->box:Landroid/graphics/RectF;

    iget v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->corner:F

    iget v3, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->corner:F

    iget-object v4, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 86
    return-void

    .line 77
    .end local v0    # "save":I
    .end local v2    # "canvas":Landroid/graphics/Canvas;
    .restart local p1    # "canvas":Landroid/graphics/Canvas;
    :cond_1
    move-object v2, p1

    .line 78
    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .restart local v2    # "canvas":Landroid/graphics/Canvas;
    :goto_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 131
    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    .line 90
    const/4 v0, 0x1

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 0
    .param p1, "bounds"    # Landroid/graphics/Rect;

    .line 44
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 45
    invoke-direct {p0}, Lcom/openiv/gtavloader/ui/GlassDrawable;->rebuild()V

    .line 46
    return-void
.end method

.method protected onStateChange([I)Z
    .locals 6
    .param p1, "state"    # [I

    .line 95
    const/4 v0, 0x0

    .line 96
    .local v0, "nowPressed":Z
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, p1, v3

    .line 97
    .local v4, "s":I
    const v5, 0x10100a7

    if-ne v4, v5, :cond_0

    .line 98
    const/4 v0, 0x1

    .line 99
    goto :goto_1

    .line 96
    .end local v4    # "s":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 102
    :cond_1
    :goto_1
    iget-boolean v1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->pressed:Z

    if-eq v0, v1, :cond_2

    .line 103
    iput-boolean v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->pressed:Z

    .line 104
    invoke-direct {p0}, Lcom/openiv/gtavloader/ui/GlassDrawable;->rebuild()V

    .line 105
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassDrawable;->invalidateSelf()V

    .line 106
    const/4 v1, 0x1

    return v1

    .line 108
    :cond_2
    return v2
.end method

.method public setAlpha(I)V
    .locals 1
    .param p1, "alpha"    # I

    .line 113
    iput p1, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->alpha:I

    .line 114
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 115
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 116
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 117
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassDrawable;->invalidateSelf()V

    .line 118
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    .param p1, "colorFilter"    # Landroid/graphics/ColorFilter;

    .line 122
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 123
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 124
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/GlassDrawable;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 125
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/GlassDrawable;->invalidateSelf()V

    .line 126
    return-void
.end method
