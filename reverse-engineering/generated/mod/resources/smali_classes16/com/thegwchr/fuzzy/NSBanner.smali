.class public final Lcom/thegwchr/fuzzy/NSBanner;
.super Ljava/lang/Object;
.source "NSBanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/NSBanner$Notice;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x10427d

.field private static final FAILURE_COUNT:Ljava/util/regex/Pattern;

.field private static final GREEN:I = -0x6c2e5f

.field private static final IMPORT:Ljava/util/regex/Pattern;

.field private static final MUTED:I = -0x474748

.field private static final RED:I = -0xc7172

.field private static final WHITE:I = -0xa0a0b

.field private static current:Landroid/widget/Toast;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-string v0, "(?i)\\bimported\\s*[:=]?\\s*(\\d+)\\s*[,;| ]+\\s*skipped\\s*[:=]?\\s*(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/NSBanner;->IMPORT:Ljava/util/regex/Pattern;

    .line 24
    const-string v0, "(?i)\\bfailed\\s*[:=]?\\s*([1-9][0-9]*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/NSBanner;->FAILURE_COUNT:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/regex/Pattern;
    .locals 1

    .line 20
    sget-object v0, Lcom/thegwchr/fuzzy/NSBanner;->IMPORT:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/regex/Pattern;
    .locals 1

    .line 20
    sget-object v0, Lcom/thegwchr/fuzzy/NSBanner;->FAILURE_COUNT:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static synthetic access$200(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 0

    .line 20
    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/NSBanner;->render(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    .line 20
    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/NSBanner;->fallback(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method private static activity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 2

    .line 50
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_3

    if-eqz p0, :cond_3

    .line 51
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 52
    :cond_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-nez v1, :cond_1

    goto :goto_1

    .line 53
    :cond_1
    move-object v1, p0

    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    if-ne v1, p0, :cond_2

    goto :goto_1

    .line 50
    :cond_2
    add-int/lit8 v0, v0, 0x1

    move-object p0, v1

    goto :goto_0

    .line 55
    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static bg(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 69
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p3

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 68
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

.method private static fallback(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1

    .line 67
    :try_start_0
    sget-object v0, Lcom/thegwchr/fuzzy/NSBanner;->current:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/thegwchr/fuzzy/NSBanner;->current:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    const/4 v0, 0x0

    sput-object v0, Lcom/thegwchr/fuzzy/NSBanner;->current:Landroid/widget/Toast;

    :cond_0
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static render(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 16

    .line 74
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    move-object/from16 v0, p0

    .line 75
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 76
    const/high16 v2, 0x439b0000    # 310.0f

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x43200000    # 160.0f

    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v0, v4}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 77
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v3

    add-int v4, v1, v3

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v5

    add-int/2addr v4, v5

    .line 78
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 79
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 80
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v0, v9}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v8, v10, v2, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, -0xd9d9da

    const/16 v8, 0xa

    const v10, -0xbababb

    invoke-static {v0, v2, v10, v8}, Lcom/thegwchr/fuzzy/NSBanner;->bg(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 81
    new-instance v8, Lcom/thegwchr/fuzzy/NSBanner$Notice;

    move-object/from16 v12, p1

    invoke-direct {v8, v12}, Lcom/thegwchr/fuzzy/NSBanner$Notice;-><init>(Ljava/lang/String;)V

    .line 82
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 83
    const-string v13, "NS"

    const v14, -0xa0a0b

    invoke-static {v0, v13, v11, v14, v7}, Lcom/thegwchr/fuzzy/NSBanner;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const/16 v13, 0x11

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v13, 0x5

    invoke-static {v0, v10, v2, v13}, Lcom/thegwchr/fuzzy/NSBanner;->bg(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41b80000    # 23.0f

    invoke-static {v0, v13}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v13}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v10, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    const-string v10, "NS Trainer"

    const v11, -0x474748

    const/high16 v13, 0x41300000    # 11.0f

    invoke-static {v0, v10, v13, v11, v2}, Lcom/thegwchr/fuzzy/NSBanner;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    invoke-direct {v11, v2, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v0, v9}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v12, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v12, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    iget-object v9, v8, Lcom/thegwchr/fuzzy/NSBanner$Notice;->title:Ljava/lang/String;

    const/high16 v11, 0x41500000    # 13.0f

    iget v12, v8, Lcom/thegwchr/fuzzy/NSBanner$Notice;->color:I

    invoke-static {v0, v9, v11, v12, v7}, Lcom/thegwchr/fuzzy/NSBanner;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v0, v12}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v6, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    iget-object v8, v8, Lcom/thegwchr/fuzzy/NSBanner$Notice;->body:Ljava/lang/String;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-static {v0, v8, v9, v14, v2}, Lcom/thegwchr/fuzzy/NSBanner;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v8, 0x4

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v0, v12}, Lcom/thegwchr/fuzzy/NSBanner;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v6, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v8, 0x35

    invoke-direct {v2, v1, v13, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v6, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    int-to-float v1, v4

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    const/4 v1, 0x0

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 90
    new-instance v1, Lcom/thegwchr/fuzzy/NSBanner$2;

    invoke-direct {v1, v6, v4}, Lcom/thegwchr/fuzzy/NSBanner$2;-><init>(Landroid/widget/LinearLayout;I)V

    .line 91
    new-instance v2, Lcom/thegwchr/fuzzy/NSBanner$3;

    invoke-direct {v2, v6, v4, v1}, Lcom/thegwchr/fuzzy/NSBanner$3;-><init>(Landroid/widget/LinearLayout;ILjava/lang/Runnable;)V

    invoke-virtual {v5, v2}, Landroid/widget/FrameLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 95
    sget-object v1, Lcom/thegwchr/fuzzy/NSBanner;->current:Landroid/widget/Toast;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/thegwchr/fuzzy/NSBanner;->current:Landroid/widget/Toast;

    invoke-virtual {v1}, Landroid/widget/Toast;->cancel()V

    const/4 v1, 0x0

    sput-object v1, Lcom/thegwchr/fuzzy/NSBanner;->current:Landroid/widget/Toast;

    .line 96
    :cond_1
    new-instance v1, Landroid/widget/Toast;

    invoke-direct {v1, v0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v5}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    invoke-virtual {v1, v8, v3, v3}, Landroid/widget/Toast;->setGravity(III)V

    invoke-virtual {v1, v7}, Landroid/widget/Toast;->setDuration(I)V

    sput-object v1, Lcom/thegwchr/fuzzy/NSBanner;->current:Landroid/widget/Toast;

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 97
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/CharSequence;I)V
    .locals 2

    .line 58
    if-nez p0, :cond_0

    return-void

    .line 59
    :cond_0
    if-nez p1, :cond_1

    const-string p1, "Notification"

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 60
    :goto_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSBanner;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 61
    if-nez v0, :cond_2

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/NSBanner;->fallback(Landroid/content/Context;Ljava/lang/String;I)V

    return-void

    .line 62
    :cond_2
    new-instance v1, Lcom/thegwchr/fuzzy/NSBanner$1;

    invoke-direct {v1, v0, p1, p2, p0}, Lcom/thegwchr/fuzzy/NSBanner$1;-><init>(Landroid/app/Activity;Ljava/lang/String;ILandroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 66
    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 70
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-object v0
.end method
