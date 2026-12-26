.class final Lcom/thegwchr/fuzzy/GtaFrontend;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/GtaFrontend$Row;,
        Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;,
        Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;,
        Lcom/thegwchr/fuzzy/GtaFrontend$PadFocus;,
        Lcom/thegwchr/fuzzy/GtaFrontend$Choice;,
        Lcom/thegwchr/fuzzy/GtaFrontend$Builder;,
        Lcom/thegwchr/fuzzy/GtaFrontend$Shown;
    }
.end annotation


# static fields
.field static final ACCENT:I = -0xd29147

.field static final ALERT:I = -0xf37b0

.field static final BACKDROP:I = -0x1a000000

.field static final BAR_EMPTY:I = -0xc5c5c6

.field static final DIM:I = -0x656566

.field static final PAD_COLUMN:Ljava/lang/String; = "pad-column"

.field static final PANEL:I = -0x38000000

.field static final PILL_TAG:Ljava/lang/String; = "pad:"

.field static final ROW:I = -0x60000000

.field static final ROW_SELECTED:I = -0x1

.field static final TEXT:I = -0x1

.field static final TEXT_SELECTED:I = -0x1000000

.field private static s_ActiveColumn:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final s_ColumnFocus:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final s_ConsumedDowns:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final s_PadIcons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static s_PadLook:Z

.field private static final s_PillGaps:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final s_Pills:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static s_ReturnRow:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/thegwchr/fuzzy/GtaFrontend$Row;",
            ">;"
        }
    .end annotation
.end field

.field private static s_StickX:I

