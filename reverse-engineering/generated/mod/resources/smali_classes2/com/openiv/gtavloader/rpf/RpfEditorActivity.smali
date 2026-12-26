.class public Lcom/openiv/gtavloader/rpf/RpfEditorActivity;
.super Landroid/app/Activity;
.source "RpfEditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;
    }
.end annotation


# static fields
.field private static final GAME_PKG:Ljava/lang/String; = "com.thegwchr.fuzzy"

.field private static final KEY_LAST_RPF:Ljava/lang/String; = "last_rpf_path"

.field private static final PREFS_NAME:Ljava/lang/String; = "rpf_editor_prefs"

.field private static final REQ_ADD_FILE:I = 0x7d3

.field private static final REQ_EDIT_TEXT:I = 0x7d4

.field private static final REQ_PICK_RPF:I = 0x7d1

.field private static final REQ_REPLACE_FILE:I = 0x7d2


# instance fields
.field private adapter:Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;

.field private archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

.field private final archiveStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private btnUp:Landroid/widget/TextView;

.field private currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

.field private final displayedEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/openiv/gtavloader/rpf/RpfEntry;",
            ">;"
        }
    .end annotation
.end field

.field private etSearch:Landroid/widget/EditText;

.field private lvEntries:Landroid/widget/ListView;

.field private pendingReplaceEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

.field private tvArchiveInfo:Landroid/widget/TextView;

