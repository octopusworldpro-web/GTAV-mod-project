.class public Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;
.super Landroid/app/Activity;
.source "RpfTextEditorActivity.java"


# static fields
.field public static final EXTRA_ENTRY_PATH:Ljava/lang/String; = "extra_entry_path"

.field public static final EXTRA_RPF_PATH:Ljava/lang/String; = "extra_rpf_path"


# instance fields
.field private archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

.field private btnSave:Landroid/widget/TextView;

.field private entryPath:Ljava/lang/String;

.field private etContent:Landroid/widget/EditText;

.field private rpfPath:Ljava/lang/String;

.field private targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

.field private tvPath:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$QQORpUIQ_ti5ArBbeTYXqbol1EM(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->lambda$buildUI$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$owVKfzn1gWweW4-_awJeG-CpZ88(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->lambda$buildUI$0(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private buildUI()V
    .locals 16

    .line 52
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/openiv/gtavloader/ui/Glass;->enableEdgeToEdge(Landroid/app/Activity;)V

    .line 53
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 54
    .local v1, "root":Landroid/widget/FrameLayout;
    new-instance v2, Lcom/openiv/gtavloader/ui/AuroraView;

    invoke-direct {v2, v0}, Lcom/openiv/gtavloader/ui/AuroraView;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 56
    .local v2, "col":Landroid/widget/LinearLayout;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 57
    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v9

    invoke-static {v2, v6, v7, v8, v9}, Lcom/openiv/gtavloader/ui/Glass;->applySystemBarPadding(Landroid/view/View;IIII)V

    .line 58
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 61
    .local v6, "head":Landroid/widget/LinearLayout;
    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 62
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->entryPath:Ljava/lang/String;

    const/4 v8, 0x2

    const v9, -0xb0901

    invoke-static {v0, v7, v5, v9, v8}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->tvPath:Landroid/widget/TextView;

    .line 63
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->tvPath:Landroid/widget/TextView;

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 64
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->tvPath:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 65
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->tvPath:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x0

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    const-string v7, "Save"

    const-string v8, "Save"

    invoke-static {v7, v8}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v8, v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;)V

    invoke-static {v0, v7, v3, v8}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->btnSave:Landroid/widget/TextView;

    .line 67
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 68
    .local v7, "sl":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {v0, v8}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 69
    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->btnSave:Landroid/widget/TextView;

    invoke-virtual {v6, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    const-string v8, "Close"

    const-string v13, "Close"

    invoke-static {v8, v13}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v13, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v13, v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$$ExternalSyntheticLambda1;-><init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;)V

    invoke-static {v0, v8, v10, v13}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    .line 71
    .local v8, "close":Landroid/widget/TextView;
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 72
    .local v13, "cl":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v11

    iput v11, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 73
    invoke-virtual {v6, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    new-instance v11, Landroid/widget/ScrollView;

    invoke-direct {v11, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 77
    .local v11, "scrollView":Landroid/widget/ScrollView;
    invoke-virtual {v11, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 78
    new-instance v14, Landroid/widget/HorizontalScrollView;

    invoke-direct {v14, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 79
    .local v14, "horizontal":Landroid/widget/HorizontalScrollView;
    invoke-virtual {v14, v3}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 80
    new-instance v15, Landroid/widget/EditText;

    invoke-direct {v15, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v15, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    .line 81
    iget-object v15, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    invoke-static {v0}, Lcom/openiv/gtavloader/ui/Glass;->insetBackground(Landroid/content/Context;)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 82
    iget-object v10, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    invoke-virtual {v10, v9}, Landroid/widget/EditText;->setTextColor(I)V

    .line 83
    iget-object v9, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    sget-object v10, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 84
    iget-object v9, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 85
    iget-object v9, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v5

    invoke-virtual {v9, v15, v10, v12, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 86
    iget-object v5, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    const v9, 0x800033

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setGravity(I)V

    .line 87
    iget-object v5, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setHorizontallyScrolling(Z)V

    .line 88
    iget-object v3, v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v3, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v14, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 91
    .local v3, "el":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 92
    invoke-virtual {v2, v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->setContentView(Landroid/view/View;)V

    .line 94
    return-void
.end method

.method private dp(F)I
    .locals 1
    .param p1, "f"    # F

    .line 209
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$buildUI$0(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 66
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->saveFileContent()V

    return-void
.end method

.method private synthetic lambda$buildUI$1(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 70
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->finish()V

    return-void
.end method

.method private loadFileContent()V
    .locals 2

    .line 106
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$1;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$1;-><init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 111
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 112
    return-void
.end method

.method private saveFileContent()V
    .locals 3

    .line 158
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    if-nez v0, :cond_0

    goto :goto_0

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->btnSave:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 163
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->btnSave:Landroid/widget/TextView;

    const-string v1, "Saving..."

    const-string v2, "Saving..."

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 165
    .local v0, "string":Ljava/lang/String;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$4;

    invoke-direct {v2, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$4;-><init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 170
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 171
    return-void

    .line 159
    .end local v0    # "string":Ljava/lang/String;
    :cond_1
    :goto_0
    const-string v0, "Archive is not ready for writing"

    const-string v2, "Archive not ready for writing"

    invoke-static {v0, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 160
    return-void
.end method


# virtual methods
.method public onBuildUIAction0(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 97
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->saveFileContent()V

    .line 98
    return-void
.end method

.method public onBuildUIAction1(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 102
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->finish()V

    .line 103
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 38
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-static {p0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->init(Landroid/content/Context;)Z

    .line 40
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "extra_rpf_path"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->rpfPath:Ljava/lang/String;

    .line 41
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "extra_entry_path"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->entryPath:Ljava/lang/String;

    .line 42
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->rpfPath:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->entryPath:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->buildUI()V

    .line 47
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->loadFileContent()V

    goto :goto_1

    .line 43
    :cond_1
    :goto_0
    const-string v0, "File parameters not specified"

    const-string v1, "File parameters not specified"

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 44
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->finish()V

    .line 49
    :goto_1
    return-void
.end method

.method public synthLambda_loadFileContent$2(Ljava/lang/String;)V
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .line 148
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 149
    return-void
.end method

.method public synthLambda_loadFileContent$3(Ljava/lang/Throwable;)V
    .locals 4
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Load error: "

    const-string v2, "Load error: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 154
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->etContent:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "File load error:\n"

    const-string v3, "File load error:\n"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 155
    return-void
.end method

.method public synthLambda_loadFileContent$4()V
    .locals 5

    .line 117
    const-string v0, " not found in archive"

    :try_start_0
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-direct {v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;-><init>()V

    iput-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    .line 118
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->rpfPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->open(Ljava/io/File;)V

    .line 119
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 120
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getAllEntries()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 121
    .local v2, "rpfEntry":Lcom/openiv/gtavloader/rpf/RpfEntry;
    invoke-virtual {v2}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->entryPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 122
    move-object v1, v2

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    iput-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 123
    goto :goto_1

    .line 125
    .end local v2    # "rpfEntry":Lcom/openiv/gtavloader/rpf/RpfEntry;
    :cond_0
    goto :goto_0

    .line 126
    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    if-eqz v1, :cond_2

    .line 129
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-virtual {v1, v2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->extractFileBytes(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 130
    .local v0, "str":Ljava/lang/String;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$2;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$2;-><init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 143
    .end local v0    # "str":Ljava/lang/String;
    goto :goto_2

    .line 127
    :cond_2
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "File "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->entryPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " not found in archive"

    invoke-static {v3, v0}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "File "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->entryPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    :catchall_0
    move-exception v0

    .line 137
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$3;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$3;-><init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 144
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_2
    return-void
.end method

.method public synthLambda_saveFileContent$5()V
    .locals 3

    .line 195
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->btnSave:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 196
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->btnSave:Landroid/widget/TextView;

    const-string v1, "Save"

    const-string v2, "Save"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    const-string v0, "File saved to RPF successfully!"

    const-string v1, "File successfully saved to RPF!"

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 198
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->setResult(I)V

    .line 199
    return-void
.end method

.method public synthLambda_saveFileContent$6(Ljava/lang/Throwable;)V
    .locals 4
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 203
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->btnSave:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 204
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->btnSave:Landroid/widget/TextView;

    const-string v2, "Save"

    const-string v3, "Save"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Save error: "

    const-string v3, "Save error: "

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 206
    return-void
.end method

.method public synthLambda_saveFileContent$7(Ljava/lang/String;)V
    .locals 4
    .param p1, "str"    # Ljava/lang/String;

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    iget-object v3, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileSize()I

    move-result v3

    if-gtz v3, :cond_1

    iget-object v3, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->targetEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isTextOrXml()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v3, 0x1

    :goto_1
    invoke-virtual {v0, v1, v2, v3}, Lcom/openiv/gtavloader/rpf/RpfArchive;->replaceFile(Lcom/openiv/gtavloader/rpf/RpfFileEntry;[BZ)V

    .line 177
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$5;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$5;-><init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    goto :goto_2

    .line 183
    :catchall_0
    move-exception v0

    .line 184
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$6;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$6;-><init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 191
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_2
    return-void
.end method
