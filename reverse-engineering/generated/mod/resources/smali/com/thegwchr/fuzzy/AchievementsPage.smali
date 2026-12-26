.class final Lcom/thegwchr/fuzzy/AchievementsPage;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    int-to-float p1, p1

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

.method private static label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 p0, 0x2

    int-to-float p1, p2

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object v0
.end method

.method private static row(Landroid/app/Activity;IZLjava/lang/String;)Landroid/widget/LinearLayout;
    .locals 10

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/Achievements;->get(Landroid/content/Context;I)Lcom/thegwchr/fuzzy/Achievements$Definition;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0xa

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/16 v4, 0x8

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/16 v6, 0xc

    invoke-static {p0, v6}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-virtual {v1, v3, v5, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    const/high16 v3, -0x60000000

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz p2, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    const v5, 0x3f0ccccd    # 0.55f

    :goto_0
    invoke-virtual {v1, v5}, Landroid/view/View;->setAlpha(F)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    xor-int/lit8 v7, p2, 0x1

    invoke-static {p0, v0, v7}, Lcom/thegwchr/fuzzy/Achievements;->icon(Landroid/content/Context;Lcom/thegwchr/fuzzy/Achievements$Definition;Z)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2c

    invoke-static {p0, v8}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-static {p0, v8}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x1

    if-nez p2, :cond_1

    if-eqz v0, :cond_1

    iget-boolean p2, v0, Lcom/thegwchr/fuzzy/Achievements$Definition;->hidden:Z

    if-eqz p2, :cond_1

    move p2, v5

    goto :goto_1

    :cond_1
    move p2, v2

    :goto_1
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0, v6}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-virtual {v7, v8, v2, v4, v2}, Landroid/view/View;->setPadding(IIII)V

    if-nez v0, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "#"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    if-eqz p2, :cond_3

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->HIDDEN_ACHIEVEMENT:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    iget-object p1, v0, Lcom/thegwchr/fuzzy/Achievements$Definition;->title:Ljava/lang/String;

    :goto_2
    const/16 v4, 0xf

    const/4 v8, -0x1

    invoke-static {p0, p1, v4, v8, v5}, Lcom/thegwchr/fuzzy/AchievementsPage;->label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v0, :cond_5

    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    iget-object p1, v0, Lcom/thegwchr/fuzzy/Achievements$Definition;->description:Ljava/lang/String;

    goto :goto_4

    :cond_5
    :goto_3
    const-string p1, ""

    :goto_4
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const v0, -0x474748

    if-nez p2, :cond_6

    invoke-static {p0, p1, v6, v0, v2}, Lcom/thegwchr/fuzzy/AchievementsPage;->label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_6
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v2, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v7, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    invoke-static {p0, p3, v6, v0, v2}, Lcom/thegwchr/fuzzy/AchievementsPage;->label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_7
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v8, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 p2, 0x2

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method static rows(Landroid/app/Activity;Landroid/util/SparseArray;)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/util/SparseArray<",
            "Lcom/thegwchr/fuzzy/Achievements$Unlock;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Achievements;->count(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0x4d

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-ge v5, v6, :cond_0

    invoke-virtual {v1, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    new-instance v5, Lcom/thegwchr/fuzzy/AchievementsPage$1;

    invoke-direct {v5}, Lcom/thegwchr/fuzzy/AchievementsPage$1;-><init>()V

    invoke-static {v3, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x2

    invoke-static {v6}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object v6

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    move v8, v4

    :goto_1
    const-string v9, ""

    const/4 v10, 0x1

    if-ge v8, v7, :cond_2

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v8, v8, 0x1

    check-cast v11, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    iget v12, v11, Lcom/thegwchr/fuzzy/Achievements$Unlock;->id:I

    iget-wide v13, v11, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    const-wide/16 v15, 0x0

    cmp-long v13, v13, v15

    if-lez v13, :cond_1

    new-instance v9, Ljava/util/Date;

    iget-wide v13, v11, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    const-wide/16 v15, 0x3e8

    mul-long/2addr v13, v15

    invoke-direct {v9, v13, v14}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6, v9}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    :cond_1
    invoke-static {v0, v12, v10, v9}, Lcom/thegwchr/fuzzy/AchievementsPage;->row(Landroid/app/Activity;IZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    :goto_2
    if-gt v10, v2, :cond_4

    invoke-virtual {v1, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3

    invoke-static {v0, v10, v4, v9}, Lcom/thegwchr/fuzzy/AchievementsPage;->row(Landroid/app/Activity;IZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_4
    return-object v5
.end method

.method static show(Landroid/app/Activity;Ljava/lang/String;Landroid/util/SparseArray;Ljava/lang/Runnable;)Landroid/app/Dialog;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Landroid/util/SparseArray<",
            "Lcom/thegwchr/fuzzy/Achievements$Unlock;",
            ">;",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/app/Dialog;"
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Achievements;->count(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x4d

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->ACH_PROGRESS:[Ljava/lang/String;

    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->description(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/AchievementsPage;->rows(Landroid/app/Activity;Landroid/util/SparseArray;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x2c

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v0

    const/16 v5, 0xe

    invoke-static {p0, v5}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-virtual {p2, v3, v4, v0, v5}, Landroid/view/View;->setPadding(IIII)V

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v1, 0xc

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/AchievementsPage;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-array p1, v2, [Landroid/app/Dialog;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->pillBar(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/AchievementsPage$2;

    invoke-direct {v2, p1}, Lcom/thegwchr/fuzzy/AchievementsPage$2;-><init>([Landroid/app/Dialog;)V

    const-string v3, "B"

    invoke-static {p0, v3, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/high16 v0, -0x1000000

    invoke-static {p0, p2, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->screen(Landroid/app/Activity;Landroid/view/View;I)Landroid/app/Dialog;

    move-result-object p0

    aput-object p0, p1, v4

    if-eqz p3, :cond_1

    new-instance p2, Lcom/thegwchr/fuzzy/AchievementsPage$3;

    invoke-direct {p2, p3}, Lcom/thegwchr/fuzzy/AchievementsPage$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_1
    aget-object p0, p1, v4

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    aget-object p0, p1, v4

    return-object p0
.end method
