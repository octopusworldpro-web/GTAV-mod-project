.class final Lcom/thegwchr/fuzzy/TouchPreviewTransform;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field height:F

.field left:F

.field scale:F

.field top:F

.field width:F


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->scale:F

    return-void
.end method


# virtual methods
.method contains(FF)Z
    .locals 3

    iget v0, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->left:F

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_0

    iget v1, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->top:F

    cmpl-float v2, p2, v1

    if-ltz v2, :cond_0

    iget v2, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->width:F

    add-float/2addr v0, v2

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    iget p0, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->height:F

    add-float/2addr v1, p0

    cmpg-float p0, p2, v1

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method fit(FFFFF)Z
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p3, v0

    if-lez v1, :cond_1

    cmpg-float v0, p4, v0

    if-lez v0, :cond_1

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p5, v0

    cmpg-float v0, p1, p5

    if-lez v0, :cond_1

    cmpg-float v0, p2, p5

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    sub-float v0, p1, p5

    div-float/2addr v0, p3

    sub-float p5, p2, p5

    div-float/2addr p5, p4

    invoke-static {v0, p5}, Ljava/lang/Math;->min(FF)F

    move-result p5

    iput p5, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->scale:F

    mul-float/2addr p3, p5

    iput p3, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->width:F

    mul-float/2addr p4, p5

    iput p4, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->height:F

    sub-float/2addr p1, p3

    const/high16 p3, 0x3f000000    # 0.5f

    mul-float/2addr p1, p3

    iput p1, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->left:F

    sub-float/2addr p2, p4

    mul-float/2addr p2, p3

    iput p2, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->top:F

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method sourceX(F)F
    .locals 1

    iget v0, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->left:F

    sub-float/2addr p1, v0

    iget p0, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->scale:F

    div-float/2addr p1, p0

    return p1
.end method

.method sourceY(F)F
    .locals 1

    iget v0, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->top:F

    sub-float/2addr p1, v0

    iget p0, p0, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->scale:F

    div-float/2addr p1, p0

    return p1
.end method
