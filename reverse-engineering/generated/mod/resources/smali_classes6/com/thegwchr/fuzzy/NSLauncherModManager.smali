.class public final Lcom/thegwchr/fuzzy/NSLauncherModManager;
.super Ljava/lang/Object;
.source "NSLauncherModManager.java"


# static fields
.field private static final ACCENT:I = -0x1

.field private static final MUTED:I = -0x423b38

.field private static final PANEL:I = -0xeeeeef

.field private static final ROW:I = -0x60000000

.field private static final WHITE:I = -0x1


# instance fields
.field private final activity:Landroid/app/Activity;

.field private all:Landroid/widget/Button;

.field private apply:Landroid/widget/Button;

.field private applying:Z

.field private busy:Z

.field private cars:Landroid/widget/Button;

.field private closed:Z

.field private entries:Landroid/widget/LinearLayout;

.field private exportText:Ljava/lang/String;

.field private importZip:Landroid/widget/Button;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private final main:Landroid/os/Handler;

.field private modelEditor:Landroid/widget/EditText;

.field private nsApplied:Ljava/util/Set;

.field private nsApplyNormalTint:Landroid/content/res/ColorStateList;

.field private nsDateSort:Landroid/widget/Button;

.field private nsImportUri:Landroid/net/Uri;

.field private nsNameSort:Landroid/widget/Button;

.field private nsRecent:Lcom/thegwchr/fuzzy/NSRecentDlc;

.field private nsSizeSort:Landroid/widget/Button;

.field private nsSizes:Ljava/util/Map;

.field private nsSortMode:I

.field private nsStats:Landroid/widget/TextView;

.field private off:Landroid/widget/Button;

.field private root:Landroid/widget/LinearLayout;

.field private scan:Landroid/widget/Button;

.field private scanned:Z

.field private skins:Landroid/widget/Button;

.field private status:Landroid/widget/TextView;

.field private store:Lcom/thegwchr/fuzzy/NSDlcStore;

.field private txtPicking:Z


