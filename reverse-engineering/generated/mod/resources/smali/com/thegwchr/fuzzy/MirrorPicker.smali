.class final Lcom/thegwchr/fuzzy/MirrorPicker;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final KEY_PICKED:Ljava/lang/String; = "picked"

.field private static final PREFS:Ljava/lang/String; = "mirrors"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/Origins$Mirror;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/MirrorPicker;->value(Lcom/thegwchr/fuzzy/Origins$Mirror;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x1

    .line 1
    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/MirrorPicker;->show(Landroid/app/Activity;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method static show(Landroid/app/Activity;Ljava/lang/Runnable;Z)V
    .locals 19

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 2
    invoke-static {v0}, Lcom/thegwchr/fuzzy/Origins;->candidates(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    .line 3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    const/4 v11, 0x1

    if-gt v2, v11, :cond_0

    invoke-interface/range {p1 .. p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 4
    :cond_0
    new-instance v7, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v7, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 5
    const-string v2, "mirrors"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v16

    const/high16 v2, 0x42300000    # 44.0f

    .line 6
    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 7
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 8
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41c00000    # 24.0f

    .line 9
    invoke-static {v0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v0, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v2, v4, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 10
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SELECT_MIRROR:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 11
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->TESTING_MIRRORS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->description(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v4

    .line 12
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v8, -0x2

    invoke-direct {v2, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x41200000    # 10.0f

    .line 13
    invoke-static {v0, v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 14
    invoke-virtual {v3, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 15
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 16
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 17
    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 18
    invoke-virtual {v10, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 19
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v12, v5, v1, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 20
    invoke-static {v0, v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 21
    invoke-virtual {v3, v10, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 22
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    new-array v10, v9, [Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    .line 23
    filled-new-array {v5}, [I

    move-result-object v13

    move v12, v1

    :goto_0
    if-ge v12, v9, :cond_2

    .line 24
    new-instance v14, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/net/URL;

    invoke-virtual {v15}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v0, v15}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    aput-object v14, v10, v12

    .line 25
    iget-object v14, v14, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    sget-object v15, Lcom/thegwchr/fuzzy/Tr;->TESTING_MIRRORS:[Ljava/lang/String;

    invoke-static {v15}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    aget-object v14, v10, v12

    new-instance v15, Lcom/thegwchr/fuzzy/MirrorPicker$1;

    invoke-direct {v15, v13, v12}, Lcom/thegwchr/fuzzy/MirrorPicker$1;-><init>([II)V

    iput-object v15, v14, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->onSelect:Ljava/lang/Runnable;

    .line 27
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v12, :cond_1

    const/high16 v15, 0x40000000    # 2.0f

    .line 28
    invoke-static {v0, v15}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 29
    :cond_1
    aget-object v15, v10, v12

    invoke-virtual {v2, v15, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/2addr v12, v11

    goto :goto_0

    .line 30
    :cond_2
    invoke-static {v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->selectable([Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    .line 31
    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->pillBar(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v12

    .line 32
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 33
    invoke-static {v0, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 34
    invoke-virtual {v3, v12, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, -0x1a000000

    .line 35
    invoke-static {v0, v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->screen(Landroid/app/Activity;Landroid/view/View;I)Landroid/app/Dialog;

    move-result-object v14

    .line 36
    new-array v3, v11, [Z

    aput-boolean v1, v3, v1

    .line 37
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 38
    new-instance v2, Lcom/thegwchr/fuzzy/MirrorPicker$2;

    move-object v5, v10

    move-object v10, v13

    move-object v8, v15

    move-object/from16 v9, v16

    invoke-direct/range {v2 .. v10}, Lcom/thegwchr/fuzzy/MirrorPicker$2;-><init>([ZLandroid/widget/TextView;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Ljava/util/List;Landroid/os/Handler;Ljava/util/List;Landroid/content/SharedPreferences;[I)V

    new-array v4, v11, [Ljava/lang/Runnable;

    aput-object v2, v4, v1

    .line 39
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->TEST_AGAIN:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aget-object v5, v4, v1

    const-string v6, "X"

    invoke-static {v0, v6, v2, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 40
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/thegwchr/fuzzy/MirrorPicker$3;

    invoke-direct {v5, v14}, Lcom/thegwchr/fuzzy/MirrorPicker$3;-><init>(Landroid/app/Dialog;)V

    const-string v6, "B"

    invoke-static {v0, v6, v2, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    if-eqz p2, :cond_3

    .line 41
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->DOWNLOAD:[Ljava/lang/String;

    goto :goto_1

    :cond_3
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SELECT:[Ljava/lang/String;

    :goto_1
    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v5, v12

    new-instance v12, Lcom/thegwchr/fuzzy/MirrorPicker$4;

    move-object/from16 v18, p1

    move-object/from16 v17, v14

    move-object v14, v3

    invoke-direct/range {v12 .. v18}, Lcom/thegwchr/fuzzy/MirrorPicker$4;-><init>([I[ZLjava/util/List;Landroid/content/SharedPreferences;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v3, "A"

    invoke-static {v0, v3, v2, v12}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    const v0, 0x800015

    .line 42
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 43
    invoke-virtual/range {v17 .. v17}, Landroid/app/Dialog;->show()V

    .line 44
    aget-object v0, v4, v1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private static value(Lcom/thegwchr/fuzzy/Origins$Mirror;)Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->state:I

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    if-eq v0, p0, :cond_1

    const/4 p0, 0x2

    if-eq v0, p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->MIRROR_DOWN:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->MIRROR_NO_FILES:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->MIRROR_OLDER:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v1, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->pingMs:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v2, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->bytesPerSecond:D

    const-wide/high16 v4, 0x4130000000000000L    # 1048576.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%d ms   \u2022   %.1f MB/s"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
