.class public Lcom/thegwchr/fuzzy/NSSplitLanding;
.super Landroid/view/View;


# instance fields
.field private epoch:J

.field private host:Lcom/thegwchr/fuzzy/LauncherActivity;

.field private last:J

.field private paint:Landroid/graphics/Paint;

.field private path:Landroid/graphics/Path;

.field private rect:Landroid/graphics/RectF;

.field private sandbox:Ljava/util/List;

.field private selected:I

.field private selectedAt:J

.field private story:Ljava/util/List;

.field private titleSandbox:Landroid/graphics/Bitmap;

.field private titleStory:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Ljava/util/List;)V
    .locals 3

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->story:Ljava/util/List;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->sandbox:Ljava/util/List;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->path:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->rect:Landroid/graphics/RectF;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->epoch:J

    const-string v0, "launcher/ns_titles/story.png"

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSSplitLanding;->loadTitle(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->titleStory:Landroid/graphics/Bitmap;

    const-string v0, "launcher/ns_titles/sandbox.png"

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSSplitLanding;->loadTitle(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->titleSandbox:Landroid/graphics/Bitmap;

    const-string v0, "Story left, Sandbox right"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;ZFI)V
    .locals 9

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v0

    div-float/2addr v4, v2

    div-float v5, v1, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const v5, 0x3d4ccccd    # 0.05f

    mul-float/2addr v5, p4

    const v6, 0x3f851eb8    # 1.04f

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/NSSplitLanding;->zoom(Z)F

    move-result v5

    mul-float/2addr v4, v5

    mul-float/2addr v2, v4

    mul-float/2addr v3, v4

    const v4, 0x3e8f5c29    # 0.28f

    if-eqz p3, :cond_0

    const v4, 0x3f3851ec    # 0.72f

    :cond_0
    mul-float/2addr v4, v0

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v2, v5

    sub-float v7, v4, v6

    sub-float v6, v1, v3

    div-float/2addr v6, v5

    add-float/2addr v2, v7

    add-float/2addr v3, v6

    iget-object v8, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->rect:Landroid/graphics/RectF;

    invoke-virtual {v8, v7, v6, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v8, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method private cycle(Landroid/graphics/Canvas;Ljava/util/List;ZJ)V
    .locals 9

    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_1

    const-wide/16 v0, 0x1f40

    if-eqz p3, :cond_0

    const-wide/16 v0, 0x2af8

    const-wide/16 v2, 0xa8c

    add-long/2addr p4, v2

    :cond_0
    div-long v2, p4, v0

    long-to-int v6, v2

    rem-int/2addr v6, v7

    rem-long v2, p4, v0

    long-to-float v8, v2

    long-to-float v0, v0

    div-float/2addr v8, v0

    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move v4, v8

    const/16 v5, 0xff

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/NSSplitLanding;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;ZFI)V

    const v0, 0x3f600000    # 0.875f

    cmpl-float v1, v8, v0

    if-lez v1, :cond_1

    sub-float/2addr v8, v0

    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr v8, v0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v8, v0

    float-to-int v5, v8

    add-int/lit8 v6, v6, 0x1

    rem-int/2addr v6, v7

    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/NSSplitLanding;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;ZFI)V

    :cond_1
    return-void
.end method

