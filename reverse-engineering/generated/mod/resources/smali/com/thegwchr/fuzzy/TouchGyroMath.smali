.class final Lcom/thegwchr/fuzzy/TouchGyroMath;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/TouchGyroMath$Filter;
    }
.end annotation


# static fields
.field static final DEFAULT_SENSITIVITY:F = 2.0f

.field static final MAX_SENSITIVITY:F = 8.0f


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static integrate(IFFFFFFZFF[F)Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    aput v1, p10, v0

    const/4 v2, 0x0

    aput v1, p10, v2

    cmpl-float v1, p8, v1

    if-lez v1, :cond_6

    const v1, 0x3dcccccd    # 0.1f

    cmpg-float v1, p8, v1

    if-gtz v1, :cond_6

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {p3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    if-eq p0, v0, :cond_3

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    move p0, p1

    move v1, p2

    goto :goto_0

    :cond_1
    neg-float p0, p2

    move v1, p1

    goto :goto_0

    :cond_2
    neg-float p0, p1

    neg-float v1, p2

    goto :goto_0

    :cond_3
    neg-float v1, p1

    move p0, p2

    :goto_0
    mul-float v3, p4, p4

    mul-float v4, p5, p5

    add-float/2addr v3, v4

    mul-float v4, p6, p6

    add-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    if-eqz p7, :cond_4

    invoke-static {v3}, Ljava/lang/Float;->isFinite(F)Z

    move-result p7

    if-eqz p7, :cond_4

    const/high16 p7, 0x3f800000    # 1.0f

    cmpl-float p7, v3, p7

    if-lez p7, :cond_4

    mul-float/2addr p1, p4

    mul-float/2addr p2, p5

    add-float/2addr p1, p2

    mul-float/2addr p3, p6

    add-float/2addr p1, p3

    div-float v1, p1, v3

    :cond_4
    invoke-static {p9}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-eqz p1, :cond_5

    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {p1, p9}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 p2, 0x3e800000    # 0.25f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    goto :goto_1

    :cond_5
    const/high16 p1, 0x40000000    # 2.0f

    :goto_1
    mul-float/2addr v1, p8

    mul-float/2addr v1, p1

    aput v1, p10, v2

    neg-float p0, p0

    mul-float/2addr p0, p8

    mul-float/2addr p0, p1

    aput p0, p10, v0

    return v0

    :cond_6
    :goto_2
    return v2
.end method