# direct methods
.method public static synthetic $r8$lambda$JjwYKQWE3wQXesgbh_sD7JgxDfQ(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->apply()V

    return-void
.end method

.method public static synthetic $r8$lambda$bslkexvVtjh4Q6WMl_WECrA3nxY(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scan()V

    return-void
.end method

.method public static synthetic $r8$lambda$l1_F7cQxF8uJmJieioDt8oeQbcI(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->pickZip()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->io:Ljava/util/concurrent/ExecutorService;

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    .line 32
    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    const/4 v0, 0x0

    iput v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortMode:I

    new-instance v0, Lcom/thegwchr/fuzzy/NSRecentDlc;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/NSRecentDlc;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsRecent:Lcom/thegwchr/fuzzy/NSRecentDlc;

    return-void
.end method

.method private action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;
    .locals 6

    .line 76
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 77
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 78
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 79
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 80
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 81
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 82
    const/4 p2, -0x1

    if-eqz p4, :cond_0

    const v2, -0xece9e9

    goto :goto_0

    :cond_0
    move v2, p2

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 83
    const/16 v2, 0x13

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setGravity(I)V

    .line 84
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 85
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 86
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 87
    new-instance v2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 88
    const v3, 0x10100a7

    filled-new-array {v3}, [I

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    const v5, -0x888889

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 89
    const v3, 0x101009c

    filled-new-array {v3}, [I

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 90
    new-array v1, v1, [I

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    if-eqz p4, :cond_1

    move p4, p2

    goto :goto_1

    :cond_1
    const/high16 p4, -0x60000000

    :goto_1
    invoke-direct {v3, p4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 91
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 92
    new-instance p4, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda15;

    invoke-direct {p4, p3}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda15;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {p4}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result p4

    const/high16 v1, 0x42100000    # 36.0f

    mul-float/2addr p4, v1

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-direct {p0, p4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result p4

    invoke-direct {p3, p2, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 94
    const/4 p2, 0x2

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result p2

    iput p2, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 95
    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    return-object v0
.end method

.method private apply()V
    .locals 2

    .line 373
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 374
    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsResetApply()V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    .line 375
    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    .line 376
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    const-string v1, "Applying Sandbox DLC list\u2026"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 377
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda1;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 390
    return-void

    .line 373
    :cond_1
    :goto_0
    return-void
.end method

.method private confirmDelete(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 349
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 350
    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete "

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 351
    const-string v1, "Remove this DLC and its Sandbox registration?"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 352
    const-string v1, "Cancel"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p2, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda32;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    const-string p1, "Delete"

    invoke-static/range {p1 .. p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 369
    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    .line 370
    return-void

    .line 349
    :cond_1
    :goto_0
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 57
    int-to-float p1, p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private editModels(Z)V
    .locals 10

    :try_start_0
    iget-object v9, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupPadding(Landroid/view/View;I)V

    const v1, -0xe8e6e3

    const v2, -0xbebab4

    const/16 v3, 0xc

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupBackground(Landroid/view/View;III)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz p1, :cond_0

    const-string v1, "Custom Skins"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "Custom Vehicles"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const/16 v3, 0x11

    const/4 v4, -0x1

    invoke-direct {p0, v1, v3, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Name:model_code"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0xa

    const v4, -0x45392d

    invoke-direct {p0, v1, v3, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v9}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->modelEditor:Landroid/widget/EditText;

    const v2, 0x20001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    const/16 v2, 0x33

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    const v2, -0x6a6258

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    const-string v2, "Display Name:model_code"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v2, -0xefedea

    const v3, -0xbbb4ab

    const/16 v4, 0x8

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupBackground(Landroid/view/View;III)V

    const/16 v2, 0xa

    invoke-direct {p0, v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupPadding(Landroid/view/View;I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setVerticalScrollBarEnabled(Z)V

    invoke-static {v9, p1}, Lcom/thegwchr/fuzzy/NSModelLists;->read(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupEditorHeight()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v2, "Auto Detect"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupButton(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    const-string v4, "Import TXT"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v4, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupButton(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v4

    const-string v5, "Export TXT"

    invoke-static/range {v5 .. v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v1, v5, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupButton(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v5

    const/4 v6, 0x5

    invoke-direct {p0, v0, v1, v6}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v6, "Cancel"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v1, v6, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupButton(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v6

    const-string v7, "Save"

    invoke-static/range {v7 .. v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    invoke-direct {p0, v1, v7, v8}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupButton(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v7

    const/4 v8, 0x5

    invoke-direct {p0, v0, v1, v8}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v9}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-static {v9}, Lcom/thegwchr/fuzzy/NSDialogStyle;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    new-instance v3, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda17;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0, v2, p1, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Landroid/widget/Button;ZLandroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda19;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda19;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda20;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Z)V

    invoke-virtual {v5, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0, p1, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda21;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;ZLandroid/app/AlertDialog;)V

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSPopupCancel;

    invoke-direct {v3, v1}, Lcom/thegwchr/fuzzy/NSPopupCancel;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v6, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestFocus()Z

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupWindow(Landroid/app/AlertDialog;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private fail(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 3

    .line 393
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 394
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    .line 395
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " failed: "

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 396
    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    const-string v2, "Apply failed:"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v1, p1, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    .line 397
    :cond_1
    return-void

    .line 393
    :cond_2
    :goto_0
    return-void
.end method

.method private importFile(Landroid/net/Uri;I)V
    .locals 2

    .line 258
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 259
    :cond_0
    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsImportUri:Landroid/net/Uri;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    .line 260
    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    .line 261
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    const-string v1, "Importing ZIP / RPF\u2026"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Landroid/net/Uri;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 275
    return-void

    .line 258
    :cond_1
    :goto_0
    return-void
.end method

.method private label(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 66
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 67
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 68
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    int-to-float p2, p2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result p3

    mul-float/2addr p2, p3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 70
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 71
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    return-object v0
.end method

.method static synthetic lambda$action$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 92
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private lock(Z)V
    .locals 10

    .line 134
    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    .line 135
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scan:Landroid/widget/Button;

    const/4 v1, 0x1

    xor-int/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 136
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->importZip:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 137
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->cars:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 138
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->skins:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 139
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->all:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 140
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->off:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 141
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->apply:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    if-eqz v0, :cond_2

    move v0, v1

    goto :goto_2

    :cond_2
    move v0, v2

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 142
    move p1, v2

    :goto_3
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_6

    .line 143
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 144
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 145
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v4, :cond_3

    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    if-eqz v4, :cond_3

    move v4, v1

    goto :goto_4

    :cond_3
    move v4, v2

    :goto_4
    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 146
    invoke-virtual {v3}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 147
    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v4, :cond_5

    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v4, v0}, Lcom/thegwchr/fuzzy/NSDlcStore;->isInstalled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    move v0, v1

    goto :goto_5

    :cond_5
    move v0, v2

    :goto_5
    invoke-virtual {v3, v0}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 142
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 149
    :cond_6
    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->importZip:Landroid/widget/Button;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scan:Landroid/widget/Button;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->all:Landroid/widget/Button;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->off:Landroid/widget/Button;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->apply:Landroid/widget/Button;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->cars:Landroid/widget/Button;

    iget-object v9, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->skins:Landroid/widget/Button;

    filled-new-array/range {v3 .. v9}, [Landroid/widget/Button;

    move-result-object p1

    :goto_6
    const/4 v0, 0x7

    if-ge v2, v0, :cond_8

    aget-object v0, p1, v2

    .line 150
    invoke-virtual {v0}, Landroid/widget/Button;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_7

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_7
    const v1, 0x3ee66666    # 0.45f

    :goto_7
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAlpha(F)V

    .line 149
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 152
    :cond_8
    return-void
.end method

.method private nsBrandHeader(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 5

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "YT : NGASAL STUDIO"

    const/16 v2, 0xb

    const v4, -0x333334

    invoke-direct {p0, v1, v2, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private nsColorApply(I)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->apply:Landroid/widget/Button;

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method private nsConflictDialog(Landroid/net/Uri;)V
    .locals 8

    const/4 v2, 0x0

    .line 250
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSDialogStyle;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v0, "DLC already installed"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 251
    const-string v0, "Replace matching DLC files?"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda22;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Landroid/net/Uri;)V

    .line 252
    const-string v1, "Replace"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda23;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Landroid/net/Uri;)V

    .line 253
    const-string p1, "Skip"

    invoke-static/range {p1 .. p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 254
    const-string v3, "Cancel"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-void
.end method

.method private nsFmtSize(J)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v0, p1, p2}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private nsPopupAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private nsPopupBackground(Landroid/view/View;III)V
    .locals 3

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {p0, p4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private nsPopupButton(Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setMinimumWidth(I)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setSingleLine(Z)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextSize(F)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v0, -0x1

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    if-eqz p3, :cond_0

    const v3, -0xdc84bb

    const v4, -0xc45c9f

    goto :goto_0

    :cond_0
    const v3, -0xd6d1ca

    const v4, -0xbcb4a9

    :goto_0
    const/16 v5, 0x8

    invoke-direct {p0, v1, v3, v4, v5}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPopupBackground(Landroid/view/View;III)V

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v3

    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x24

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-eqz v5, :cond_1

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_1
    invoke-virtual {p1, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private nsPopupEditorHeight()I
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v2, 0xa6

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v2

    sub-int/2addr v1, v2

    const/16 v2, 0x40

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0xf0

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    return v1
.end method

.method private nsPopupPadding(Landroid/view/View;I)V
    .locals 1

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private nsPopupWindow(Landroid/app/AlertDialog;)V
    .locals 5

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const/16 v3, 0x230

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, -0x2

    invoke-virtual {v0, v2, v3}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    return-void
.end method

.method private nsRefreshApplied()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSDlcStore;->nsAppliedKeys()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsApplied:Ljava/util/Set;

    return-void
.end method

.method private nsResetApply()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->apply:Landroid/widget/Button;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsApplyNormalTint:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method private nsSizeRow(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v0, p2}, Lcom/thegwchr/fuzzy/NSDlcStore;->nsSize(Ljava/lang/String;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSizes:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, p2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsFmtSize(J)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "--"

    :goto_0
    const/16 v3, 0xd

    const v4, -0x555556

    invoke-direct {p0, v2, v3, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private nsSortBar(Landroid/widget/LinearLayout;)V
    .locals 6

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSDlcSortClick;

    invoke-direct {v3, p0, v2}, Lcom/thegwchr/fuzzy/NSDlcSortClick;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;I)V

    const-string v4, "Name A-Z"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4, v3, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v3

    iput-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsNameSort:Landroid/widget/Button;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSDlcSortClick;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, Lcom/thegwchr/fuzzy/NSDlcSortClick;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;I)V

    const-string v4, "Newest"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4, v3, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v3

    iput-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsDateSort:Landroid/widget/Button;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSDlcSortClick;

    const/4 v4, 0x2

    invoke-direct {v3, p0, v4}, Lcom/thegwchr/fuzzy/NSDlcSortClick;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;I)V

    const-string v4, "Largest"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4, v3, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v3

    iput-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSizeSort:Landroid/widget/Button;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortMark()V

    return-void
.end method

.method private nsSortMark()V
    .locals 5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsNameSort:Landroid/widget/Button;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsDateSort:Landroid/widget/Button;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSizeSort:Landroid/widget/Button;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextColor(I)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextColor(I)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    iget v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortMode:I

    const v4, -0x732674

    if-nez v3, :cond_0

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setTextColor(I)V

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne v3, v0, :cond_1

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setTextColor(I)V

    return-void

    :cond_1
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextColor(I)V

    return-void
.end method

.method private nsSorted(Ljava/util/Map;)Ljava/util/Iterator;
    .locals 4

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v0, Lcom/thegwchr/fuzzy/NSDlcComparator;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    iget v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortMode:I

    invoke-direct {v0, v2, v3}, Lcom/thegwchr/fuzzy/NSDlcComparator;-><init>(Lcom/thegwchr/fuzzy/NSDlcStore;I)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    if-nez v3, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsRecent:Lcom/thegwchr/fuzzy/NSRecentDlc;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/NSRecentDlc;->prioritize(Ljava/util/List;)V

    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method private nsStatsView(Landroid/widget/LinearLayout;)V
    .locals 3

    const-string v0, "Scanning DLC sizes..."

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xd

    const v2, -0x555556

    invoke-direct {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsStats:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private nsUpdateStats()V
    .locals 14

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSizes:Ljava/util/Map;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsStats:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Long;

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->signum(J)I

    move-result v13

    if-ltz v13, :cond_0

    add-int/lit8 v1, v1, 0x1

    add-long/2addr v4, v11

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    iget-object v13, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v13, v10}, Lcom/thegwchr/fuzzy/NSDlcStore;->isEnabled(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1

    add-int/lit8 v2, v2, 0x1

    add-long/2addr v6, v11

    :cond_1
    iget-object v13, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsApplied:Ljava/util/Set;

    if-eqz v13, :cond_0

    invoke-interface {v13, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_0

    add-int/lit8 v3, v3, 0x1

    add-long/2addr v8, v11

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Mods: "

    invoke-static/range {v10 .. v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " / "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v4, v5}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsFmtSize(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " | Active: "

    invoke-static/range {v10 .. v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " / "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v8, v9}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsFmtSize(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "  |  Selected: "

    invoke-static/range {v10 .. v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " / "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v6, v7}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsFmtSize(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsStats:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method public static open(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Lcom/thegwchr/fuzzy/NSLauncherModManager;
    .locals 1

    .line 34
    new-instance v0, Lcom/thegwchr/fuzzy/NSLauncherModManager;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;-><init>(Landroid/app/Activity;)V

    .line 35
    invoke-direct {v0, p1, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->show(Landroid/widget/LinearLayout;I)V

    .line 36
    return-object v0
.end method

.method static openStore(Landroid/content/Context;)Lcom/thegwchr/fuzzy/NSDlcStore;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "savedata/ns_dlclist.xml"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 49
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 50
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 51
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 52
    :cond_0
    new-instance v2, Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    .line 53
    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {v2, v3, p0, v1}, Lcom/thegwchr/fuzzy/NSDlcStore;-><init>(Ljava/nio/file/Path;Ljava/nio/file/Path;[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 52
    :cond_1
    return-object v2

    .line 48
    :catchall_0
    move-exception p0

    if-eqz v0, :cond_2

    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0
.end method

.method private pickZip()V
    .locals 0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPickZip()V

    return-void
.end method

.method private render()V
    .locals 12

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsResetApply()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSizes:Ljava/util/Map;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsRefreshApplied()V

    .line 302
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 303
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSDlcStore;->choices()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSorted(Ljava/util/Map;)Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 304
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 305
    new-instance v3, Landroid/widget/CheckBox;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 306
    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 307
    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/CheckBox;->setTypeface(Landroid/graphics/Typeface;)V

    .line 308
    const/high16 v5, -0x60000000

    invoke-virtual {v3, v5}, Landroid/widget/CheckBox;->setBackgroundColor(I)V

    .line 309
    iget-object v6, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    mul-float/2addr v6, v7

    invoke-virtual {v3, v6}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 310
    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/widget/CheckBox;->setIncludeFontPadding(Z)V

    .line 311
    invoke-virtual {v3, v6}, Landroid/widget/CheckBox;->setMinHeight(I)V

    .line 312
    invoke-virtual {v3, v6}, Landroid/widget/CheckBox;->setMinimumHeight(I)V

    .line 313
    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Landroid/widget/CheckBox;->setSingleLine(Z)V

    .line 314
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v8}, Landroid/widget/CheckBox;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 315
    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 316
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v9, v2}, Lcom/thegwchr/fuzzy/NSDlcStore;->isInstalled(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    const-string v9, ""

    goto :goto_1

    :cond_0
    const-string v9, " (file missing)"

    invoke-static/range {v9 .. v9}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_1
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsRecent:Lcom/thegwchr/fuzzy/NSRecentDlc;

    iget v10, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortMode:I

    invoke-virtual {v9, v2, v8, v10}, Lcom/thegwchr/fuzzy/NSRecentDlc;->label(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/thegwchr/fuzzy/NSNewHighlight;->color(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 317
    iget-object v8, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v8, v2}, Lcom/thegwchr/fuzzy/NSDlcStore;->isEnabled(Ljava/lang/String;)Z

    move-result v8

    invoke-virtual {v3, v8}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 318
    iget-boolean v8, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v8, :cond_2

    iget-object v8, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v8, v2}, Lcom/thegwchr/fuzzy/NSDlcStore;->isInstalled(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v8

    if-eqz v8, :cond_2

    :cond_1
    goto :goto_2

    :cond_2
    move v7, v6

    :goto_2
    invoke-virtual {v3, v7}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 319
    new-instance v7, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0, v2, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/String;Landroid/widget/CheckBox;)V

    invoke-virtual {v3, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 323
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 324
    const/4 v4, 0x2

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 325
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v4, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 326
    const/16 v9, 0x10

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 327
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 328
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v9

    const/high16 v10, 0x42100000    # 36.0f

    mul-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v9

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v4, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSizeRow(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 329
    new-instance v3, Landroid/widget/Button;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 330
    const-string v5, "Delete"

    invoke-static/range {v5 .. v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 331
    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 332
    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v5

    const/high16 v9, 0x41600000    # 14.0f

    mul-float/2addr v5, v9

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 333
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 334
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 335
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 336
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setMinHeight(I)V

    .line 337
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 338
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setMinWidth(I)V

    .line 339
    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v9

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v5

    invoke-virtual {v3, v9, v6, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 340
    invoke-virtual {v3, v6}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 341
    const v5, -0x8889

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 342
    new-instance v5, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0, v2, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda4;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/String;Ljava/util/Map$Entry;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 343
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v2

    mul-float/2addr v2, v10

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v2

    invoke-direct {v1, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    goto/16 :goto_0

    .line 346
    :cond_3
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsUpdateStats()V

    return-void
.end method

.method private scan()V
    .locals 2

    .line 278
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 279
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    .line 280
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    .line 281
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    const-string v1, "Scanning the active game data location\u2026"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 282
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda16;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 299
    return-void
.end method

.method private show(Landroid/widget/LinearLayout;I)V
    .locals 9

    .line 100
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    .line 101
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 102
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    const v2, -0xeeeeef

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 103
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 104
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 105
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    new-instance v5, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda24;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda24;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    const-string v6, "Import Mod"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v5, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->importZip:Landroid/widget/Button;

    .line 108
    new-instance v5, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda25;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda25;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    const-string v6, "Scan Mods"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v5, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scan:Landroid/widget/Button;

    .line 109
    new-instance v5, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda26;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda26;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    const-string v6, "Select All"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v5, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->all:Landroid/widget/Button;

    .line 110
    new-instance v5, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda27;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda27;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    const-string v6, "Deselect All"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v5, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->off:Landroid/widget/Button;

    .line 111
    new-instance v5, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda28;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda28;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    const-string v6, "Apply"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v5, v4}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->apply:Landroid/widget/Button;

    invoke-virtual {v5}, Landroid/widget/Button;->getBackgroundTintList()Landroid/content/res/ColorStateList;

    move-result-object v6

    iput-object v6, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsApplyNormalTint:Landroid/content/res/ColorStateList;

    .line 112
    new-instance v5, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda29;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda29;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    const-string v6, "Custom Vehicles"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v5, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->cars:Landroid/widget/Button;

    .line 113
    new-instance v5, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda30;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda30;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    const-string v6, "Custom Skins"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v5, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->action(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->skins:Landroid/widget/Button;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v5, v3}, Lcom/thegwchr/fuzzy/NSRecovery;->attach(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 114
    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 115
    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 117
    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 118
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 119
    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    const-string v5, "MOD MANAGER"

    invoke-static/range {v5 .. v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsBrandHeader(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 120
    const/16 v3, 0xd

    const v5, -0x423b38

    const-string v8, ""

    invoke-direct {p0, v8, v3, v5}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    .line 121
    const/4 v5, 0x2

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->dp(I)I

    move-result v2

    invoke-virtual {v3, v1, v5, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 122
    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsStatsView(Landroid/widget/LinearLayout;)V

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortBar(Landroid/widget/LinearLayout;)V

    .line 123
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 124
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->entries:Landroid/widget/LinearLayout;

    .line 125
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 126
    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 127
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v3, v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 130
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scan()V

    .line 131
    return-void
.end method


# virtual methods
.method public canLeave()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public close()V
    .locals 2

    .line 42
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    .line 43
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 44
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 45
    :cond_0
    return-void
.end method

.method synthetic lambda$apply$27$com-thegwchr-fuzzy-NSLauncherModManager()V
    .locals 3

    .line 381
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 382
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    .line 383
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    const-string v2, "DLC list saved successfully. Select Sandbox to play."

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v1, v2, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    .line 384
    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    const v0, -0xdc7bb9

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsColorApply(I)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsRefreshApplied()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsUpdateStats()V

    .line 385
    return-void

    .line 381
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$apply$28$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/Exception;)V
    .locals 1

    .line 387
    const-string v0, "Apply"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->fail(Ljava/lang/String;Ljava/lang/Exception;)V

    const v0, -0x42cbc7

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsColorApply(I)V

    return-void
.end method

.method synthetic lambda$apply$29$com-thegwchr-fuzzy-NSLauncherModManager()V
    .locals 3

    .line 379
    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSRecovery;->beforeApply(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSDlcStore;->apply()V

    .line 380
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda7;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 388
    goto :goto_0

    .line 386
    :catch_0
    move-exception v0

    .line 387
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v2, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda8;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 389
    :goto_0
    return-void
.end method

.method synthetic lambda$confirmDelete$23$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/String;)V
    .locals 3

    .line 361
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 362
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    .line 363
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->render()V

    .line 364
    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    .line 365
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Deleted "

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    return-void
.end method

.method synthetic lambda$confirmDelete$24$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/Exception;)V
    .locals 1

    .line 367
    const-string v0, "Delete"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->fail(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method synthetic lambda$confirmDelete$25$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 359
    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v0, p1}, Lcom/thegwchr/fuzzy/NSDlcStore;->delete(Ljava/lang/String;)V

    .line 360
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda9;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 367
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda10;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/Exception;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 368
    :goto_0
    return-void
.end method

.method synthetic lambda$confirmDelete$26$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 354
    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    .line 355
    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    .line 356
    iget-object p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Deleting "

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, "\u2026"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    iget-object p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p4, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda31;

    invoke-direct {p4, p0, p2, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda31;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 369
    return-void
.end method

.method synthetic lambda$editModels$10$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/view/View;)V
    .locals 2

    .line 195
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->txtPicking:Z

    .line 196
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 197
    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 198
    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    const/16 v1, 0x7045

    invoke-virtual {v0, p1, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->txtPicking:Z

    .line 199
    :goto_0
    return-void
.end method

.method synthetic lambda$editModels$11$com-thegwchr-fuzzy-NSLauncherModManager(ZLandroid/view/View;)V
    .locals 1

    .line 201
    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->modelEditor:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->exportText:Ljava/lang/String;

    .line 202
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 203
    const-string v0, "text/plain"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 204
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 205
    if-eqz p1, :cond_0

    const-string p1, "custom_skins.txt"

    goto :goto_0

    :cond_0
    const-string p1, "custom_vehicles.txt"

    :goto_0
    const-string v0, "android.intent.extra.TITLE"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 206
    :try_start_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    const/16 v0, 0x7045

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 207
    goto :goto_1

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->exportText:Ljava/lang/String;

    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p2, p1, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    .line 208
    :goto_1
    return-void
.end method

.method synthetic lambda$editModels$12$com-thegwchr-fuzzy-NSLauncherModManager(ZLandroid/app/AlertDialog;Landroid/view/View;)V
    .locals 1

    .line 211
    :try_start_0
    iget-object p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->modelEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, p1, v0}, Lcom/thegwchr/fuzzy/NSModelLists;->save(Landroid/content/Context;ZLjava/lang/String;)V

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    const-string p2, "Custom list saved."

    invoke-static/range {p2 .. p2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 212
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x1

    invoke-static {p2, p1, p3}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    .line 213
    :goto_0
    return-void
.end method

.method synthetic lambda$editModels$5$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/content/DialogInterface;)V
    .locals 0

    .line 178
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->modelEditor:Landroid/widget/EditText;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->txtPicking:Z

    return-void
.end method

.method synthetic lambda$editModels$6$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/Button;)V
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->modelEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 186
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->modelEditor:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "No models found in applied DLCs. Save to clear list."

    invoke-static/range {p2 .. p2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, "Applied DLC models detected. Save to confirm."

    invoke-static/range {p2 .. p2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    .line 189
    :cond_1
    const/4 p1, 0x1

    invoke-virtual {p3, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 190
    return-void
.end method

.method synthetic lambda$editModels$7$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/widget/Button;Ljava/lang/Exception;)V
    .locals 1

    .line 191
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void
.end method

.method synthetic lambda$editModels$8$com-thegwchr-fuzzy-NSLauncherModManager(ZLandroid/app/AlertDialog;Landroid/widget/Button;)V
    .locals 2

    .line 183
    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/NSModelLists;->detect(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p1

    .line 184
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda13;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 191
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p3, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda14;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Landroid/widget/Button;Ljava/lang/Exception;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 192
    :goto_0
    return-void
.end method

.method synthetic lambda$editModels$9$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/widget/Button;ZLandroid/app/AlertDialog;Landroid/view/View;)V
    .locals 1

    .line 180
    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 181
    iget-object p4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;ZLandroid/app/AlertDialog;Landroid/widget/Button;)V

    invoke-interface {p4, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 193
    return-void
.end method

.method synthetic lambda$importFile$15$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/String;)V
    .locals 2

    .line 267
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSHistory;->refresh(Landroid/content/Context;)V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 268
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    .line 269
    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    .line 270
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    iget v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortMode:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->entries:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 271
    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scan()V

    .line 272
    return-void
.end method

.method synthetic lambda$importFile$16$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/Exception;)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSHistory;->refresh(Landroid/content/Context;)V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "NS_DLC_CONFLICT"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsImportUri:Landroid/net/Uri;

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->applying:Z

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    const-string v0, "DLC already installed"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsConflictDialog(Landroid/net/Uri;)V

    goto :goto_0

    :cond_0
    const-string v0, "Import"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->fail(Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$importFile$17$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/net/Uri;I)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsRecent:Lcom/thegwchr/fuzzy/NSRecentDlc;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSRecentDlc;->begin()V

    invoke-static {}, Lcom/thegwchr/fuzzy/NSHistory;->begin()V

    .line 263
    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 264
    if-eqz p1, :cond_0

    .line 265
    :try_start_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const-string v1, "mods/update/android/dlcpacks"

    invoke-interface {v0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->openStore(Landroid/content/Context;)Lcom/thegwchr/fuzzy/NSDlcStore;

    move-result-object v1

    invoke-virtual {v1}, Lcom/thegwchr/fuzzy/NSDlcStore;->protectedNames()Ljava/util/Set;

    move-result-object v1

    invoke-static {p1, v0, p2, v1}, Lcom/thegwchr/fuzzy/NSArchiveImport;->install(Ljava/io/InputStream;Ljava/nio/file/Path;ILjava/util/Set;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {}, Lcom/thegwchr/fuzzy/NSRecentDlc;->end()V

    invoke-static {v0, p2}, Lcom/thegwchr/fuzzy/NSHistory;->finish(Landroid/content/Context;Ljava/lang/String;)V

    .line 266
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda11;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 273
    if-eqz p1, :cond_2

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 263
    :catchall_0
    move-exception p2

    goto :goto_0

    .line 264
    :cond_0
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    const-string v0, "Cannot open ZIP"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 263
    :goto_0
    if-eqz p1, :cond_1

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 273
    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {}, Lcom/thegwchr/fuzzy/NSRecentDlc;->end()V

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/NSHistory;->failure(Landroid/content/Context;Ljava/lang/Exception;)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda12;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/Exception;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 274
    :cond_2
    :goto_2
    return-void
.end method

.method synthetic lambda$receiveZip$13$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/net/Uri;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 252
    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->importFile(Landroid/net/Uri;I)V

    return-void
.end method

.method synthetic lambda$receiveZip$14$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/net/Uri;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 253
    const/4 p2, 0x2

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->importFile(Landroid/net/Uri;I)V

    return-void
.end method

.method synthetic lambda$render$21$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/String;Landroid/widget/CheckBox;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsResetApply()V

    .line 320
    iget-object p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {p3, p1, p4}, Lcom/thegwchr/fuzzy/NSDlcStore;->setEnabled(Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsUpdateStats()V

    .line 321
    iget-object p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {p3, p1}, Lcom/thegwchr/fuzzy/NSDlcStore;->isInstalled(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    if-nez p4, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 322
    :cond_0
    return-void
.end method

.method synthetic lambda$render$22$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/String;Ljava/util/Map$Entry;Landroid/view/View;)V
    .locals 0

    .line 342
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->confirmDelete(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$scan$18$com-thegwchr-fuzzy-NSLauncherModManager(Lcom/thegwchr/fuzzy/NSDlcStore;)V
    .locals 1

    .line 287
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 288
    :cond_0
    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    .line 289
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->scanned:Z

    .line 290
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/NSDlcStore;->choices()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "No mods installed"

    invoke-static/range {p1 .. p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 291
    :cond_1
    const-string p1, "Select the mods to load in Sandbox, then tap Apply."

    invoke-static/range {p1 .. p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 290
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->render()V

    .line 293
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lock(Z)V

    .line 294
    return-void

    .line 287
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$scan$19$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/Exception;)V
    .locals 1

    .line 296
    const-string v0, "Scan"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->fail(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method synthetic lambda$scan$20$com-thegwchr-fuzzy-NSLauncherModManager()V
    .locals 3

    .line 284
    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->openStore(Landroid/content/Context;)Lcom/thegwchr/fuzzy/NSDlcStore;

    move-result-object v0

    .line 285
    :goto_0
    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSDlcStore;->scan()V

    .line 286
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v2, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda5;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Lcom/thegwchr/fuzzy/NSDlcStore;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 297
    goto :goto_1

    .line 295
    :catch_0
    move-exception v0

    .line 296
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->main:Landroid/os/Handler;

    new-instance v2, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda6;-><init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 298
    :goto_1
    return-void
.end method

.method synthetic lambda$show$1$com-thegwchr-fuzzy-NSLauncherModManager()V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSDlcStore;->registerAll()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->render()V

    return-void
.end method

.method synthetic lambda$show$2$com-thegwchr-fuzzy-NSLauncherModManager()V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->store:Lcom/thegwchr/fuzzy/NSDlcStore;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSDlcStore;->disableAll()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->render()V

    return-void
.end method

.method synthetic lambda$show$3$com-thegwchr-fuzzy-NSLauncherModManager()V
    .locals 1

    .line 112
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->editModels(Z)V

    return-void
.end method

.method synthetic lambda$show$4$com-thegwchr-fuzzy-NSLauncherModManager()V
    .locals 1

    .line 113
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->editModels(Z)V

    return-void
.end method

.method public nsPickZip()V
    .locals 3

    .line 218
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 219
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 220
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 221
    :try_start_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    const/16 v2, 0x7045

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 222
    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    :goto_0
    return-void
.end method

.method public nsSort(I)V
    .locals 2

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->busy:Z

    if-nez v0, :cond_0

    iput p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortMode:I

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSortMark()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->apply:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getBackgroundTintList()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->render()V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public receiveZip(ILandroid/content/Intent;)V
    .locals 7

    .line 226
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->exportText:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eqz v0, :cond_3

    .line 227
    iput-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->exportText:Ljava/lang/String;

    .line 228
    if-ne p1, v4, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 229
    :try_start_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const-string v2, "wt"

    invoke-virtual {p1, p2, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 230
    if-eqz p1, :cond_0

    .line 231
    :try_start_1
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 232
    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    const-string v0, "TXT exported"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, v3}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 233
    if-eqz p1, :cond_2

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 229
    :catchall_0
    move-exception p2

    goto :goto_0

    .line 230
    :cond_0
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    const-string v0, "Cannot create TXT"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 229
    :goto_0
    if-eqz p1, :cond_1

    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 233
    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v1}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    .line 235
    :cond_2
    :goto_2
    return-void

    .line 237
    :cond_3
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->txtPicking:Z

    if-eqz v0, :cond_8

    .line 238
    iput-boolean v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->txtPicking:Z

    .line 239
    if-ne p1, v4, :cond_7

    if-eqz p2, :cond_7

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->modelEditor:Landroid/widget/EditText;

    if-eqz p1, :cond_7

    .line 240
    :try_start_6
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 241
    :try_start_7
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 242
    :goto_3
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-eq v2, v4, :cond_5

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    add-int/2addr v5, v2

    const/high16 v6, 0x200000

    if-gt v5, v6, :cond_4

    invoke-virtual {p2, v0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_3

    :cond_4
    new-instance p2, Ljava/io/IOException;

    const-string v0, "TXT too large"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 243
    :cond_5
    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->modelEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-virtual {p2, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lcom/thegwchr/fuzzy/NSModelLists;->merge(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 244
    if-eqz p1, :cond_7

    :try_start_8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    goto :goto_5

    .line 240
    :catchall_2
    move-exception p2

    if-eqz p1, :cond_6

    :try_start_9
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    :try_start_a
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw p2
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    .line 244
    :catch_1
    move-exception p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v1}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    .line 246
    :cond_7
    :goto_5
    return-void

    .line 248
    :cond_8
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager;->closed:Z

    if-nez v0, :cond_a

    if-ne p1, v4, :cond_a

    if-eqz p2, :cond_a

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_9

    goto :goto_6

    .line 249
    :cond_9
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->importFile(Landroid/net/Uri;I)V

    .line 255
    return-void

    .line 248
    :cond_a
    :goto_6
    return-void
.end method
