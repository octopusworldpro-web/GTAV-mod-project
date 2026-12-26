.class final Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/TouchGyroMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Filter"
.end annotation


# instance fields
.field private headingRate:F

.field private initialized:Z

.field private pitchRate:F


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method reset()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->initialized:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->pitchRate:F

    iput v0, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->headingRate:F

    return-void
.end method

.method smooth([FF)V
    .locals 6

    const/4 v0, 0x0

    aget v1, p1, v0

    div-float/2addr v1, p2

    const/4 v2, 0x1

    aget v3, p1, v2

    div-float/2addr v3, p2

    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->initialized:Z

    if-nez v4, :cond_0

    iput v1, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->headingRate:F

    iput v3, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->pitchRate:F

    iput-boolean v2, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->initialized:Z

    goto :goto_0

    :cond_0
    mul-float v4, v1, v1

    mul-float v5, v3, v3

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x41700000    # 15.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    const v5, 0x3c03126f    # 0.008f

    div-float/2addr v5, v4

    neg-float v4, p2

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->expm1(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v4, v4

    iget v5, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->headingRate:F

    sub-float/2addr v1, v5

    mul-float/2addr v1, v4

    add-float/2addr v5, v1

    iput v5, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->headingRate:F

    iget v1, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->pitchRate:F

    sub-float/2addr v3, v1

    mul-float/2addr v4, v3

    add-float/2addr v1, v4

    iput v1, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->pitchRate:F

    :goto_0
    iget v1, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->headingRate:F

    mul-float/2addr v1, p2

    aput v1, p1, v0

    iget p0, p0, Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;->pitchRate:F

    mul-float/2addr p0, p2

    aput p0, p1, v2

    return-void
.end method
