.class public final Lcom/openiv/gtavloader/ui/AuroraView;
.super Landroid/view/View;
.source "AuroraView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/openiv/gtavloader/ui/AuroraView$Blob;
    }
.end annotation


# instance fields
.field private animator:Landroid/animation/ValueAnimator;

.field private final basePaint:Landroid/graphics/Paint;

.field private final blobs:[Lcom/openiv/gtavloader/ui/AuroraView$Blob;

.field private t:F


# direct methods
.method public static synthetic $r8$lambda$V1fRN4dNKJBkjY8rziIoLZpPIBA(Lcom/openiv/gtavloader/ui/AuroraView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/ui/AuroraView;->lambda$onAttachedToWindow$0(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;

    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 31
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/openiv/gtavloader/ui/AuroraView$Blob;

    new-instance v1, Lcom/openiv/gtavloader/ui/AuroraView$Blob;

    const v7, 0x3da3d70a    # 0.08f

    const v8, 0x3d4ccccd    # 0.05f

    const v2, 0x3e19999a    # 0.15f

    const v3, 0x3dcccccd    # 0.1f

    const v4, 0x3f19999a    # 0.6f

    const v5, -0x83a301

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/openiv/gtavloader/ui/AuroraView$Blob;-><init>(FFFIFFF)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lcom/openiv/gtavloader/ui/AuroraView$Blob;

    const v9, 0x3d8f5c29    # 0.07f

    const v10, 0x3da3d70a    # 0.08f

    const v4, 0x3f6b851f    # 0.92f

    const v5, 0x3e8f5c29    # 0.28f

    const v6, 0x3f051eb8    # 0.52f

    const v7, -0xdd2c12

    const v8, 0x3fd9999a    # 1.7f

    invoke-direct/range {v3 .. v10}, Lcom/openiv/gtavloader/ui/AuroraView$Blob;-><init>(FFFIFFF)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lcom/openiv/gtavloader/ui/AuroraView$Blob;

    const v10, 0x3db851ec    # 0.09f

    const v11, 0x3d4ccccd    # 0.05f

    const v6, 0x3f5c28f6    # 0.86f

    const v7, 0x3f1eb852    # 0.62f

    const v8, -0xa356

    const v9, 0x40466666    # 3.1f

    invoke-direct/range {v4 .. v11}, Lcom/openiv/gtavloader/ui/AuroraView$Blob;-><init>(FFFIFFF)V

    const/4 v1, 0x2

    aput-object v4, v0, v1

    new-instance v5, Lcom/openiv/gtavloader/ui/AuroraView$Blob;

    const v11, 0x3d75c28f    # 0.06f

    const v12, 0x3d8f5c29    # 0.07f

    const v6, 0x3f6147ae    # 0.88f

    const v7, 0x3f75c28f    # 0.96f

    const v8, 0x3ef5c28f    # 0.48f

    const v9, -0xc47d0a

    const v10, 0x408ccccd    # 4.4f

    invoke-direct/range {v5 .. v12}, Lcom/openiv/gtavloader/ui/AuroraView$Blob;-><init>(FFFIFFF)V

    const/4 v1, 0x3

    aput-object v5, v0, v1

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->blobs:[Lcom/openiv/gtavloader/ui/AuroraView$Blob;

    .line 37
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->basePaint:Landroid/graphics/Paint;

    .line 43
    return-void
.end method

.method private synthetic lambda$onAttachedToWindow$0(Landroid/animation/ValueAnimator;)V
    .locals 1
    .param p1, "a"    # Landroid/animation/ValueAnimator;

    .line 82
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->t:F

    .line 83
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/AuroraView;->invalidate()V

    .line 84
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .line 76
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 77
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    .line 78
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    const-wide/32 v1, 0x8ca0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 79
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 80
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 81
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/openiv/gtavloader/ui/AuroraView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/ui/AuroraView$$ExternalSyntheticLambda0;-><init>(Lcom/openiv/gtavloader/ui/AuroraView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 85
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 86
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x40c90fdb
    .end array-data
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 92
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView;->animator:Landroid/animation/ValueAnimator;

    .line 94
    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 95
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 60
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/AuroraView;->getWidth()I

    move-result v0

    .line 61
    .local v0, "w":I
    invoke-virtual {p0}, Lcom/openiv/gtavloader/ui/AuroraView;->getHeight()I

    move-result v1

    .line 62
    .local v1, "h":I
    int-to-float v5, v0

    int-to-float v6, v1

    iget-object v7, p0, Lcom/openiv/gtavloader/ui/AuroraView;->basePaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .local v2, "canvas":Landroid/graphics/Canvas;
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 63
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    .line 64
    .local p1, "big":F
    iget-object v3, p0, Lcom/openiv/gtavloader/ui/AuroraView;->blobs:[Lcom/openiv/gtavloader/ui/AuroraView$Blob;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v3, v5

    .line 65
    .local v6, "b":Lcom/openiv/gtavloader/ui/AuroraView$Blob;
    iget v7, p0, Lcom/openiv/gtavloader/ui/AuroraView;->t:F

    iget v8, v6, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->phase:F

    add-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    iget v8, v6, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->ampX:F

    mul-float/2addr v7, v8

    int-to-float v8, v0

    mul-float/2addr v7, v8

    .line 66
    .local v7, "dx":F
    iget v8, p0, Lcom/openiv/gtavloader/ui/AuroraView;->t:F

    iget v9, v6, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->phase:F

    const v10, 0x3f333333    # 0.7f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    iget v9, v6, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->ampY:F

    mul-float/2addr v8, v9

    int-to-float v9, v1

    mul-float/2addr v8, v9

    .line 67
    .local v8, "dy":F
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 68
    .local v9, "save":I
    iget v10, v6, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->cx:F

    int-to-float v11, v0

    mul-float/2addr v10, v11

    add-float/2addr v10, v7

    iget v11, v6, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->cy:F

    int-to-float v12, v1

    mul-float/2addr v11, v12

    add-float/2addr v11, v8

    invoke-virtual {v2, v10, v11}, Landroid/graphics/Canvas;->translate(FF)V

    .line 69
    iget v10, v6, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->radius:F

    mul-float/2addr v10, p1

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    iget-object v11, v6, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->paint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v2, v12, v12, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 70
    invoke-virtual {v2, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 64
    .end local v6    # "b":Lcom/openiv/gtavloader/ui/AuroraView$Blob;
    .end local v7    # "dx":F
    .end local v8    # "dy":F
    .end local v9    # "save":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 72
    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 18
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 47
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 48
    iget-object v1, v0, Lcom/openiv/gtavloader/ui/AuroraView;->basePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    move/from16 v10, p2

    int-to-float v6, v10

    const v8, -0xf3efd0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v7, -0xf9f6ec

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 49
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    .line 50
    .local v1, "big":F
    iget-object v2, v0, Lcom/openiv/gtavloader/ui/AuroraView;->blobs:[Lcom/openiv/gtavloader/ui/AuroraView$Blob;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 51
    .local v5, "b":Lcom/openiv/gtavloader/ui/AuroraView$Blob;
    iget v6, v5, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->radius:F

    mul-float/2addr v6, v1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 52
    .local v14, "r":F
    iget v6, v5, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->color:I

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v8, 0x5c000000

    or-int v15, v6, v8

    .line 53
    .local v15, "center":I
    iget v6, v5, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->color:I

    and-int v16, v6, v7

    .line 54
    .local v16, "edge":I
    iget-object v6, v5, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->paint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/RadialGradient;

    const/4 v13, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 50
    .end local v5    # "b":Lcom/openiv/gtavloader/ui/AuroraView$Blob;
    .end local v14    # "r":F
    .end local v15    # "center":I
    .end local v16    # "edge":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 56
    :cond_0
    return-void
.end method