.field private tvCurrentPath:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$HbYVjCZ9Hr7wEyTN8pw2OtyGuiU(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lambda$buildUI$6(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$KtrgOMTRCC57lkr9UmNZdhYZ9Vg(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lambda$buildUI$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z8OhvJ5u3hdZ-Qyht_Hbk3CYnVE(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lambda$buildUI$5(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$deBRtdviRHUk8YIUdq6uLlpCywM(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lambda$buildUI$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qk-7ssp_pnx_QfxXQV260UmAbpo(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lambda$buildUI$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uIZcx1Gp2zdAeIj5vQRUGQ5y6G8(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lambda$buildUI$4(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wQsUJ-90fcB2aepX1VPt7XMsT38(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lambda$buildUI$0(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdisplayedEntries(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->displayedEntries:Ljava/util/List;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->displayedEntries:Ljava/util/List;

    .line 57
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archiveStack:Ljava/util/Stack;

    return-void
.end method

.method private addFileFromUri(Landroid/net/Uri;)V
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;

    .line 869
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->queryFileName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 870
    .local v0, "strQueryFileName":Ljava/lang/String;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$33;

    invoke-direct {v2, p0, p1, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$33;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 875
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 876
    return-void
.end method

.method private buildUI()V
    .locals 16

    .line 81
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/openiv/gtavloader/ui/Glass;->enableEdgeToEdge(Landroid/app/Activity;)V

    .line 82
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 83
    .local v1, "root":Landroid/widget/FrameLayout;
    new-instance v2, Lcom/openiv/gtavloader/ui/AuroraView;

    invoke-direct {v2, v0}, Lcom/openiv/gtavloader/ui/AuroraView;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    .local v2, "col":Landroid/widget/LinearLayout;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v6

    invoke-virtual {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v7

    invoke-virtual {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v8

    invoke-virtual {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v9

    invoke-static {v2, v6, v7, v8, v9}, Lcom/openiv/gtavloader/ui/Glass;->applySystemBarPadding(Landroid/view/View;IIII)V

    .line 87
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    const-string v6, "RPF editor"

    const-string v7, "RPF Editor"

    invoke-static {v6, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41b00000    # 22.0f

    const v8, -0xb0901

    const/4 v9, 0x2

    invoke-static {v0, v6, v7, v8, v9}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    const-string v6, "Archive not open"

    const-string v7, "No archive open"

    invoke-static {v6, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41400000    # 12.0f

    const v10, -0x470b0901

    const/4 v11, 0x0

    invoke-static {v0, v6, v7, v10, v11}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->tvArchiveInfo:Landroid/widget/TextView;

    .line 91
    iget-object v6, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->tvArchiveInfo:Landroid/widget/TextView;

    const/4 v10, 0x4

    invoke-static {v0, v10}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v2, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 94
    .local v6, "bar":Landroid/widget/LinearLayout;
    new-array v10, v10, [Landroid/widget/TextView;

    .line 95
    const-string v12, "Open"

    const-string v13, "Open"

    invoke-static {v12, v13}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v13, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-static {v0, v12, v3, v13}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    aput-object v12, v10, v11

    .line 96
    const-string v12, "+ File"

    const-string v13, "+ File"

    invoke-static {v12, v13}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v13, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda1;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-static {v0, v12, v11, v13}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    aput-object v12, v10, v3

    .line 97
    const-string v12, "+ Folder"

    const-string v13, "+ Folder"

    invoke-static {v12, v13}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda2;

    invoke-direct {v13, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda2;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-static {v0, v12, v11, v13}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    aput-object v12, v10, v9

    .line 98
    const-string v9, "Extract"

    const-string v12, "Extract"

    invoke-static {v9, v12}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v12, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v12, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda3;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-static {v0, v9, v11, v12}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v9

    const/4 v12, 0x3

    aput-object v9, v10, v12

    .line 99
    .local v10, "actions":[Landroid/widget/TextView;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    array-length v13, v10

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, 0x40c00000    # 6.0f

    const/4 v5, -0x2

    if-ge v9, v13, :cond_1

    .line 100
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v11, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 101
    .local v13, "lp":Landroid/widget/LinearLayout$LayoutParams;
    if-lez v9, :cond_0

    .line 102
    invoke-virtual {v0, v15}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v5

    iput v5, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 104
    :cond_0
    aget-object v5, v10, v9

    invoke-virtual {v6, v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    .end local v13    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    add-int/lit8 v9, v9, 0x1

    const/high16 v5, 0x41600000    # 14.0f

    goto :goto_0

    .line 106
    .end local v9    # "i":I
    :cond_1
    const/16 v9, 0xc

    invoke-static {v0, v9}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    .local v9, "pathRow":Landroid/widget/LinearLayout;
    const/16 v13, 0x10

    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 110
    const/high16 v13, 0x41000000    # 8.0f

    invoke-virtual {v0, v13}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v13

    invoke-virtual {v0, v15}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v7}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v14

    invoke-virtual {v0, v15}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v15

    invoke-virtual {v9, v13, v3, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 111
    const/high16 v3, 0x41800000    # 16.0f

    const v13, 0x3dcccccd    # 0.1f

    invoke-static {v0, v3, v4, v13}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v3

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 112
    const-string v3, "\u25b2 Up"

    const-string v13, "\u25b2 Up"

    invoke-static {v3, v13}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v13, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda4;

    invoke-direct {v13, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda4;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-static {v0, v3, v12, v13}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->btnUp:Landroid/widget/TextView;

    .line 113
    iget-object v3, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->btnUp:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    const-string v3, "/"

    invoke-static {v0, v3, v7, v8, v11}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->tvCurrentPath:Landroid/widget/TextView;

    .line 115
    iget-object v3, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->tvCurrentPath:Landroid/widget/TextView;

    sget-object v7, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 116
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v11, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 117
    .local v3, "pl":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 118
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->tvCurrentPath:Landroid/widget/TextView;

    invoke-virtual {v9, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    const/16 v7, 0xa

    invoke-static {v0, v7}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v2, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v12, Landroid/widget/EditText;

    invoke-direct {v12, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v12, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    .line 122
    iget-object v12, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    const-string v13, "Search in current folder\u2026"

    const-string v14, "Search this folder\u2026"

    invoke-static {v13, v14}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 123
    iget-object v12, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    const v13, -0x7f0b0901

    invoke-virtual {v12, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 124
    iget-object v12, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    invoke-virtual {v12, v8}, Landroid/widget/EditText;->setTextColor(I)V

    .line 125
    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    const/high16 v12, 0x41500000    # 13.0f

    invoke-virtual {v8, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 126
    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    const/4 v12, 0x1

    invoke-virtual {v8, v12}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 127
    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    invoke-static {v0}, Lcom/openiv/gtavloader/ui/Glass;->insetBackground(Landroid/content/Context;)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 128
    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v0, v12}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v13

    invoke-virtual {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v14

    invoke-virtual {v0, v12}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v12

    invoke-virtual {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v15

    invoke-virtual {v8, v13, v14, v12, v15}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 129
    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    invoke-static {v0, v7}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    new-instance v8, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$1;

    invoke-direct {v8, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$1;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 145
    new-instance v7, Landroid/widget/ListView;

    invoke-direct {v7, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lvEntries:Landroid/widget/ListView;

    .line 146
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lvEntries:Landroid/widget/ListView;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 147
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lvEntries:Landroid/widget/ListView;

    const v12, 0x106000d

    invoke-virtual {v7, v12}, Landroid/widget/ListView;->setSelector(I)V

    .line 148
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lvEntries:Landroid/widget/ListView;

    invoke-virtual {v7, v11}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 149
    new-instance v7, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;

    invoke-direct {v7, v0, v8}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEditorActivity-IA;)V

    iput-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->adapter:Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;

    .line 150
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lvEntries:Landroid/widget/ListView;

    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->adapter:Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;

    invoke-virtual {v7, v8}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 151
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lvEntries:Landroid/widget/ListView;

    new-instance v8, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda5;

    invoke-direct {v8, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda5;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 152
    iget-object v7, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lvEntries:Landroid/widget/ListView;

    new-instance v8, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda6;

    invoke-direct {v8, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$$ExternalSyntheticLambda6;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 153
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 154
    .local v7, "ll":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v0, v5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 155
    iget-object v4, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->lvEntries:Landroid/widget/ListView;

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->setContentView(Landroid/view/View;)V

    .line 157
    return-void
.end method

.method private createBarButton(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 4
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "str2"    # Ljava/lang/String;
    .param p3, "onClickListener"    # Landroid/view/View$OnClickListener;

    .line 206
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 207
    .local v0, "button":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 208
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 209
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 210
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 211
    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 212
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    return-object v0
.end method

.method private enterDirectory(Lcom/openiv/gtavloader/rpf/RpfDirectory;)V
    .locals 2
    .param p1, "rpfDirectory"    # Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 321
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 322
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 323
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    .line 324
    return-void
.end method

.method private extractCurrentFolder()V
    .locals 1

    .line 779
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    if-nez v0, :cond_0

    goto :goto_0

    .line 782
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->extractEntry(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 783
    return-void

    .line 780
    :cond_1
    :goto_0
    return-void
.end method

.method private extractEntry(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 4
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 734
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OpenIV_Extracted/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 735
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 736
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;

    invoke-direct {v2, p0, p1, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 741
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 742
    return-void
.end method

.method private handleFileClick(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V
    .locals 3
    .param p1, "rpfFileEntry"    # Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 365
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isNestedRpf()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 366
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openNestedRpf(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    .line 367
    return-void

    .line 369
    :cond_0
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isTextOrXml()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 370
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 371
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "extra_rpf_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 372
    const-string v1, "extra_entry_path"

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 373
    const/16 v1, 0x7d4

    invoke-virtual {p0, v0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 374
    return-void

    .line 376
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_1
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->showEntryContextMenu(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 377
    return-void
.end method

.method private synthetic lambda$buildUI$0(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 95
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptOpenRpf()V

    return-void
.end method

.method private synthetic lambda$buildUI$1(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 96
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptAddFile()V

    return-void
.end method

.method private synthetic lambda$buildUI$2(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 97
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptAddDirectory()V

    return-void
.end method

.method private synthetic lambda$buildUI$3(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 98
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->extractCurrentFolder()V

    return-void
.end method

.method private synthetic lambda$buildUI$4(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 112
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->navigateUp()V

    return-void
.end method

.method private synthetic lambda$buildUI$5(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .param p1, "a"    # Landroid/widget/AdapterView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "i"    # I
    .param p4, "l"    # J

    .line 151
    invoke-virtual/range {p0 .. p5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_buildUI$5(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method private synthetic lambda$buildUI$6(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 1
    .param p1, "a"    # Landroid/widget/AdapterView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "i"    # I
    .param p4, "l"    # J

    .line 152
    invoke-virtual/range {p0 .. p5}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_buildUI$6(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z

    move-result v0

    return v0
.end method

.method private navigateUp()V
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getParent()Lcom/openiv/gtavloader/rpf/RpfDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 328
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getParent()Lcom/openiv/gtavloader/rpf/RpfDirectory;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 329
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 330
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    goto :goto_0

    .line 331
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archiveStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 332
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archiveStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openRpf(Ljava/io/File;)V

    .line 334
    :cond_1
    :goto_0
    return-void
.end method

.method private openNestedRpf(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V
    .locals 2
    .param p1, "rpfFileEntry"    # Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 380
    const-string v0, "Extracting to temporary cache..."

    const-string v1, "Extracting to temp cache..."

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 381
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$6;

    invoke-direct {v1, p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$6;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 386
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 387
    return-void
.end method

.method private openRpf(Ljava/io/File;)V
    .locals 2
    .param p1, "file"    # Ljava/io/File;

    .line 274
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$3;

    invoke-direct {v1, p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$3;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 279
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 280
    return-void
.end method

.method private promptAddDirectory()V
    .locals 5

    .line 479
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-nez v0, :cond_0

    goto :goto_0

    .line 482
    :cond_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 483
    .local v0, "editText":Landroid/widget/EditText;
    const-string v1, "New folder name"

    const-string v2, "New folder name"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 484
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 485
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\ud83d\udcc1 Create new folder"

    const-string v3, "\ud83d\udcc1 Create New Folder"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Create"

    const-string v3, "Create"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$10;

    invoke-direct {v3, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$10;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 490
    const-string v2, "Cancel"

    const-string v3, "Cancel"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move-object v4, v3

    check-cast v4, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 491
    return-void

    .line 480
    .end local v0    # "editText":Landroid/widget/EditText;
    :cond_1
    :goto_0
    return-void
.end method

.method private promptAddFile()V
    .locals 4

    .line 539
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-nez v0, :cond_0

    goto :goto_0

    .line 542
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u2795 Add file to archive"

    const-string v2, "\u2795 Add File to Archive"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "\ud83d\udcc2 Choose file from device"

    const-string v3, "\ud83d\udcc2 Choose file from device"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "\ud83d\udcdd Create new XML / text file"

    const-string v3, "\ud83d\udcdd Create new XML / Text file"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$14;

    invoke-direct {v2, p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$14;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 547
    const-string v1, "Cancel"

    const-string v2, "Cancel"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 548
    return-void

    .line 540
    :cond_1
    :goto_0
    return-void
.end method

.method private promptCreateNewTextFile()V
    .locals 5

    .line 562
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 563
    .local v0, "editText":Landroid/widget/EditText;
    const-string v1, "For example: setup2.xml or custom.meta"

    const-string v2, "E.g.: setup2.xml or custom.meta"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 564
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 565
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\ud83d\udcdd Create new text file"

    const-string v3, "\ud83d\udcdd Create New Text File"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Create"

    const-string v3, "Create"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$15;

    invoke-direct {v3, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$15;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 570
    const-string v2, "Cancel"

    const-string v3, "Cancel"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move-object v4, v3

    check-cast v4, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 571
    return-void
.end method

.method private promptDelete(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 4
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 684
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\ud83d\uddd1 Delete"

    const-string v2, "\ud83d\uddd1 Delete"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Are you sure you want to delete \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' from the archive?"

    const-string v3, "\' from the archive?"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Are you sure you want to delete \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' from archive?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Delete"

    const-string v2, "Delete"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$23;

    invoke-direct {v2, p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$23;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 689
    const-string v1, "Cancel"

    const-string v2, "Cancel"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 690
    return-void
.end method

.method private promptOpenRpf()V
    .locals 9

    .line 217
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 218
    .local v0, "arrayList":Ljava/util/ArrayList;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 219
    .local v1, "arrayList2":Ljava/util/ArrayList;
    new-instance v2, Ljava/io/File;

    const-string v3, "/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods/update/update.rpf"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 220
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 221
    const-string v3, "mods/update/update.rpf"

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/update/update.rpf"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 225
    .local v3, "file2":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 226
    const-string v4, "game/update/update.rpf (Original)"

    const-string v5, "game/update/update.rpf (Original)"

    invoke-static {v4, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 229
    :cond_1
    new-instance v4, Ljava/io/File;

    const-string v5, "/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/common.rpf"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 230
    .local v4, "file3":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 231
    const-string v5, "game/common.rpf"

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 232
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 234
    :cond_2
    new-instance v5, Ljava/io/File;

    const-string v6, "/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods"

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x4

    invoke-direct {p0, v5, v0, v1, v6}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->scanForRpfs(Ljava/io/File;Ljava/util/List;Ljava/util/List;I)V

    .line 235
    const-string v5, "\ud83d\udcc2 Choose any RPF file from storage..."

    const-string v6, "\ud83d\udcc2 Choose any RPF file from storage..."

    invoke-static {v5, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 237
    new-instance v6, Landroid/app/AlertDialog$Builder;

    invoke-direct {v6, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v7, "Choose an RPF archive"

    const-string v8, "Choose RPF Archive"

    invoke-static {v7, v8}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/CharSequence;

    new-instance v8, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$2;

    invoke-direct {v8, p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$2;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 242
    const-string v7, "Cancel"

    const-string v8, "Cancel"

    invoke-static {v7, v8}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v8, v5

    check-cast v8, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 243
    return-void
.end method

.method private promptRename(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 5
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 627
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 628
    .local v0, "editText":Landroid/widget/EditText;
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 629
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 630
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u270f Rename: "

    const-string v4, "\u270f Rename: "

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Save"

    const-string v3, "Save"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;

    invoke-direct {v3, p0, v0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/widget/EditText;Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 635
    const-string v2, "Cancel"

    const-string v3, "Cancel"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move-object v4, v3

    check-cast v4, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 636
    return-void
.end method

.method private queryFileName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 8
    .param p1, "uri"    # Landroid/net/Uri;

    .line 941
    const/4 v1, 0x0

    .line 942
    .local v1, "string":Ljava/lang/String;
    const-string v0, "content"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 944
    :try_start_0
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    .end local p1    # "uri":Landroid/net/Uri;
    .local v3, "uri":Landroid/net/Uri;
    :try_start_1
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 945
    .local p1, "cursorQuery":Landroid/database/Cursor;
    if-eqz p1, :cond_2

    .line 947
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    move v2, v0

    .local v2, "columnIndex":I
    if-ltz v0, :cond_0

    .line 948
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v1, v0

    .line 959
    .end local v2    # "columnIndex":I
    :cond_0
    goto :goto_1

    .line 950
    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 951
    .local v2, "th":Ljava/lang/Throwable;
    if-eqz p1, :cond_1

    .line 953
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 956
    goto :goto_0

    .line 954
    :catchall_1
    move-exception v0

    .line 955
    .local v0, "th2":Ljava/lang/Throwable;
    :try_start_4
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 958
    .end local v0    # "th2":Ljava/lang/Throwable;
    :cond_1
    :goto_0
    nop

    .end local v1    # "string":Ljava/lang/String;
    .end local v3    # "uri":Landroid/net/Uri;
    throw v2

    .line 961
    .end local v2    # "th":Ljava/lang/Throwable;
    .restart local v1    # "string":Ljava/lang/String;
    .restart local v3    # "uri":Landroid/net/Uri;
    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    .line 962
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 965
    .end local p1    # "cursorQuery":Landroid/database/Cursor;
    :cond_3
    goto :goto_2

    .line 964
    :catchall_2
    move-exception v0

    goto :goto_2

    .end local v3    # "uri":Landroid/net/Uri;
    .local p1, "uri":Landroid/net/Uri;
    :catchall_3
    move-exception v0

    move-object v3, p1

    .end local p1    # "uri":Landroid/net/Uri;
    .restart local v3    # "uri":Landroid/net/Uri;
    goto :goto_2

    .line 942
    .end local v3    # "uri":Landroid/net/Uri;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_4
    move-object v3, p1

    .line 967
    .end local p1    # "uri":Landroid/net/Uri;
    .restart local v3    # "uri":Landroid/net/Uri;
    :goto_2
    if-nez v1, :cond_5

    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    move-object v1, p1

    if-eqz p1, :cond_5

    const/16 p1, 0x2f

    invoke-virtual {v1, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    move v0, p1

    .local v0, "iLastIndexOf":I
    const/4 v2, -0x1

    if-eq p1, v2, :cond_5

    .line 968
    add-int/lit8 p1, v0, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 970
    .end local v0    # "iLastIndexOf":I
    :cond_5
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_3

    :cond_6
    move-object p1, v1

    goto :goto_4

    :cond_7
    :goto_3
    const-string p1, "file.bin"

    :goto_4
    return-object p1
.end method

.method private readUriBytes(Landroid/net/Uri;)[B
    .locals 5
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 910
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 912
    .local v0, "inputStreamOpenInputStream":Ljava/io/InputStream;
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 913
    .local v1, "byteArrayOutputStream":Ljava/io/ByteArrayOutputStream;
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 915
    .local v2, "bArr":[B
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .line 916
    .local v3, "i":I
    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    .line 917
    nop

    .line 921
    .end local v3    # "i":I
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    .line 922
    .local v3, "byteArray":[B
    if-eqz v0, :cond_0

    .line 923
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 925
    :cond_0
    return-object v3

    .line 919
    .local v3, "i":I
    :cond_1
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 920
    .end local v3    # "i":I
    goto :goto_0

    .line 926
    .end local v1    # "byteArrayOutputStream":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "bArr":[B
    :catchall_0
    move-exception v1

    .line 927
    .local v1, "th":Ljava/lang/Throwable;
    if-eqz v0, :cond_2

    .line 929
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 932
    goto :goto_1

    .line 930
    :catchall_1
    move-exception v2

    .line 931
    .local v2, "th2":Ljava/lang/Throwable;
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 934
    .end local v2    # "th2":Ljava/lang/Throwable;
    :cond_2
    :goto_1
    throw v1
.end method

.method private refreshFolderView()V
    .locals 4

    .line 338
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-nez v0, :cond_0

    .line 339
    return-void

    .line 341
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getFile()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 344
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .local v0, "str":Ljava/lang/String;
    goto :goto_1

    .line 342
    .end local v0    # "str":Ljava/lang/String;
    :cond_2
    :goto_0
    const-string v0, ""

    .line 346
    .restart local v0    # "str":Ljava/lang/String;
    :goto_1
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->tvCurrentPath:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 347
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->btnUp:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v2}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getParent()Lcom/openiv/gtavloader/rpf/RpfDirectory;

    move-result-object v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archiveStack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    goto :goto_2

    :cond_3
    const/4 v2, 0x1

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 348
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->etSearch:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->applyFilter(Ljava/lang/String;)V

    .line 349
    return-void
.end method

.method private replaceEntryFromUri(Lcom/openiv/gtavloader/rpf/RpfFileEntry;Landroid/net/Uri;)V
    .locals 2
    .param p1, "rpfFileEntry"    # Lcom/openiv/gtavloader/rpf/RpfFileEntry;
    .param p2, "uri"    # Landroid/net/Uri;

    .line 829
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;

    invoke-direct {v1, p0, p2, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/net/Uri;Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 834
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 835
    return-void
.end method

.method private scanForRpfs(Ljava/io/File;Ljava/util/List;Ljava/util/List;I)V
    .locals 6
    .param p1, "file"    # Ljava/io/File;
    .param p4, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;I)V"
        }
    .end annotation

    .line 260
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p3, "list2":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    if-lez p4, :cond_4

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x14

    if-ge v0, v1, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    move-object v1, v0

    .local v1, "fileArrListFiles":[Ljava/io/File;
    if-nez v0, :cond_0

    goto :goto_2

    .line 263
    :cond_0
    array-length v0, v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, v1, v2

    .line 264
    .local v3, "file2":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 265
    add-int/lit8 v4, p4, -0x1

    invoke-direct {p0, v3, p2, p3, v4}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->scanForRpfs(Ljava/io/File;Ljava/util/List;Ljava/util/List;I)V

    goto :goto_1

    .line 266
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ".rpf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p3, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 267
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mods: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 268
    invoke-interface {p3, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 263
    .end local v3    # "file2":Ljava/io/File;
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 271
    :cond_3
    return-void

    .line 261
    .end local v1    # "fileArrListFiles":[Ljava/io/File;
    :cond_4
    :goto_2
    return-void
.end method

.method private showEntryContextMenu(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 5
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 428
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 429
    .local v0, "arrayList":Ljava/util/ArrayList;
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    move-object v1, p1

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isTextOrXml()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 430
    const-string v1, "\ud83d\udcdd Edit XML / Text"

    const-string v2, "\ud83d\udcdd Edit XML / Text"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 432
    :cond_0
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    move-object v1, p1

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isNestedRpf()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 433
    const-string v1, "\ud83d\udce6 Open as RPF"

    const-string v2, "\ud83d\udce6 Open as RPF"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 435
    :cond_1
    const-string v1, "\u270f Rename"

    const-string v2, "\u270f Rename"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 436
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    .line 437
    const-string v1, "\ud83d\udd04 Replace with file from device"

    const-string v2, "\ud83d\udd04 Replace with file from device"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 439
    :cond_2
    const-string v1, "\u2b07 Extract to device"

    const-string v2, "\u2b07 Extract to device"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 440
    const-string v1, "\ud83d\uddd1 Delete"

    const-string v2, "\ud83d\uddd1 Delete"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 441
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$9;

    invoke-direct {v3, p0, v0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$9;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/util/ArrayList;Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 446
    const-string v2, "Cancel"

    const-string v3, "Cancel"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move-object v4, v3

    check-cast v4, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 447
    return-void
.end method


# virtual methods
.method public applyFilter(Ljava/lang/String;)V
    .locals 4
    .param p1, "str"    # Ljava/lang/String;

    .line 353
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->displayedEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 354
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    if-eqz v0, :cond_2

    .line 355
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 356
    .local v1, "rpfEntry":Lcom/openiv/gtavloader/rpf/RpfEntry;
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 357
    :cond_0
    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->displayedEntries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 359
    .end local v1    # "rpfEntry":Lcom/openiv/gtavloader/rpf/RpfEntry;
    :cond_1
    goto :goto_0

    .line 361
    :cond_2
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->adapter:Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->notifyDataSetChanged()V

    .line 362
    return-void
.end method

.method public dp(F)I
    .locals 1
    .param p1, "f"    # F

    .line 975
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5
    .param p1, "i"    # I
    .param p2, "i2"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .line 787
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 788
    const/4 v0, -0x1

    if-ne p2, v0, :cond_a

    if-nez p3, :cond_0

    goto/16 :goto_0

    .line 791
    :cond_0
    const/16 v0, 0x7d1

    if-ne p1, v0, :cond_4

    .line 792
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 793
    .local v0, "data":Landroid/net/Uri;
    if-eqz v0, :cond_3

    .line 794
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 795
    .local v1, "path":Ljava/lang/String;
    if-eqz v1, :cond_1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 796
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/storage/emulated/0/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 798
    :cond_1
    if-eqz v1, :cond_2

    .line 799
    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archiveStack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->clear()V

    .line 800
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openRpf(Ljava/io/File;)V

    .line 801
    return-void

    .line 803
    :cond_2
    return-void

    .line 805
    .end local v1    # "path":Ljava/lang/String;
    :cond_3
    return-void

    .line 807
    .end local v0    # "data":Landroid/net/Uri;
    :cond_4
    const/16 v0, 0x7d2

    if-ne p1, v0, :cond_6

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->pendingReplaceEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    if-eqz v0, :cond_6

    .line 808
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 809
    .local v0, "data2":Landroid/net/Uri;
    if-eqz v0, :cond_5

    .line 810
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->pendingReplaceEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-direct {p0, v1, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->replaceEntryFromUri(Lcom/openiv/gtavloader/rpf/RpfFileEntry;Landroid/net/Uri;)V

    .line 811
    return-void

    .line 813
    :cond_5
    return-void

    .line 815
    .end local v0    # "data2":Landroid/net/Uri;
    :cond_6
    const/16 v0, 0x7d3

    if-ne p1, v0, :cond_8

    .line 816
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 817
    .local v0, "data3":Landroid/net/Uri;
    if-eqz v0, :cond_7

    .line 818
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->addFileFromUri(Landroid/net/Uri;)V

    .line 819
    return-void

    .line 821
    :cond_7
    return-void

    .line 823
    .end local v0    # "data3":Landroid/net/Uri;
    :cond_8
    const/16 v0, 0x7d4

    if-ne p1, v0, :cond_9

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 824
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openRpf(Ljava/io/File;)V

    .line 826
    :cond_9
    return-void

    .line 789
    :cond_a
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 61
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    invoke-static {p0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->init(Landroid/content/Context;)Z

    .line 63
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->buildUI()V

    .line 64
    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "rpf_path"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 65
    .local v0, "stringExtra":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 66
    const-string v1, "rpf_editor_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_rpf_path"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 68
    :cond_0
    if-eqz v0, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 69
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openRpf(Ljava/io/File;)V

    .line 70
    return-void

    .line 72
    :cond_1
    new-instance v1, Ljava/io/File;

    const-string v2, "/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods/update/update.rpf"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 73
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 74
    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openRpf(Ljava/io/File;)V

    goto :goto_0

    .line 76
    :cond_2
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptOpenRpf()V

    .line 78
    :goto_0
    return-void
.end method

.method public synthLambda_addFileFromUri$38(Ljava/lang/String;)V
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .line 900
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "File added successfully: "

    const-string v2, "File successfully added: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 901
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    .line 902
    return-void
.end method

.method public synthLambda_addFileFromUri$39(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 906
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error adding file: "

    const-string v2, "File add error: "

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

    .line 907
    return-void
.end method

.method public synthLambda_addFileFromUri$40(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "str"    # Ljava/lang/String;

    .line 881
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->readUriBytes(Landroid/net/Uri;)[B

    move-result-object v2

    invoke-virtual {v0, v1, p2, v2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->addFile(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/lang/String;[B)V

    .line 882
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$34;

    invoke-direct {v0, p0, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$34;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 895
    goto :goto_0

    .line 888
    :catchall_0
    move-exception v0

    .line 889
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$35;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$35;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 896
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public synthLambda_buildUI$0(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 160
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptOpenRpf()V

    .line 161
    return-void
.end method

.method public synthLambda_buildUI$1(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 165
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptAddFile()V

    .line 166
    return-void
.end method

.method public synthLambda_buildUI$2(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 170
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptAddDirectory()V

    .line 171
    return-void
.end method

.method public synthLambda_buildUI$3(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 175
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->extractCurrentFolder()V

    .line 176
    return-void
.end method

.method public synthLambda_buildUI$4(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .line 180
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->navigateUp()V

    .line 181
    return-void
.end method

.method public synthLambda_buildUI$5(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .param p1, "adapterView"    # Landroid/widget/AdapterView;
    .param p2, "view"    # Landroid/view/View;
    .param p3, "i"    # I
    .param p4, "j"    # J

    .line 185
    if-ltz p3, :cond_2

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->displayedEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p3, v0, :cond_0

    goto :goto_1

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->displayedEntries:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 189
    .local v0, "rpfEntry":Lcom/openiv/gtavloader/rpf/RpfEntry;
    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 190
    move-object v1, v0

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->enterDirectory(Lcom/openiv/gtavloader/rpf/RpfDirectory;)V

    goto :goto_0

    .line 192
    :cond_1
    move-object v1, v0

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->handleFileClick(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    .line 194
    :goto_0
    return-void

    .line 186
    .end local v0    # "rpfEntry":Lcom/openiv/gtavloader/rpf/RpfEntry;
    :cond_2
    :goto_1
    return-void
.end method

.method public synthLambda_buildUI$6(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 1
    .param p1, "adapterView"    # Landroid/widget/AdapterView;
    .param p2, "view"    # Landroid/view/View;
    .param p3, "i"    # I
    .param p4, "j"    # J

    .line 198
    if-ltz p3, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->displayedEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p3, v0, :cond_0

    goto :goto_0

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->displayedEntries:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/openiv/gtavloader/rpf/RpfEntry;

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->showEntryContextMenu(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 202
    const/4 v0, 0x1

    return v0

    .line 199
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public synthLambda_extractEntry$32(Ljava/io/File;)V
    .locals 3
    .param p1, "file"    # Ljava/io/File;

    .line 770
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Successfully extracted to:\n"

    const-string v2, "Successfully extracted to:\n"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 771
    return-void
.end method

.method public synthLambda_extractEntry$33(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Extraction error: "

    const-string v2, "Extraction error: "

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

    .line 776
    return-void
.end method

.method public synthLambda_extractEntry$34(Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/io/File;)V
    .locals 4
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;
    .param p2, "file"    # Ljava/io/File;

    .line 747
    :try_start_0
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 748
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    move-object v1, p1

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->extractDirectoryToDisk(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/io/File;)V

    goto :goto_0

    .line 750
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    move-object v1, p1

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->extractFileToDisk(Lcom/openiv/gtavloader/rpf/RpfFileEntry;Ljava/io/File;)V

    .line 752
    :goto_0
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$28;

    invoke-direct {v0, p0, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$28;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 765
    goto :goto_1

    .line 758
    :catchall_0
    move-exception v0

    .line 759
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$29;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$29;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 766
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_1
    return-void
.end method

.method public synthLambda_openNestedRpf$11(Ljava/io/File;)V
    .locals 2
    .param p1, "file"    # Ljava/io/File;

    .line 416
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 417
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archiveStack:Ljava/util/Stack;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    :cond_0
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openRpf(Ljava/io/File;)V

    .line 420
    return-void
.end method

.method public synthLambda_openNestedRpf$12(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error opening nested RPF: "

    const-string v2, "Error opening nested RPF: "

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

    .line 425
    return-void
.end method

.method public synthLambda_openNestedRpf$13(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V
    .locals 3
    .param p1, "rpfFileEntry"    # Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 392
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "nested_rpf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 393
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 394
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 396
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 397
    .local v1, "file2":Ljava/io/File;
    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v2, p1, v1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->extractFileToDisk(Lcom/openiv/gtavloader/rpf/RpfFileEntry;Ljava/io/File;)V

    .line 398
    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$7;

    invoke-direct {v2, p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$7;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/io/File;)V

    invoke-virtual {p0, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 411
    .end local v0    # "file":Ljava/io/File;
    .end local v1    # "file2":Ljava/io/File;
    goto :goto_0

    .line 404
    :catchall_0
    move-exception v0

    .line 405
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$8;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$8;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 412
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public synthLambda_openRpf$10(Ljava/io/File;)V
    .locals 4
    .param p1, "file"    # Ljava/io/File;

    .line 285
    :try_start_0
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-direct {v0}, Lcom/openiv/gtavloader/rpf/RpfArchive;-><init>()V

    .line 286
    .local v0, "rpfArchive":Lcom/openiv/gtavloader/rpf/RpfArchive;
    invoke-virtual {v0, p1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->open(Ljava/io/File;)V

    .line 287
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "nested_rpf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 288
    const-string v1, "rpf_editor_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_rpf_path"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 290
    :cond_0
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;

    invoke-direct {v1, p0, v0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfArchive;Ljava/io/File;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 303
    .end local v0    # "rpfArchive":Lcom/openiv/gtavloader/rpf/RpfArchive;
    goto :goto_0

    .line 296
    :catchall_0
    move-exception v0

    .line 297
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$5;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$5;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 304
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public synthLambda_openRpf$8(Lcom/openiv/gtavloader/rpf/RpfArchive;Ljava/io/File;)V
    .locals 7
    .param p1, "rpfArchive"    # Lcom/openiv/gtavloader/rpf/RpfArchive;
    .param p2, "file"    # Ljava/io/File;

    .line 308
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    .line 309
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getRoot()Lcom/openiv/gtavloader/rpf/RpfDirectory;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 310
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->tvArchiveInfo:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "Archive: %s%s | %s | Entries: %d"

    const-string v3, "Archive: %s%s | %s | Entries: %d"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archiveStack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, ""

    goto :goto_0

    :cond_0
    const-string v4, " (Nested)"

    const-string v5, " (Nested)"

    invoke-static {v4, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_0
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getEncryptionName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->getEntryCount()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RPF opened: "

    const-string v2, "RPF opened: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 313
    return-void
.end method

.method public synthLambda_openRpf$9(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error opening RPF: "

    const-string v2, "RPF open error: "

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

    .line 318
    return-void
.end method

.method public synthLambda_promptAddDirectory$15(Ljava/lang/String;)V
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Folder created: "

    const-string v2, "Folder created: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 530
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    .line 531
    return-void
.end method

.method public synthLambda_promptAddDirectory$16(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error creating folder: "

    const-string v2, "Folder creation error: "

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

    .line 536
    return-void
.end method

.method public synthLambda_promptAddDirectory$17(Ljava/lang/String;)V
    .locals 2
    .param p1, "str"    # Ljava/lang/String;

    .line 510
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v0, v1, p1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->addDirectory(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/lang/String;)V

    .line 511
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$12;

    invoke-direct {v0, p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$12;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 524
    goto :goto_0

    .line 517
    :catchall_0
    move-exception v0

    .line 518
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$13;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$13;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 525
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public synthLambda_promptAddDirectory$18(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "editText"    # Landroid/widget/EditText;
    .param p2, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p3, "i"    # I

    .line 495
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 496
    .local v0, "strTrim":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 497
    return-void

    .line 499
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$11;

    invoke-direct {v2, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$11;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 504
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 505
    return-void
.end method

.method public synthLambda_promptAddFile$19(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p2, "i"    # I

    .line 552
    if-nez p2, :cond_0

    .line 553
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 554
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 555
    const-string v1, "Choose a file to add"

    const-string v2, "Choose file to add"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x7d3

    invoke-virtual {p0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 556
    return-void

    .line 558
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptCreateNewTextFile()V

    .line 559
    return-void
.end method

.method public synthLambda_promptCreateNewTextFile$20(Ljava/lang/String;)V
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "File created: "

    const-string v2, "File created: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 610
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    .line 611
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-virtual {v0, p1}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->findChild(Ljava/lang/String;)Lcom/openiv/gtavloader/rpf/RpfEntry;

    move-result-object v0

    .line 612
    .local v0, "rpfEntryFindChild":Lcom/openiv/gtavloader/rpf/RpfEntry;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 615
    :cond_0
    move-object v1, v0

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 616
    .local v1, "rpfFileEntry":Lcom/openiv/gtavloader/rpf/RpfFileEntry;
    invoke-virtual {v1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isTextOrXml()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 617
    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->handleFileClick(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    .line 619
    :cond_1
    return-void

    .line 613
    .end local v1    # "rpfFileEntry":Lcom/openiv/gtavloader/rpf/RpfFileEntry;
    :cond_2
    :goto_0
    return-void
.end method

.method public synthLambda_promptCreateNewTextFile$21(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 623
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error creating file: "

    const-string v2, "File creation error: "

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

    .line 624
    return-void
.end method

.method public synthLambda_promptCreateNewTextFile$22(Ljava/lang/String;)V
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .line 590
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->currentDir:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    const/4 v2, 0x0

    new-array v2, v2, [B

    invoke-virtual {v0, v1, p1, v2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->addFile(Lcom/openiv/gtavloader/rpf/RpfDirectory;Ljava/lang/String;[B)V

    .line 591
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$17;

    invoke-direct {v0, p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$17;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 604
    goto :goto_0

    .line 597
    :catchall_0
    move-exception v0

    .line 598
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$18;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$18;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 605
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public synthLambda_promptCreateNewTextFile$23(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "editText"    # Landroid/widget/EditText;
    .param p2, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p3, "i"    # I

    .line 575
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 576
    .local v0, "strTrim":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 577
    return-void

    .line 579
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$16;

    invoke-direct {v2, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$16;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 584
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 585
    return-void
.end method

.method public synthLambda_promptDelete$28(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 3
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 724
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Deleted: "

    const-string v2, "Deleted: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 725
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    .line 726
    return-void
.end method

.method public synthLambda_promptDelete$29(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error deleting: "

    const-string v2, "Delete error: "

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

    .line 731
    return-void
.end method

.method public synthLambda_promptDelete$30(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
    .locals 2
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 705
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v0, p1}, Lcom/openiv/gtavloader/rpf/RpfArchive;->deleteEntry(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 706
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$25;

    invoke-direct {v0, p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$25;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 719
    goto :goto_0

    .line 712
    :catchall_0
    move-exception v0

    .line 713
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$26;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$26;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 720
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public synthLambda_promptDelete$31(Lcom/openiv/gtavloader/rpf/RpfEntry;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;
    .param p2, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p3, "i"    # I

    .line 694
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$24;

    invoke-direct {v1, p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$24;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 699
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 700
    return-void
.end method

.method public synthLambda_promptOpenRpf$7(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "list"    # Ljava/util/List;
    .param p2, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p3, "i"    # I

    .line 247
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 248
    .local v0, "file":Ljava/io/File;
    if-eqz v0, :cond_0

    .line 249
    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archiveStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->clear()V

    .line 250
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openRpf(Ljava/io/File;)V

    goto :goto_0

    .line 252
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.GET_CONTENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 253
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "*/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 254
    const-string v2, "Choose an .rpf file"

    const-string v3, "Choose .rpf file"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    const/16 v3, 0x7d1

    invoke-virtual {p0, v2, v3}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 256
    .end local v1    # "intent":Landroid/content/Intent;
    :goto_0
    return-void
.end method

.method public synthLambda_promptRename$24(Ljava/lang/String;)V
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .line 674
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Renamed to: "

    const-string v2, "Renamed to: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 675
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    .line 676
    return-void
.end method

.method public synthLambda_promptRename$25(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 680
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rename error: "

    const-string v2, "Rename error: "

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

    .line 681
    return-void
.end method

.method public synthLambda_promptRename$26(Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/lang/String;)V
    .locals 2
    .param p1, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;
    .param p2, "str"    # Ljava/lang/String;

    .line 655
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-virtual {v0, p1, p2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->renameEntry(Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/lang/String;)V

    .line 656
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$21;

    invoke-direct {v0, p0, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$21;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 669
    goto :goto_0

    .line 662
    :catchall_0
    move-exception v0

    .line 663
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$22;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$22;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 670
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public synthLambda_promptRename$27(Landroid/widget/EditText;Lcom/openiv/gtavloader/rpf/RpfEntry;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "editText"    # Landroid/widget/EditText;
    .param p2, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;
    .param p3, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p4, "i"    # I

    .line 640
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 641
    .local v0, "strTrim":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p2}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 644
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;

    invoke-direct {v2, p0, p2, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 649
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 650
    return-void

    .line 642
    :cond_1
    :goto_0
    return-void
.end method

.method public synthLambda_replaceEntryFromUri$35(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V
    .locals 3
    .param p1, "rpfFileEntry"    # Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 859
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "File replaced successfully: "

    const-string v2, "File successfully replaced: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 860
    invoke-direct {p0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->refreshFolderView()V

    .line 861
    return-void
.end method

.method public synthLambda_replaceEntryFromUri$36(Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "th"    # Ljava/lang/Throwable;

    .line 865
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error replacing file: "

    const-string v2, "File replace error: "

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

    .line 866
    return-void
.end method

.method public synthLambda_replaceEntryFromUri$37(Landroid/net/Uri;Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "rpfFileEntry"    # Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 840
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->archive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->readUriBytes(Landroid/net/Uri;)[B

    move-result-object v1

    invoke-virtual {p2}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFileSize()I

    move-result v2

    if-gtz v2, :cond_1

    invoke-virtual {p2}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isTextOrXml()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    invoke-virtual {v0, p2, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfArchive;->replaceFile(Lcom/openiv/gtavloader/rpf/RpfFileEntry;[BZ)V

    .line 841
    new-instance v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$31;

    invoke-direct {v0, p0, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$31;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 854
    goto :goto_2

    .line 847
    :catchall_0
    move-exception v0

    .line 848
    .local v0, "th":Ljava/lang/Throwable;
    new-instance v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$32;

    invoke-direct {v1, p0, v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$32;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 855
    .end local v0    # "th":Ljava/lang/Throwable;
    :goto_2
    return-void
.end method

.method public synthLambda_showEntryContextMenu$14(Ljava/util/List;Lcom/openiv/gtavloader/rpf/RpfEntry;Landroid/content/DialogInterface;I)V
    .locals 5
    .param p1, "list"    # Ljava/util/List;
    .param p2, "rpfEntry"    # Lcom/openiv/gtavloader/rpf/RpfEntry;
    .param p3, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p4, "i"    # I

    .line 451
    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 452
    .local v0, "str":Ljava/lang/String;
    const-string v1, "Edit"

    const-string v2, "Edit"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "Edit XML"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 456
    :cond_0
    const-string v1, "RPF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 457
    move-object v1, p2

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openNestedRpf(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    .line 458
    return-void

    .line 460
    :cond_1
    const-string v1, "Rename"

    const-string v2, "Rename"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_3

    .line 464
    :cond_2
    const-string v1, "Replace"

    const-string v2, "Replace"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    .line 471
    :cond_3
    const-string v1, "Extract"

    const-string v2, "Extract"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    .line 473
    :cond_4
    const-string v1, "Delete"

    const-string v2, "Delete"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 474
    :cond_5
    invoke-direct {p0, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptDelete(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    goto :goto_1

    .line 472
    :cond_6
    :goto_0
    invoke-direct {p0, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->extractEntry(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 476
    :cond_7
    :goto_1
    return-void

    .line 465
    :cond_8
    :goto_2
    move-object v1, p2

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    iput-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->pendingReplaceEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 466
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.GET_CONTENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 467
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "*/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 468
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Choose a file to replace "

    const-string v4, "Choose file to replace "

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    const/16 v3, 0x7d2

    invoke-virtual {p0, v2, v3}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 469
    return-void

    .line 461
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_9
    :goto_3
    invoke-direct {p0, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptRename(Lcom/openiv/gtavloader/rpf/RpfEntry;)V

    .line 462
    return-void

    .line 453
    :cond_a
    :goto_4
    move-object v1, p2

    check-cast v1, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->handleFileClick(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    .line 454
    return-void
.end method
