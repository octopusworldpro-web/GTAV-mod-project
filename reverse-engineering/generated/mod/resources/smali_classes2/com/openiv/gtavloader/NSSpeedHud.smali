.class public final Lcom/openiv/gtavloader/NSSpeedHud;
.super Landroid/view/View;


# instance fields
.field private added:Z

.field private background:Z

.field private cyber0:Lcom/openiv/gtavloader/NSNeonRPM;

.field private cyber1:Lcom/openiv/gtavloader/NSCyberAmber;

.field private cyber2:Lcom/openiv/gtavloader/NSCyberPurple;

.field private cyber3:Lcom/openiv/gtavloader/NSCyberMatrix;

.field private cyber4:Lcom/openiv/gtavloader/NSAuroraDash;

.field private cyber5:Lcom/openiv/gtavloader/NSVioletCircuit;

.field private cyber7:Lcom/openiv/gtavloader/NSTechGreen;

.field private digitalNeon:Lcom/openiv/gtavloader/NSDigitalNeon;

.field private downX:F

.field private downY:F

.field private dragged:Z

.field private gear:Z

.field private mph:Z

.field private paint:Landroid/graphics/Paint;

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private prefs:Landroid/content/SharedPreferences;

.field private rect:Landroid/graphics/RectF;

.field private rpm:Z

.field private size:I

.field private slanted:Z

.field private speed:I

.field private startX:I

.field private startY:I

