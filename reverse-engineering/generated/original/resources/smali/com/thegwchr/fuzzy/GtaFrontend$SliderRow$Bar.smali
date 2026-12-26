.class final Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;
.super Landroid/view/View;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bar"
.end annotation


# instance fields
.field enabled:Z

.field fraction:F

.field private final paint:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field selected:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->enabled:Z

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->paint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->rect:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->paint:Landroid/graphics/Paint;

    iget-boolean v3, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->selected:Z

    if-eqz v3, :cond_0

    const v3, -0x424243

    goto :goto_0

    :cond_0
    const v3, -0xc5c5c6

    :goto_0
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->rect:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->rect:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->paint:Landroid/graphics/Paint;

    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->enabled:Z

    if-nez v4, :cond_1

    const v4, -0x656566

    goto :goto_1

    :cond_1
    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->selected:Z

    if-eqz v4, :cond_2

    const/high16 v4, -0x1000000

    goto :goto_1

    :cond_2
    const/4 v4, -0x1

    :goto_1
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->rect:Landroid/graphics/RectF;

    iget v4, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->fraction:F

    mul-float/2addr v0, v4

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->rect:Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Bar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method