.field private static s_StickY:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_Pills:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PillGaps:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadIcons:Ljava/util/Map;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ConsumedDowns:Ljava/util/Set;

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ActiveColumn:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ReturnRow:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ColumnFocus:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activeColumn()Landroid/view/View;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ActiveColumn:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method static addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_0
    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static answerGlyphs(I)[Ljava/lang/String;
    .locals 4

    const-string v0, "X"

    const-string v1, "Y"

    const-string v2, "A"

    const-string v3, "B"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-array v1, p0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p0, :cond_1

    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v2, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private static applyLook(Landroid/view/View;Ljava/lang/String;)V
    .locals 12

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sget-boolean v4, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadLook:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->padIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v5

    :goto_0
    const/4 v6, 0x0

    if-eqz v4, :cond_1

    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-direct {v7, v8, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v6, v6, v3, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_1

    :cond_1
    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->glyphDisc(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7, v6, v6, v3, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_1
    sget-boolean v3, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadLook:Z

    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v9, 0x40c00000    # 6.0f

    if-eqz v3, :cond_2

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v3, -0x38000000    # -131072.0f

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0, v8}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v0, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v0, v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {p0, v2, v3, v10, v9}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_2

    :cond_2
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v10, -0x2febebec

    invoke-virtual {v3, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v0, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v10

    const v11, 0x30ffffff

    invoke-virtual {v3, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0, v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v0, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {p0, v2, v9, v10, v3}, Landroid/view/View;->setPadding(IIII)V

    :goto_2
    instance-of v2, p0, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_5

    move-object v2, p0

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/TextView;

    if-eqz v3, :cond_5

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v4, :cond_3

    const-string p1, ""

    :cond_3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v4, :cond_4

    goto :goto_3

    :cond_4
    invoke-static {}, Lcom/thegwchr/fuzzy/GtaFrontend;->discBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    :goto_3
    invoke-virtual {v0, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    :cond_5
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_6

    move-object p1, p0

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v7, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0, v8}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    :cond_6
    :goto_4
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_9

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PillGaps:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_7

    iget v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    sget-boolean v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadLook:Z

    if-eqz v0, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_5
    iget v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-eq v0, v6, :cond_9

    iput v6, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    return-void
.end method

.method private static collectColumns(Landroid/view/View;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "pad-column"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->collectColumns(Landroid/view/View;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private static collectRows(Landroid/view/View;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/GtaFrontend$Row;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    instance-of v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    check-cast p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->collectRows(Landroid/view/View;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method static columnOf(Landroid/view/View;)Landroid/view/View;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :goto_0
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "pad-column"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static description(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .locals 5

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, -0x38000000    # -131072.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {p1, v2, v4, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 p0, 0x0

    const v0, 0x3f933333    # 1.15f

    invoke-virtual {p1, p0, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object p1
.end method

.method private static discBackground()Landroid/graphics/drawable/Drawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v1, -0x19191a

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method static dispatchKey(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .locals 5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ConsumedDowns:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->padFocus(Landroid/view/View;)V

    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getSource()I

    move-result v1

    and-int/lit16 v3, v1, 0x401

    const/16 v4, 0x401

    if-eq v3, v4, :cond_3

    const/16 v3, 0x201

    and-int/2addr v1, v3

    if-eq v1, v3, :cond_3

    invoke-static {v0}, Landroid/view/KeyEvent;->isGamepadButton(I)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    invoke-static {v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->setPadLook(Z)V

    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->handleKey(Landroid/view/View;II)Z

    move-result p0

    if-eqz p0, :cond_5

    sget-object p1, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ConsumedDowns:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_5
    return p0
.end method

.method static dispatchMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    const v1, 0x1000010

    and-int/2addr v0, v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->setPadLook(Z)V

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    const/16 v3, 0xf

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->pick(FF)F

    move-result v1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/16 v4, 0x10

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    invoke-static {v3, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->pick(FF)F

    move-result p1

    const v3, -0x40e66666    # -0.6f

    cmpg-float v4, v1, v3

    const v5, 0x3f19999a    # 0.6f

    const/4 v6, -0x1

    if-gez v4, :cond_1

    move v1, v6

    goto :goto_0

    :cond_1
    cmpl-float v1, v1, v5

    if-lez v1, :cond_2

    move v1, v0

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    cmpg-float v3, p1, v3

    if-gez v3, :cond_3

    move v0, v6

    goto :goto_1

    :cond_3
    cmpl-float p1, p1, v5

    if-lez p1, :cond_4

    goto :goto_1

    :cond_4
    move v0, v2

    :goto_1
    sget p1, Lcom/thegwchr/fuzzy/GtaFrontend;->s_StickY:I

    if-eq v0, p1, :cond_6

    if-eqz v0, :cond_6

    if-gez v0, :cond_5

    const/16 p1, 0x13

    goto :goto_2

    :cond_5
    const/16 p1, 0x14

    :goto_2
    invoke-static {p0, p1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->handleKey(Landroid/view/View;II)Z

    move-result p1

    goto :goto_3

    :cond_6
    move p1, v2

    :goto_3
    sget v3, Lcom/thegwchr/fuzzy/GtaFrontend;->s_StickX:I

    if-eq v1, v3, :cond_8

    if-eqz v1, :cond_8

    if-gez v1, :cond_7

    const/16 v3, 0x15

    goto :goto_4

    :cond_7
    const/16 v3, 0x16

    :goto_4
    invoke-static {p0, v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->handleKey(Landroid/view/View;II)Z

    move-result p0

    or-int/2addr p1, p0

    :cond_8
    sput v1, Lcom/thegwchr/fuzzy/GtaFrontend;->s_StickX:I

    sput v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_StickY:I

    return p1

    :cond_9
    :goto_5
    return v2
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static enterColumn(Landroid/view/View;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)Z
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->collectRows(Landroid/view/View;Ljava/util/List;)V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v2

    :cond_1
    if-ge v4, v3, :cond_2

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-boolean v6, v5, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-eqz v6, :cond_1

    move-object v1, v5

    :cond_2
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ReturnRow:Ljava/lang/ref/WeakReference;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->setActiveColumn(Landroid/view/View;)V

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V

    iget-boolean p0, v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-nez p0, :cond_3

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->highlight(Ljava/util/List;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    goto :goto_0

    :cond_3
    new-instance p0, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-direct {p0, v2, v2, p1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, p0, v2}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static findShown(Landroid/view/View;Ljava/lang/Object;)Landroid/view/View;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_3

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->findShown(Landroid/view/View;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method static flat(I)Landroid/graphics/drawable/Drawable;
    .locals 1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, p0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object v0
.end method

.method static font(Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameUiFont;->get(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method static glyphDisc(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v1

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    new-instance v1, Lcom/thegwchr/fuzzy/GtaFrontend$3;

    invoke-direct {v1, p0, p1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$3;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 p0, 0x0

    invoke-virtual {v1, p0, p0, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-object v1
.end method

.method private static handleKey(Landroid/view/View;II)Z
    .locals 13

    invoke-virtual {p0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/EditText;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->collectColumns(Landroid/view/View;Ljava/util/List;)V

    sget-object v3, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ActiveColumn:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    :cond_0
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v3, v4

    goto :goto_0

    :cond_1
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    :cond_2
    :goto_0
    const/4 v6, -0x1

    if-nez v3, :cond_3

    move v7, v6

    goto :goto_1

    :cond_3
    invoke-interface {v2, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v7

    :goto_1
    const/4 v8, 0x4

    const/4 v9, 0x1

    if-eq p1, v8, :cond_24

    const/16 v8, 0x52

    if-eq p1, v8, :cond_22

    const/16 v8, 0x61

    if-eq p1, v8, :cond_24

    const/16 v10, 0x6c

    if-eq p1, v10, :cond_22

    const/16 v10, 0x63

    if-eq p1, v10, :cond_20

    const/16 v10, 0x64

    if-eq p1, v10, :cond_1e

    const/16 v10, 0x66

    if-eq p1, v10, :cond_1c

    const/16 v10, 0x67

    if-eq p1, v10, :cond_1a

    if-eqz v1, :cond_4

    return v5

    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    move-object v3, p0

    :goto_2
    invoke-static {v3, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->collectRows(Landroid/view/View;Ljava/util/List;)V

    if-ltz v7, :cond_6

    add-int/lit8 v3, v7, 0x1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v10

    if-ge v3, v10, :cond_6

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    goto :goto_3

    :cond_6
    move-object v2, v4

    :goto_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v10, v5

    :cond_7
    if-ge v10, v3, :cond_8

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-boolean v12, v11, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-eqz v12, :cond_7

    move-object v4, v11

    :cond_8
    const/16 v3, 0x42

    const/16 v10, 0x60

    if-eq p1, v3, :cond_13

    if-eq p1, v10, :cond_13

    packed-switch p1, :pswitch_data_0

    return v5

    :pswitch_0
    const/16 p2, 0x15

    if-ne p1, p2, :cond_9

    goto :goto_4

    :cond_9
    move v6, v9

    :goto_4
    instance-of p1, v4, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    if-eqz p1, :cond_a

    check-cast v4, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    invoke-virtual {v4, v6}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->step(I)V

    return v9

    :cond_a
    instance-of p1, v4, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    if-eqz p1, :cond_b

    check-cast v4, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    invoke-virtual {v4, v6}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->nudge(I)V

    return v9

    :cond_b
    if-lez v6, :cond_c

    if-eqz v2, :cond_c

    if-eqz v4, :cond_c

    invoke-static {v2, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->enterColumn(Landroid/view/View;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)Z

    move-result p0

    return p0

    :cond_c
    if-gez v6, :cond_d

    if-lez v7, :cond_d

    invoke-static {p0, v8, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->handleKey(Landroid/view/View;II)Z

    move-result p0

    return p0

    :cond_d
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v9

    return p0

    :pswitch_1
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_e

    return v5

    :cond_e
    if-nez v4, :cond_f

    move p0, v6

    goto :goto_5

    :cond_f
    invoke-interface {v1, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    :goto_5
    if-gez p0, :cond_10

    goto :goto_7

    :cond_10
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr p2, v9

    const/16 v0, 0x13

    if-ne p1, v0, :cond_11

    goto :goto_6

    :cond_11
    move v6, v9

    :goto_6
    add-int/2addr v6, p0

    invoke-static {p2, v6}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result v5

    :goto_7
    if-eq v5, p0, :cond_12

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-static {v1, p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->highlight(Ljava/util/List;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    :cond_12
    return v9

    :cond_13
    :pswitch_2
    if-lez p2, :cond_14

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v9

    return p0

    :cond_14
    if-eqz v4, :cond_15

    invoke-virtual {v4}, Landroid/view/View;->hasOnClickListeners()Z

    move-result p2

    if-eqz p2, :cond_15

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V

    invoke-virtual {v4}, Landroid/view/View;->performClick()Z

    return v9

    :cond_15
    instance-of p2, v4, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    if-eqz p2, :cond_16

    check-cast v4, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    invoke-virtual {v4, v9}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->step(I)V

    return v9

    :cond_16
    if-eqz v2, :cond_17

    if-eqz v4, :cond_17

    invoke-static {v2, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->enterColumn(Landroid/view/View;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)Z

    move-result p2

    if-eqz p2, :cond_17

    return v9

    :cond_17
    const-string p2, "A"

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/GtaFrontend;->press(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_18

    return v9

    :cond_18
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_19

    if-ne p1, v10, :cond_19

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/view/View;->isClickable()Z

    move-result p0

    if-eqz p0, :cond_19

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    return v9

    :cond_19
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v9

    return p0

    :cond_1a
    if-nez p2, :cond_1b

    const-string p1, "R1"

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->press(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    return v9

    :cond_1b
    return v5

    :cond_1c
    if-nez p2, :cond_1d

    const-string p1, "L1"

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->press(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v9

    :cond_1d
    return v5

    :cond_1e
    if-nez p2, :cond_1f

    const-string p1, "Y"

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->press(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1f

    return v9

    :cond_1f
    return v5

    :cond_20
    if-nez p2, :cond_21

    const-string p1, "X"

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->press(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v9

    :cond_21
    return v5

    :cond_22
    if-nez p2, :cond_23

    const-string p1, "\u2261"

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->press(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    return v9

    :cond_23
    return v5

    :cond_24
    if-lez p2, :cond_25

    return v9

    :cond_25
    if-lez v7, :cond_27

    if-nez v1, :cond_27

    sub-int/2addr v7, v9

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->setActiveColumn(Landroid/view/View;)V

    sget-object p0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ReturnRow:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-eqz p0, :cond_26

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result p1

    if-eqz p1, :cond_26

    new-instance p1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-direct {p1, v5, v5, p2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, p1, v5}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z

    :cond_26
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->back()V

    return v9

    :cond_27
    const-string p1, "B"

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->press(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_28

    return v9

    :cond_28
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->back()V

    return v5

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private static highlight(Ljava/util/List;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/GtaFrontend$Row;",
            ">;",
            "Lcom/thegwchr/fuzzy/GtaFrontend$Row;",
            ")V"
        }
    .end annotation

    iget-object v0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->onSelect:Ljava/lang/Runnable;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_2

    :cond_0
    iget-boolean v0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V

    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-ne v3, p1, :cond_2

    move v4, v1

    goto :goto_1

    :cond_2
    move v4, v2

    :goto_1
    invoke-virtual {v3, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    goto :goto_0

    :cond_3
    :goto_2
    iget-boolean v0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-nez v0, :cond_4

    invoke-virtual {p1, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    :cond_4
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-eq v0, p1, :cond_5

    iget-boolean v1, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-eqz v1, :cond_5

    invoke-virtual {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    goto :goto_3

    :cond_6
    new-instance p0, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-direct {p0, v2, v2, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1, p0, v2}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z

    return-void
.end method

.method static onColumnFocus(Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ColumnFocus:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static padColumn(Landroid/view/View;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(TT;)TT;"
        }
    .end annotation

    const-string v0, "pad-column"

    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p0
.end method

.method static padFocus(Landroid/view/View;)V
    .locals 4

    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->padFocus(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_Pills:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-boolean v2, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadLook:Z

    if-eqz v2, :cond_1

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->applyLook(Landroid/view/View;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "pad:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, v1}, Landroid/view/View;->setFocusable(Z)V

    return-void

    :cond_2
    instance-of v0, p0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isFocusable()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1}, Landroid/view/View;->setFocusable(Z)V

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->isFocusable()Z

    move-result v0

    if-eqz v0, :cond_6

    instance-of v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-nez v0, :cond_6

    instance-of v0, p0, Landroid/widget/EditText;

    if-nez v0, :cond_6

    instance-of v0, p0, Landroid/widget/Button;

    if-eqz v0, :cond_4

    return-void

    :cond_4
    invoke-virtual {p0, v1}, Landroid/view/View;->setDefaultFocusHighlightEnabled(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getOnFocusChangeListener()Landroid/view/View$OnFocusChangeListener;

    move-result-object v0

    instance-of v1, v0, Lcom/thegwchr/fuzzy/GtaFrontend$PadFocus;

    if-eqz v1, :cond_5

    goto :goto_1

    :cond_5
    new-instance v1, Lcom/thegwchr/fuzzy/GtaFrontend$PadFocus;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$PadFocus;-><init>(Landroid/view/View$OnFocusChangeListener;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    :cond_6
    :goto_1
    return-void
.end method

.method private static padIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "R1"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string v2, "L1"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_2
    const-string v2, "Y"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_3
    const-string v2, "X"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_4
    const-string v2, "B"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_5
    const-string v2, "A"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    return-object v0

    :pswitch_0
    const-string p1, "pad_rb"

    goto :goto_1

    :pswitch_1
    const-string p1, "pad_lb"

    goto :goto_1

    :pswitch_2
    const-string p1, "pad_y"

    goto :goto_1

    :pswitch_3
    const-string p1, "pad_x"

    goto :goto_1

    :pswitch_4
    const-string p1, "pad_b"

    goto :goto_1

    :pswitch_5
    const-string p1, "pad_a"

    :goto_1
    sget-object v1, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadIcons:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0

    :cond_6
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "touch/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_8

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catchall_0
    move-exception v1

    if-eqz p0, :cond_7

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_2
    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_8
    :goto_3
    sget-object p0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadIcons:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x41 -> :sswitch_5
        0x42 -> :sswitch_4
        0x58 -> :sswitch_3
        0x59 -> :sswitch_2
        0x965 -> :sswitch_1
        0xa1f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static pick(FF)F
    .locals 2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    return p1

    :cond_0
    return p0
.end method

.method static pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/thegwchr/fuzzy/GtaFrontend;->s_Pills:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v2

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0xefeff0

    invoke-static {p0, p1, v3, v4, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-static {p0, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {p0, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41880000    # 17.0f

    const/4 v4, -0x1

    invoke-static {p0, p2, v3, v4, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {p2, p0, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->applyLook(Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setClickable(Z)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "pad:"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance p0, Lcom/thegwchr/fuzzy/GtaFrontend$2;

    invoke-direct {p0, p1, p3}, Lcom/thegwchr/fuzzy/GtaFrontend$2;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static pillBar(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const p0, 0x800015

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method private static press(Landroid/view/View;Ljava/lang/String;)Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pad:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->findShown(Landroid/view/View;Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    const/4 p0, 0x1

    return p0
.end method

.method static screen(Landroid/app/Activity;Landroid/view/View;I)Landroid/app/Dialog;
    .locals 3

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/thegwchr/fuzzy/GtaFrontend$4;

    const v2, 0x103000a

    invoke-direct {v1, p0, v2, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$4;-><init>(Landroid/content/Context;ILandroid/widget/FrameLayout;)V

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v0, p2}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p0, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    new-instance p0, Lcom/thegwchr/fuzzy/GtaFrontend$5;

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$5;-><init>(Landroid/widget/FrameLayout;)V

    invoke-virtual {v1, p0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, p1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p2, p2}, Landroid/view/Window;->setLayout(II)V

    const/16 p1, 0x100

    invoke-virtual {p0, p1}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 p1, 0x1706

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_0
    return-object v1
.end method

.method static sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .locals 3

    const/high16 v0, 0x41700000    # 15.0f

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, v2, v0, v2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method static varargs selectable([Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V
    .locals 5

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    iget-object v3, v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->onSelect:Ljava/lang/Runnable;

    new-instance v4, Lcom/thegwchr/fuzzy/GtaFrontend$1;

    invoke-direct {v4, v2, p0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$1;-><init>(Lcom/thegwchr/fuzzy/GtaFrontend$Row;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Ljava/lang/Runnable;)V

    iput-object v4, v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->onSelect:Ljava/lang/Runnable;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static setActiveColumn(Landroid/view/View;)V
    .locals 3

    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ActiveColumn:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ActiveColumn:Ljava/lang/ref/WeakReference;

    new-instance p0, Ljava/util/ArrayList;

    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_ColumnFocus:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_1
    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Ljava/lang/Runnable;

    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private static setPadLook(Z)V
    .locals 4

    sget-boolean v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadLook:Z

    if-ne v0, p0, :cond_0

    goto :goto_1

    :cond_0
    sput-boolean p0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_PadLook:Z

    new-instance p0, Ljava/util/ArrayList;

    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_Pills:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_1
    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->applyLook(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method static stylePill(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pad:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend;->s_Pills:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v1, 0x41880000    # 17.0f

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v0

    mul-float/2addr v0, v1

    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->applyLook(Landroid/view/View;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumWidth(I)V

    return-void
.end method

.method static tabs(Landroid/content/Context;[Ljava/lang/String;I)Landroid/widget/LinearLayout;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v2, v1

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_5

    const/4 v3, 0x1

    if-ne v2, p2, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    move v4, v1

    :goto_1
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-eqz v4, :cond_1

    const v7, -0xd29147

    goto :goto_2

    :cond_1
    move v7, v1

    :goto_2
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {p0, v8}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, -0x1

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    aget-object v6, p1, v2

    if-eqz v4, :cond_2

    const/high16 v7, -0x1000000

    goto :goto_3

    :cond_2
    move v7, v9

    :goto_3
    const/high16 v8, 0x41700000    # 15.0f

    invoke-static {p0, v6, v8, v7, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz v4, :cond_3

    move v4, v9

    goto :goto_4

    :cond_3
    const/high16 v4, -0x60000000

    :goto_4
    invoke-virtual {v6, v4}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42100000    # 36.0f

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v2, :cond_4

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_4
    invoke-virtual {v0, v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method static text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p2, p0

    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    if-eqz p4, :cond_0

    const p0, 0x3f51eb85    # 0.82f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextScaleX(F)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setAllCaps(Z)V

    :cond_0
    return-object v0
.end method

.method static title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .locals 3

    const/4 v0, -0x1

    const/4 v1, 0x1

    const/high16 v2, 0x42080000    # 34.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 v1, -0x40000000    # -2.0f

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, p0, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-object p1
.end method

.method static touched()V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->setPadLook(Z)V

    return-void
.end method

.method static uiScale(Landroid/content/Context;)F
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    int-to-float p0, p0

    const/high16 v0, 0x443e0000    # 760.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const v0, 0x3f3851ec    # 0.72f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static warning(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/String;Lcom/thegwchr/fuzzy/GtaFrontend$Choice;)Landroid/app/Dialog;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz p1, :cond_1

    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v7, p1

    goto :goto_1

    :cond_1
    :goto_0
    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->ALERT:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_1
    const/high16 v8, 0x42500000    # 52.0f

    const v9, -0xf37b0

    invoke-static {v0, v7, v8, v9, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v9, 0x11

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v10, -0x7f000001

    invoke-virtual {v7, v10}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x44020000    # 520.0f

    invoke-static {v0, v13}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v0, v14}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-direct {v12, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v0, v13}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v13, 0x41900000    # 18.0f

    invoke-static {v0, v13}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v6, v7, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v7, 0x41980000    # 19.0f

    const/4 v13, -0x1

    move-object/from16 v15, p2

    invoke-static {v0, v15, v7, v13, v8}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v15, 0x0

    const v4, 0x3f99999a    # 1.2f

    invoke-virtual {v7, v15, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v4, 0x441b0000    # 620.0f

    invoke-static {v0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setMaxWidth(I)V

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v10}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v6, v4, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v8}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v13, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x1

    new-array v4, v4, [Landroid/app/Dialog;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->pillBar(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    move v6, v8

    :goto_2
    array-length v9, v1

    if-ge v6, v9, :cond_3

    if-eqz v2, :cond_2

    array-length v9, v2

    if-ge v6, v9, :cond_2

    aget-object v9, v2, v6

    goto :goto_3

    :cond_2
    add-int/lit8 v9, v6, 0x41

    int-to-char v9, v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    :goto_3
    aget-object v10, v1, v6

    new-instance v11, Lcom/thegwchr/fuzzy/GtaFrontend$6;

    move-object/from16 v12, p5

    invoke-direct {v11, v12, v6, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$6;-><init>(Lcom/thegwchr/fuzzy/GtaFrontend$Choice;I[Landroid/app/Dialog;)V

    invoke-static {v0, v9, v10, v11}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v7, 0x41e00000    # 28.0f

    invoke-static {v0, v7}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v6, v8, v2, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v3, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, -0x1a000000

    invoke-static {v0, v3, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->screen(Landroid/app/Activity;Landroid/view/View;I)Landroid/app/Dialog;

    move-result-object v0

    aput-object v0, v4, v8

    return-object v0
.end method