.method private descLine(Landroid/graphics/Canvas;Ljava/lang/String;FF)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    const v2, 0x3dae147b    # 0.085f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawTitle(Landroid/graphics/Canvas;Z)V
    .locals 10

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->titleStory:Landroid/graphics/Bitmap;

    const v1, 0x3e851eb8    # 0.26f

    const v2, 0x3ecccccd    # 0.4f

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->titleSandbox:Landroid/graphics/Bitmap;

    const v1, 0x3f4147ae    # 0.755f

    const v2, 0x3edc28f6    # 0.43f

    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    mul-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    mul-float/2addr v4, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v2, v6

    div-float/2addr v4, v6

    sub-float v3, v1, v2

    add-float/2addr v1, v2

    sub-float v6, v5, v4

    add-float/2addr v5, v4

    iget-object v7, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->rect:Landroid/graphics/RectF;

    invoke-virtual {v7, v3, v6, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v8, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->paint:Landroid/graphics/Paint;

    const/16 v9, 0xff

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v8}, Landroid/graphics/Paint;->clearShadowLayer()V

    const/4 v9, 0x0

    invoke-virtual {p1, v0, v9, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->paint:Landroid/graphics/Paint;

    const-string v2, "STORY MODE"

    const v3, -0x44db

    if-eqz p2, :cond_2

    const-string v2, "SANDBOX MODE"

    const v3, -0x10b7eb

    :cond_2
    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    const v4, 0x3d3851ec    # 0.045f

    mul-float/2addr v4, v3

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3ee147ae    # 0.44f

    mul-float/2addr v3, v4

    invoke-virtual {p1, v2, v1, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private labels(Landroid/graphics/Canvas;Z)V
    .locals 12

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/NSSplitLanding;->drawTitle(Landroid/graphics/Canvas;Z)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3e8ccccd    # 0.275f

    const-string v4, "Experience the original GTA V campaign."

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "DLC mods and selected trainer features"

    invoke-static/range {v7 .. v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v10, "are disabled to improve mission stability."

    invoke-static/range {v10 .. v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz p2, :cond_0

    const v2, 0x3f466666    # 0.775f

    const-string v4, "Explore Los Santos with full freedom."

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "DLC mods and trainer features"

    invoke-static/range {v7 .. v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v10, "are available using a separate save file."

    invoke-static/range {v10 .. v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_0
    mul-float/2addr v2, v8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v5, -0x41b33333    # -0.2f

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextSkewX(F)V

    const v5, 0x3d4ccccd    # 0.05f

    mul-float/2addr v5, v1

    const v6, 0x3cbc6a7f    # 0.023f

    mul-float/2addr v6, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const v9, 0x3ecf5c29    # 0.405f

    mul-float/2addr v9, v8

    cmpg-float v11, v6, v9

    if-lez v11, :cond_1

    div-float/2addr v9, v6

    mul-float/2addr v5, v9

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_1
    const v5, 0x3ccccccd    # 0.025f

    mul-float/2addr v5, v8

    const v6, 0x3f266666    # 0.65f

    mul-float/2addr v6, v1

    invoke-direct {p0, p1, v4, v2, v6}, Lcom/thegwchr/fuzzy/NSSplitLanding;->descLine(Landroid/graphics/Canvas;Ljava/lang/String;FF)V

    sub-float/2addr v2, v5

    const v6, 0x3f39999a    # 0.725f

    mul-float/2addr v6, v1

    invoke-direct {p0, p1, v7, v2, v6}, Lcom/thegwchr/fuzzy/NSSplitLanding;->descLine(Landroid/graphics/Canvas;Ljava/lang/String;FF)V

    sub-float/2addr v2, v5

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v1

    invoke-direct {p0, p1, v10, v2, v6}, Lcom/thegwchr/fuzzy/NSSplitLanding;->descLine(Landroid/graphics/Canvas;Ljava/lang/String;FF)V

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextSkewX(F)V

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void
.end method

.method private loadTitle(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method private pane(Landroid/graphics/Canvas;Ljava/util/List;ZJ)V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f147ae1    # 0.58f

    mul-float/2addr v3, v1

    const v4, 0x3ed70a3d    # 0.42f

    mul-float/2addr v4, v1

    const/4 v5, 0x0

    if-nez p3, :cond_0

    invoke-virtual {v0, v5, v5}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    invoke-direct/range {p0 .. p5}, Lcom/thegwchr/fuzzy/NSSplitLanding;->cycle(Landroid/graphics/Canvas;Ljava/util/List;ZJ)V

    const v1, 0x55000000

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    invoke-direct {p0, p1, p3}, Lcom/thegwchr/fuzzy/NSSplitLanding;->labels(Landroid/graphics/Canvas;Z)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private zoom(Z)F
    .locals 6

    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selected:I

    add-int/lit8 v2, p1, 0x1

    if-ne v1, v2, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selectedAt:J

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x43b40000    # 360.0f

    div-float/2addr v1, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float v2, v0, v1

    mul-float/2addr v2, v2

    sub-float v1, v0, v2

    const v2, 0x3e2e147b    # 0.17f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    :cond_0
    return v0
.end method


# virtual methods
.method public launchSelected(Z)V
    .locals 2

    iget v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selected:I

    add-int/lit8 v1, p1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsPlaySplit(Z)V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    const v0, -0xeeeeef

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selected:I

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selectedAt:J

    sub-long v2, v4, v0

    const-wide/16 v4, 0x4b0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    const/4 v6, 0x0

    iput v6, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selected:I

    add-long v4, v0, v2

    goto :goto_0

    :cond_0
    move-wide v4, v0

    :cond_1
    :goto_0
    iget-wide v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->epoch:J

    sub-long/2addr v4, v0

    move-object v0, p0

    move-object v1, p1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->story:Ljava/util/List;

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/NSSplitLanding;->pane(Landroid/graphics/Canvas;Ljava/util/List;ZJ)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->sandbox:Ljava/util/List;

    const/4 v3, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/NSSplitLanding;->pane(Landroid/graphics/Canvas;Ljava/util/List;ZJ)V

    move-object v0, p1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v1

    const v2, 0x3f147ae1    # 0.58f

    mul-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->paint:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40400000    # 3.0f

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_2

    const-wide/16 v0, 0x28

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->postInvalidateDelayed(J)V

    :cond_2
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->last:J

    sub-long v4, v2, v4

    const-wide/16 v0, 0x3e8

    cmp-long v6, v4, v0

    if-ltz v6, :cond_1

    iput-wide v2, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->last:J

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v1

    const v1, 0x3f147ae1    # 0.58f

    sub-float/2addr v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v1, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    add-int/lit8 v0, v1, 0x1

    iput v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selected:I

    iput-wide v2, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selectedAt:J

    new-instance v0, Lcom/thegwchr/fuzzy/NSSplitLaunch;

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/NSSplitLaunch;-><init>(Lcom/thegwchr/fuzzy/NSSplitLanding;Z)V

    const-wide/16 v2, 0x168

    invoke-virtual {p0, v0, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/thegwchr/fuzzy/NSSplitLanding;->selected:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method