.field private style:I

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V
    .locals 8

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->wm:Landroid/view/WindowManager;

    const-string v0, "ns_speed_hud"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/openiv/gtavloader/NSSpeedHud;->readStyle(Landroid/content/SharedPreferences;)I

    move-result v2

    iput v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->style:I

    const-string v2, "ns_layout_slanted"

    const/4 v1, 0x0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    :cond_0
    iput-boolean v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->slanted:Z

    const-string v2, "ns_background"

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    :cond_1
    iput-boolean v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->background:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->mph:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->gear:Z

    iput-boolean v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rpm:Z

    const-string v2, "ns_size"

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->size:I

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    const/high16 v0, 0x42f00000    # 120.0f

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSSpeedHud;->nsScale(F)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSSpeedHud;->dp(F)I

    move-result v3

    const/high16 v0, 0x42b40000    # 90.0f

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSSpeedHud;->nsScale(F)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSSpeedHud;->dp(F)I

    move-result v4

    iget v5, p3, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v6, 0x128

    const/4 v7, -0x3

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x33

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p3, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    iput-object v0, v2, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const-string v0, "NS Speedometer"

    invoke-virtual {v2, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iput-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->params:Landroid/view/WindowManager$LayoutParams;

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v1, v3

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/openiv/gtavloader/NSSpeedHud;->dp(F)I

    move-result v3

    sub-int/2addr v1, v3

    iget-object v3, p0, Lcom/openiv/gtavloader/NSSpeedHud;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "x"

    invoke-interface {v3, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v1, v4

    const/high16 v4, 0x42c80000    # 100.0f

    invoke-direct {p0, v4}, Lcom/openiv/gtavloader/NSSpeedHud;->dp(F)I

    move-result v4

    sub-int/2addr v1, v4

    const-string v4, "y"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSSpeedHud;->clamp()V

    return-void
.end method

.method private applyDigitalLayout(Landroid/graphics/Canvas;)V
    .locals 2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->slanted:Z

    if-eqz v0, :cond_0

    const v0, 0x42700000    # 60.0f

    const v1, 0x42340000    # 45.0f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    const v0, 0x3f4ccccd    # 0.8f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    const v0, -0x416147ae    # -0.31f

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->skew(FF)V

    const v0, -0x3d900000    # -60.0f

    const v1, -0x3dcc0000    # -45.0f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_0
    return-void
.end method

.method private clamp()V
    .locals 5

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget-object v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->params:Landroid/view/WindowManager$LayoutParams;

    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v2, v3

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    return-void
.end method

.method private dp(F)I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private drawBlue(Landroid/graphics/Canvas;)V
    .locals 9

    move-object v0, p1

    iget-object v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v3, 0x41a80000    # 21.0f

    const/high16 v4, 0x41500000    # 13.0f

    const/high16 v5, 0x42c60000    # 99.0f

    const/high16 v6, 0x42b60000    # 91.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, -0x269c4621

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    move-object v3, v0

    move-object v4, v2

    const/high16 v5, 0x431b0000    # 155.0f

    const/high16 v6, 0x434d0000    # 205.0f

    const/4 v7, 0x0

    move-object v8, v1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x42000000    # 32.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->speed:I

    and-int/lit16 v2, v2, 0x3ff

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x42700000    # 60.0f

    const/high16 v4, 0x42640000    # 57.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "KM/H"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->speed:I

    ushr-int/lit8 v5, v4, 0xa

    and-int/lit8 v5, v5, 0xf

    const/4 v6, 0x0

    if-eq v5, v6, :cond_0

    add-int/lit8 v5, v5, -0x1

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    ushr-int/lit8 v4, v4, 0xe

    and-int/lit8 v4, v4, 0x7f

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x42700000    # 60.0f

    const/high16 v4, 0x42980000    # 76.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    return-void

    return-void

    return-void
.end method

.method private drawDigitalR53(Landroid/graphics/Canvas;)V
    .locals 5

    iget v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->style:I

    iget v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->speed:I

    iget-boolean v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->background:Z

    const/16 v3, 0x0

    if-ne v0, v3, :cond_1

    iget-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber0:Lcom/openiv/gtavloader/NSNeonRPM;

    if-nez v4, :cond_0

    new-instance v4, Lcom/openiv/gtavloader/NSNeonRPM;

    invoke-direct {v4}, Lcom/openiv/gtavloader/NSNeonRPM;-><init>()V

    iput-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber0:Lcom/openiv/gtavloader/NSNeonRPM;

    :cond_0
    invoke-virtual {v4, p1, v1, v2}, Lcom/openiv/gtavloader/NSNeonRPM;->render(Landroid/graphics/Canvas;IZ)V

    return-void

    :cond_1
    const/16 v3, 0x1

    if-ne v0, v3, :cond_3

    iget-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber1:Lcom/openiv/gtavloader/NSCyberAmber;

    if-nez v4, :cond_2

    new-instance v4, Lcom/openiv/gtavloader/NSCyberAmber;

    invoke-direct {v4}, Lcom/openiv/gtavloader/NSCyberAmber;-><init>()V

    iput-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber1:Lcom/openiv/gtavloader/NSCyberAmber;

    :cond_2
    invoke-virtual {v4, p1, v1, v2}, Lcom/openiv/gtavloader/NSCyberAmber;->render(Landroid/graphics/Canvas;IZ)V

    return-void

    :cond_3
    const/16 v3, 0x2

    if-ne v0, v3, :cond_5

    iget-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber2:Lcom/openiv/gtavloader/NSCyberPurple;

    if-nez v4, :cond_4

    new-instance v4, Lcom/openiv/gtavloader/NSCyberPurple;

    invoke-direct {v4}, Lcom/openiv/gtavloader/NSCyberPurple;-><init>()V

    iput-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber2:Lcom/openiv/gtavloader/NSCyberPurple;

    :cond_4
    invoke-virtual {v4, p1, v1, v2}, Lcom/openiv/gtavloader/NSCyberPurple;->render(Landroid/graphics/Canvas;IZ)V

    return-void

    :cond_5
    const/16 v3, 0x3

    if-ne v0, v3, :cond_7

    iget-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber3:Lcom/openiv/gtavloader/NSCyberMatrix;

    if-nez v4, :cond_6

    new-instance v4, Lcom/openiv/gtavloader/NSCyberMatrix;

    invoke-direct {v4}, Lcom/openiv/gtavloader/NSCyberMatrix;-><init>()V

    iput-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber3:Lcom/openiv/gtavloader/NSCyberMatrix;

    :cond_6
    invoke-virtual {v4, p1, v1, v2}, Lcom/openiv/gtavloader/NSCyberMatrix;->render(Landroid/graphics/Canvas;IZ)V

    return-void

    :cond_7
    const/16 v3, 0x4

    if-ne v0, v3, :cond_9

    iget-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber4:Lcom/openiv/gtavloader/NSAuroraDash;

    if-nez v4, :cond_8

    new-instance v4, Lcom/openiv/gtavloader/NSAuroraDash;

    invoke-direct {v4}, Lcom/openiv/gtavloader/NSAuroraDash;-><init>()V

    iput-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber4:Lcom/openiv/gtavloader/NSAuroraDash;

    :cond_8
    invoke-virtual {v4, p1, v1, v2}, Lcom/openiv/gtavloader/NSAuroraDash;->render(Landroid/graphics/Canvas;IZ)V

    return-void

    :cond_9
    const/16 v3, 0x5

    if-ne v0, v3, :cond_b

    iget-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber5:Lcom/openiv/gtavloader/NSVioletCircuit;

    if-nez v4, :cond_a

    new-instance v4, Lcom/openiv/gtavloader/NSVioletCircuit;

    invoke-direct {v4}, Lcom/openiv/gtavloader/NSVioletCircuit;-><init>()V

    iput-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber5:Lcom/openiv/gtavloader/NSVioletCircuit;

    :cond_a
    invoke-virtual {v4, p1, v1, v2}, Lcom/openiv/gtavloader/NSVioletCircuit;->render(Landroid/graphics/Canvas;IZ)V

    return-void

    :cond_b
    const/16 v3, 0x6

    if-ne v0, v3, :cond_d

    iget-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->digitalNeon:Lcom/openiv/gtavloader/NSDigitalNeon;

    if-nez v4, :cond_c

    new-instance v4, Lcom/openiv/gtavloader/NSDigitalNeon;

    invoke-direct {v4}, Lcom/openiv/gtavloader/NSDigitalNeon;-><init>()V

    iput-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->digitalNeon:Lcom/openiv/gtavloader/NSDigitalNeon;

    :cond_c
    invoke-virtual {v4, p1, v1, v2}, Lcom/openiv/gtavloader/NSDigitalNeon;->render(Landroid/graphics/Canvas;IZ)V

    return-void

    :cond_d
    const/16 v3, 0x7

    if-ne v0, v3, :cond_f

    iget-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber7:Lcom/openiv/gtavloader/NSTechGreen;

    if-nez v4, :cond_e

    new-instance v4, Lcom/openiv/gtavloader/NSTechGreen;

    invoke-direct {v4}, Lcom/openiv/gtavloader/NSTechGreen;-><init>()V

    iput-object v4, p0, Lcom/openiv/gtavloader/NSSpeedHud;->cyber7:Lcom/openiv/gtavloader/NSTechGreen;

    :cond_e
    invoke-virtual {v4, p1, v1, v2}, Lcom/openiv/gtavloader/NSTechGreen;->render(Landroid/graphics/Canvas;IZ)V

    return-void

    :cond_f
    return-void
.end method

.method private drawExtraR54(Landroid/graphics/Canvas;)V
    .locals 12

    move-object v0, p1

    iget-object v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->paint:Landroid/graphics/Paint;

    iget v10, p0, Lcom/openiv/gtavloader/NSSpeedHud;->speed:I

    iget v9, p0, Lcom/openiv/gtavloader/NSSpeedHud;->style:I

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-boolean v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->background:Z

    if-eqz v2, :cond_0

    const v2, -0x26e8dfd8

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x40400000    # 3.0f

    const v4, 0x41000000    # 8.0f

    const v5, 0x42ea0000    # 117.0f

    const v6, 0x42a80000    # 84.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x40e00000    # 7.0f

    const v4, 0x40e00000    # 7.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_0
    const/4 v2, 0x4

    if-ne v9, v2, :cond_c

    const v2, -0x342a1f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const-string v8, "KM/H"

    const v2, 0x41000000    # 8.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x42140000    # 37.0f

    const v4, 0x426c0000    # 59.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v8, "GEAR"

    const v2, 0x40e00000    # 7.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x42c20000    # 97.0f

    const v4, 0x426c0000    # 59.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v8, "RPM"

    const v2, 0x40c00000    # 6.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x41600000    # 14.0f

    const v4, 0x42940000    # 74.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_1

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x1

    if-lt v2, v3, :cond_1

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_1
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x41e80000    # 29.0f

    const v4, 0x42880000    # 68.0f

    const v5, 0x420c0000    # 35.0f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_2

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0xb

    if-lt v2, v3, :cond_2

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_2
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42146666    # 37.1f

    const v4, 0x42880000    # 68.0f

    const v5, 0x422c6666    # 43.1f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_3

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x15

    if-lt v2, v3, :cond_3

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_3
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x4234cccd    # 45.2f

    const v4, 0x42880000    # 68.0f

    const v5, 0x424ccccd    # 51.2f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_4

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_4

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_4
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42553333    # 53.3f

    const v4, 0x42880000    # 68.0f

    const v5, 0x426d3333    # 59.3f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_5

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x29

    if-lt v2, v3, :cond_5

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_5
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x4275999a    # 61.4f

    const v4, 0x42880000    # 68.0f

    const v5, 0x4286cccd    # 67.4f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_6

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x33

    if-lt v2, v3, :cond_6

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_6
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x428b0000    # 69.5f

    const v4, 0x42880000    # 68.0f

    const v5, 0x42970000    # 75.5f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_7

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x3d

    if-lt v2, v3, :cond_7

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_7
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x429b3333    # 77.6f

    const v4, 0x42880000    # 68.0f

    const v5, 0x42a73333    # 83.6f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_8

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x47

    if-lt v2, v3, :cond_8

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_8
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42ab6666    # 85.7f

    const v4, 0x42880000    # 68.0f

    const v5, 0x42b76666    # 91.7f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_9

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x51

    if-lt v2, v3, :cond_9

    const v2, -0x48e7b

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_9
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42bb999a    # 93.8f

    const v4, 0x42880000    # 68.0f

    const v5, 0x42c7999a    # 99.8f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_a

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x5b

    if-lt v2, v3, :cond_a

    const v2, -0x48e7b

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_a
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42cbcccd    # 101.9f

    const v4, 0x42880000    # 68.0f

    const v5, 0x42d7cccd    # 107.9f

    const v6, 0x42980000    # 76.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    and-int/lit16 v2, v10, 0x3ff

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const v2, 0x42000000    # 32.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x42140000    # 37.0f

    const v4, 0x42400000    # 48.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v2, -0x822c04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_b

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    :cond_b
    const-string v8, "-"

    :goto_0
    const v2, 0x41b80000    # 23.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x42c20000    # 97.0f

    const v4, 0x42400000    # 48.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_c
    const v2, -0x162a01

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const-string v8, "RPM"

    const v2, 0x40e00000    # 7.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x41600000    # 14.0f

    const v4, 0x41a00000    # 20.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v8, "KM/H"

    const v2, 0x41000000    # 8.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x42700000    # 60.0f

    const v4, 0x42960000    # 75.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v8, "GEAR"

    const v2, 0x40c00000    # 6.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x42d00000    # 104.0f

    const v4, 0x42400000    # 48.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_d

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x1

    if-lt v2, v3, :cond_d

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_d
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x41000000    # 8.0f

    const v4, 0x41af3333    # 21.9f

    const v5, 0x41800000    # 16.0f

    const v6, 0x41ef3333    # 29.9f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_e

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0xb

    if-lt v2, v3, :cond_e

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_e
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x41940000    # 18.5f

    const v4, 0x41bd999a    # 23.7f

    const v5, 0x41d40000    # 26.5f

    const v6, 0x41fd999a    # 31.7f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_f

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x15

    if-lt v2, v3, :cond_f

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_f
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x41e80000    # 29.0f

    const v4, 0x41cc0000    # 25.5f

    const v5, 0x42140000    # 37.0f

    const v6, 0x42060000    # 33.5f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_10

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_10

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_10
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x421e0000    # 39.5f

    const v4, 0x41da6666    # 27.3f

    const v5, 0x423e0000    # 47.5f

    const v6, 0x420d3333    # 35.3f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_11

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x29

    if-lt v2, v3, :cond_11

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_11
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42480000    # 50.0f

    const v4, 0x41e8cccd    # 29.1f

    const v5, 0x42680000    # 58.0f

    const v6, 0x42146666    # 37.1f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_12

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x33

    if-lt v2, v3, :cond_12

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_12
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42720000    # 60.5f

    const v4, 0x41e8cccd    # 29.1f

    const v5, 0x42890000    # 68.5f

    const v6, 0x42146666    # 37.1f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_13

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x3d

    if-lt v2, v3, :cond_13

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_13
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x428e0000    # 71.0f

    const v4, 0x41da6666    # 27.3f

    const v5, 0x429e0000    # 79.0f

    const v6, 0x420d3333    # 35.3f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_14

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x47

    if-lt v2, v3, :cond_14

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_14
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42a30000    # 81.5f

    const v4, 0x41cc0000    # 25.5f

    const v5, 0x42b30000    # 89.5f

    const v6, 0x42060000    # 33.5f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_15

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x51

    if-lt v2, v3, :cond_15

    const v2, -0x48e7b

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_15
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42b80000    # 92.0f

    const v4, 0x41bd999a    # 23.7f

    const v5, 0x42c80000    # 100.0f

    const v6, 0x41fd999a    # 31.7f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0xad9f93

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_16

    ushr-int/lit8 v2, v10, 0xe

    and-int/lit8 v2, v2, 0x7f

    const/16 v3, 0x5b

    if-lt v2, v3, :cond_16

    const v2, -0x48e7b

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_16
    iget-object v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->rect:Landroid/graphics/RectF;

    const v3, 0x42cd0000    # 102.5f

    const v4, 0x41af3333    # 21.9f

    const v5, 0x42dd0000    # 110.5f

    const v6, 0x41ef3333    # 29.9f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    const v3, 0x3f800000    # 1.0f

    const v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    and-int/lit16 v2, v10, 0x3ff

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const v2, 0x42000000    # 32.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x425c0000    # 55.0f

    const v4, 0x42800000    # 64.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v2, -0x3f7b04

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    ushr-int/lit8 v2, v10, 0xa

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_17

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_17
    const-string v8, "-"

    :goto_1
    const v2, 0x41b80000    # 23.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, 0x42d00000    # 104.0f

    const v4, 0x42840000    # 66.0f

    invoke-virtual {v0, v8, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private isDrag(Landroid/view/MotionEvent;)Z
    .locals 5

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->dragged:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->downX:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget v3, p0, Lcom/openiv/gtavloader/NSSpeedHud;->downY:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, v2

    add-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v2

    cmpl-float v3, v1, v2

    if-lez v3, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->dragged:Z

    :cond_0
    return v0
.end method

.method private nextStyle()V
    .locals 4

    iget v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->style:I

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->style:I

    iget-object v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ns_style_r53"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v2, v1, Lcom/openiv/gtavloader/NSMenuService;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v1}, Lcom/openiv/gtavloader/NSMenuService;->nsHudRefreshLabels()V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private nsScale(F)F
    .locals 2

    iget v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->size:I

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const v0, 0x3fa00000    # 1.25f

    mul-float/2addr p1, v0

    goto :goto_0

    :cond_0
    const v0, 0x3f400000    # 0.75f

    mul-float/2addr p1, v0

    :cond_1
    :goto_0
    return p1
.end method

.method public static readStyle(Landroid/content/SharedPreferences;)I
    .locals 3

    const-string v0, "ns_style_r53"

    const/4 v1, -0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_0

    rem-int/lit8 v0, v0, 0x8

    return v0

    :cond_0
    const-string v0, "speedo_classic_blue_v30r3"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v2, 0x5

    if-ne v0, v2, :cond_2

    const/4 v0, 0x2

    return v0

    :cond_2
    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    return v2

    :cond_3
    return v1
.end method


# virtual methods
.method public hide()V
    .locals 2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->added:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->added:Z

    :try_start_0
    iget-object v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, p0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v2, 0x42f00000    # 120.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x42b40000    # 90.0f

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSSpeedHud;->applyDigitalLayout(Landroid/graphics/Canvas;)V

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSSpeedHud;->drawDigitalR53(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->params:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->dragged:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->downY:F

    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->startX:I

    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->startY:I

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSSpeedHud;->isDrag(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->downX:F

    sub-float/2addr v0, v2

    float-to-int v0, v0

    iget v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->startX:I

    add-int/2addr v0, v2

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->downY:F

    sub-float/2addr v0, v2

    float-to-int v0, v0

    iget v2, p0, Lcom/openiv/gtavloader/NSSpeedHud;->startY:I

    add-int/2addr v0, v2

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSSpeedHud;->clamp()V

    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSSpeedHud;->isDrag(Landroid/view/MotionEvent;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSSpeedHud;->nextStyle()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "x"

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "y"

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public show(I)V
    .locals 3

    move v0, p1

    nop

    iput v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->speed:I

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->added:Z

    if-nez v0, :cond_0

    :try_start_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSSpeedHud;->clamp()V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSSpeedHud;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSSpeedHud;->added:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :catch_0
    move-exception v0

    const-string v1, "NSSpeedHud"

    const-string v2, "Unable to attach speedometer window"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
