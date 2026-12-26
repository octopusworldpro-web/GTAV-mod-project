.class public Lcom/openiv/gtavloader/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final GAME_FILES:Ljava/lang/String; = "/Android/data/com.thegwchr.fuzzy/files/"

.field private static final GAME_PKG:Ljava/lang/String; = "com.thegwchr.fuzzy"

.field private static final OVERLAY_REQ:I = 0x3ea

.field private static final SHIZUKU_REQ:I = 0x3e9

.field private static final STORAGE_REQ:I = 0x3eb


# instance fields
.field private accessDot:Landroid/view/View;

.field private accessValue:Landroid/widget/TextView;

.field private btnEnable:Landroid/widget/TextView;

.field private btnFix:Landroid/widget/TextView;

.field private console:Landroid/widget/TextView;

.field private gameDot:Landroid/view/View;

.field private gameValue:Landroid/widget/TextView;

.field private modsDot:Landroid/view/View;

.field private modsValue:Landroid/widget/TextView;

.field private swNS:Lcom/openiv/gtavloader/ui/GlassSwitch;

.field private swOpenIV:Lcom/openiv/gtavloader/ui/GlassSwitch;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$9dtdtYa59JJSBIAyR53FtLdKxa4(Lcom/openiv/gtavloader/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refreshOnUi()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->ui:Landroid/os/Handler;

    return-void
.end method

.method private buildUi()Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    .line 79
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 80
    new-instance v2, Lcom/openiv/gtavloader/ui/AuroraView;

    invoke-direct {v2, v0}, Lcom/openiv/gtavloader/ui/AuroraView;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 83
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 v5, 0x1

    .line 84
    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/high16 v6, 0x41a00000    # 20.0f

    .line 85
    invoke-static {v0, v6}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 86
    invoke-static {v2, v6, v6, v6, v6}, Lcom/openiv/gtavloader/ui/Glass;->applySystemBarPadding(Landroid/view/View;IIII)V

    .line 87
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 88
    new-instance v7, Lcom/openiv/gtavloader/ui/ConstrainedLayout;

    const/high16 v8, 0x44200000    # 640.0f

    invoke-direct {v7, v0, v8}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;-><init>(Landroid/content/Context;F)V

    .line 89
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v4, v9, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    const-string v2, "OpenIV GTA V Mods"

    const/high16 v4, 0x41e00000    # 28.0f

    const v6, -0xb0901

    const/4 v8, 0x2

    invoke-static {v0, v2, v4, v6, v8}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v2

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, 0x0

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v10, v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Lcom/openiv/gtavloader/ExitClick;

    invoke-direct {v10}, Lcom/openiv/gtavloader/ExitClick;-><init>()V

    const-string v11, "Exit"

    const/4 v12, 0x4

    invoke-static {v0, v11, v12, v10}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v10

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v0, v13}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v9}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;)V

    .line 94
    const-string v2, "Mod & DLC loader without modifying the game APK"

    const-string v4, "Mod & DLC loader without modifying the game APK"

    .line 95
    invoke-static {v2, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x41600000    # 14.0f

    const v9, -0x470b0901

    .line 94
    invoke-static {v0, v2, v4, v9, v3}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v2

    const v10, 0x3f933333    # 1.15f

    const/4 v11, 0x0

    .line 98
    invoke-virtual {v2, v11, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v10, 0x6

    .line 99
    invoke-static {v0, v10}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v2, v10}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v10, 0x10

    .line 102
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 103
    const-string v12, "YouTube : Ngasal Studio"

    const/high16 v13, 0x41500000    # 13.0f

    invoke-static {v0, v12, v13, v6, v8}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v8

    const/16 v12, 0x18

    .line 104
    invoke-virtual {v8, v3, v3, v12, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 105
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    new-instance v8, Lcom/openiv/gtavloader/YtClick;

    invoke-direct {v8}, Lcom/openiv/gtavloader/YtClick;-><init>()V

    const-string v12, "Open"

    invoke-static {v0, v12, v3, v8}, Lcom/openiv/gtavloader/ui/Glass;->chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v8, 0x4

    .line 107
    invoke-static {v0, v8}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v2, v8}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/openiv/gtavloader/ImportClick;

    invoke-direct {v2, v0}, Lcom/openiv/gtavloader/ImportClick;-><init>(Landroid/content/Context;)V

    const-string v8, "Import Save Data 100%"

    invoke-static {v0, v8, v3, v2}, Lcom/openiv/gtavloader/ui/Glass;->button(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v8, 0x6

    invoke-static {v0, v8}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v2, v8}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    invoke-static/range {p0 .. p0}, Lcom/openiv/gtavloader/ui/Glass;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 111
    const-string v8, "System status"

    const-string v12, "System status"

    invoke-static {v8, v12}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/openiv/gtavloader/ui/Glass;->caption(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v8, -0x7f0b0901

    .line 112
    invoke-static {v0, v8}, Lcom/openiv/gtavloader/ui/Glass;->dot(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v12

    iput-object v12, v0, Lcom/openiv/gtavloader/MainActivity;->accessDot:Landroid/view/View;

    .line 113
    const-string v12, "\u2026"

    invoke-static {v0, v12, v4, v6, v5}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Lcom/openiv/gtavloader/MainActivity;->accessValue:Landroid/widget/TextView;

    .line 114
    const-string v14, "Privileged access"

    const-string v15, "Privileged access"

    invoke-static {v14, v15}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iget-object v15, v0, Lcom/openiv/gtavloader/MainActivity;->accessDot:Landroid/view/View;

    iget-object v9, v0, Lcom/openiv/gtavloader/MainActivity;->accessValue:Landroid/widget/TextView;

    invoke-direct {v0, v14, v15, v9}, Lcom/openiv/gtavloader/MainActivity;->statusRow(Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v9

    const/16 v14, 0xe

    invoke-static {v0, v14}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v2, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    invoke-static {v0, v8}, Lcom/openiv/gtavloader/ui/Glass;->dot(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v9

    iput-object v9, v0, Lcom/openiv/gtavloader/MainActivity;->gameDot:Landroid/view/View;

    .line 119
    invoke-static {v0, v12, v4, v6, v5}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lcom/openiv/gtavloader/MainActivity;->gameValue:Landroid/widget/TextView;

    .line 120
    const-string v9, "GTA V port"

    const-string v13, "GTA V port"

    invoke-static {v9, v13}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v13, v0, Lcom/openiv/gtavloader/MainActivity;->gameDot:Landroid/view/View;

    iget-object v11, v0, Lcom/openiv/gtavloader/MainActivity;->gameValue:Landroid/widget/TextView;

    invoke-direct {v0, v9, v13, v11}, Lcom/openiv/gtavloader/MainActivity;->statusRow(Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v9

    invoke-static {v0, v15}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v2, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    invoke-static {v0, v8}, Lcom/openiv/gtavloader/ui/Glass;->dot(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v8

    iput-object v8, v0, Lcom/openiv/gtavloader/MainActivity;->modsDot:Landroid/view/View;

    .line 122
    invoke-static {v0, v12, v4, v6, v5}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->modsValue:Landroid/widget/TextView;

    .line 123
    const-string v4, "Mods"

    const-string v6, "Mods"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v0, Lcom/openiv/gtavloader/MainActivity;->modsDot:Landroid/view/View;

    iget-object v8, v0, Lcom/openiv/gtavloader/MainActivity;->modsValue:Landroid/widget/TextView;

    invoke-direct {v0, v4, v6, v8}, Lcom/openiv/gtavloader/MainActivity;->statusRow(Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v4

    invoke-static {v0, v15}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x16

    .line 124
    invoke-static {v0, v4}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v2, v4}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    invoke-static/range {p0 .. p0}, Lcom/openiv/gtavloader/ui/Glass;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 128
    const-string v4, "Options"

    const-string v6, "Options"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/openiv/gtavloader/ui/Glass;->caption(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    new-instance v4, Lcom/openiv/gtavloader/ui/GlassSwitch;

    invoke-direct {v4, v0}, Lcom/openiv/gtavloader/ui/GlassSwitch;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->swOpenIV:Lcom/openiv/gtavloader/ui/GlassSwitch;

    .line 130
    invoke-virtual {v4, v5}, Lcom/openiv/gtavloader/ui/GlassSwitch;->setChecked(Z)V

    .line 131
    const-string v4, "OpenIV support"

    const-string v6, "OpenIV support"

    .line 132
    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "Redirect game files to mods/"

    const-string v8, "Redirect game files to mods/"

    .line 133
    invoke-static {v6, v8}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v8, v0, Lcom/openiv/gtavloader/MainActivity;->swOpenIV:Lcom/openiv/gtavloader/ui/GlassSwitch;

    .line 131
    invoke-direct {v0, v4, v6, v8}, Lcom/openiv/gtavloader/MainActivity;->optionRow(Ljava/lang/String;Ljava/lang/String;Lcom/openiv/gtavloader/ui/GlassSwitch;)Landroid/view/View;

    move-result-object v4

    .line 134
    invoke-static {v0, v14}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 131
    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v4, Lcom/openiv/gtavloader/ui/GlassSwitch;

    invoke-direct {v4, v0}, Lcom/openiv/gtavloader/ui/GlassSwitch;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->swNS:Lcom/openiv/gtavloader/ui/GlassSwitch;

    .line 136
    invoke-virtual {v4, v5}, Lcom/openiv/gtavloader/ui/GlassSwitch;->setChecked(Z)V

    .line 137
    const-string v4, "In-game trainer"

    const-string v6, "In-game trainer"

    .line 138
    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "Floating menu over the game"

    const-string v8, "Floating menu over the game"

    .line 139
    invoke-static {v6, v8}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v8, v0, Lcom/openiv/gtavloader/MainActivity;->swNS:Lcom/openiv/gtavloader/ui/GlassSwitch;

    .line 137
    invoke-direct {v0, v4, v6, v8}, Lcom/openiv/gtavloader/MainActivity;->optionRow(Ljava/lang/String;Ljava/lang/String;Lcom/openiv/gtavloader/ui/GlassSwitch;)Landroid/view/View;

    move-result-object v4

    .line 140
    invoke-static {v0, v14}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 137
    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    invoke-static {v0, v10}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v2, v4}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    invoke-static/range {p0 .. p0}, Lcom/openiv/gtavloader/ui/Glass;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 145
    const-string v4, "Enable mods & launch game"

    const-string v6, "Enable mods & launch game"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v6, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-static {v0, v4, v5, v6}, Lcom/openiv/gtavloader/ui/Glass;->button(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->btnEnable:Landroid/widget/TextView;

    const/high16 v6, 0x41800000    # 16.0f

    .line 146
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 147
    iget-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->btnEnable:Landroid/widget/TextView;

    const/high16 v6, 0x42580000    # 54.0f

    invoke-static {v0, v6}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 148
    iget-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->btnEnable:Landroid/widget/TextView;

    invoke-static {v0, v3}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    const-string v4, "Disable mods"

    const-string v6, "Disable mods"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v6, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    const/4 v8, 0x3

    invoke-static {v0, v4, v8, v6}, Lcom/openiv/gtavloader/ui/Glass;->button(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    .line 150
    const-string v6, "Fix permissions"

    const-string v8, "Fix permissions"

    invoke-static {v6, v8}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v8, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-static {v0, v6, v3, v8}, Lcom/openiv/gtavloader/ui/Glass;->button(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/openiv/gtavloader/MainActivity;->btnFix:Landroid/widget/TextView;

    .line 151
    invoke-direct {v0, v4, v6}, Lcom/openiv/gtavloader/MainActivity;->pair(Landroid/view/View;Landroid/view/View;)Landroid/view/View;

    move-result-object v4

    invoke-static {v0, v15}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    const-string v4, "RPF editor"

    const-string v6, "RPF editor"

    .line 153
    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v6, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-static {v0, v4, v3, v6}, Lcom/openiv/gtavloader/ui/Glass;->button(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    const-string v6, "Refresh log"

    const-string v8, "Refresh log"

    .line 154
    invoke-static {v6, v8}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v8, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-static {v0, v6, v3, v8}, Lcom/openiv/gtavloader/ui/Glass;->button(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    .line 152
    invoke-direct {v0, v4, v6}, Lcom/openiv/gtavloader/MainActivity;->pair(Landroid/view/View;Landroid/view/View;)Landroid/view/View;

    move-result-object v4

    .line 155
    invoke-static {v0, v15}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 152
    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    invoke-static {v0, v10}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v2, v4}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    invoke-static/range {p0 .. p0}, Lcom/openiv/gtavloader/ui/Glass;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 160
    const-string v4, "Log"

    const-string v6, "Activity log"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/openiv/gtavloader/ui/Glass;->caption(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    const-string v4, "Waiting for actions\u2026"

    const-string v6, "Waiting for actions\u2026"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v6, -0x830a3c

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v0, v4, v8, v6, v3}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    .line 162
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 163
    iget-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    const/4 v6, 0x5

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMinLines(I)V

    .line 164
    iget-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 165
    iget-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    const v5, 0x3f99999a    # 1.2f

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 166
    invoke-static {v0, v8}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 167
    iget-object v5, v0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    invoke-virtual {v5, v4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 168
    iget-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    invoke-static/range {p0 .. p0}, Lcom/openiv/gtavloader/ui/Glass;->insetBackground(Landroid/content/Context;)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 169
    iget-object v4, v0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    invoke-static {v0, v15}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    invoke-static {v0, v10}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v2, v4}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    invoke-static/range {p0 .. p0}, Lcom/openiv/gtavloader/ui/Glass;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 174
    const-string v4, "How to install mods"

    const-string v5, "How to install mods"

    invoke-static {v4, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/openiv/gtavloader/ui/Glass;->caption(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    const-string v4, "1. Place the modified RPF files or dlcpacks into the folder:\nAndroid/data/com.thegwchr.fuzzy/files/game/mods/\n\nExamples:\n\u2022 mods/update/update.rpf\n\u2022 mods/update/android/dlcpacks/mycar/dlc.rpf\n\u2022 mods/common.rpf\n\n2. Tap \"Enable mods & launch game\". File reads will be redirected to mods/ without modifying the APK."

    const-string v5, "1. Place modified RPF files or custom dlcpacks in:\nAndroid/data/com.thegwchr.fuzzy/files/game/mods/\n\nExamples:\n\u2022 mods/update/update.rpf\n\u2022 mods/update/android/dlcpacks/mycar/dlc.rpf\n\u2022 mods/common.rpf\n\n2. Tap \u201cEnable mods & launch game\u201d. File reads are redirected to mods/ without touching the game APK."

    invoke-static {v4, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, -0x470b0901

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {v0, v4, v6, v5, v3}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x3fa00000    # 1.25f

    const/4 v5, 0x0

    .line 179
    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 180
    invoke-static {v0, v15}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    invoke-static {v0, v10}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v2, v3}, Lcom/openiv/gtavloader/ui/ConstrainedLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private disableMods()V
    .locals 3

    .line 325
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    const-string v1, "Disabling mods...\n"

    const-string v2, "Disabling mods...\n"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 326
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/openiv/gtavloader/NSMenuService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 327
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 333
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private enableMods()V
    .locals 5

    .line 300
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->swOpenIV:Lcom/openiv/gtavloader/ui/GlassSwitch;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/ui/GlassSwitch;->isChecked()Z

    move-result v0

    .line 301
    iget-object v1, p0, Lcom/openiv/gtavloader/MainActivity;->swNS:Lcom/openiv/gtavloader/ui/GlassSwitch;

    invoke-virtual {v1}, Lcom/openiv/gtavloader/ui/GlassSwitch;->isChecked()Z

    move-result v1

    .line 307
    iget-object v2, p0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    const-string v3, "Setting up and launching...\n"

    const-string v4, "Configuring and launching...\n"

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    iget-object v2, p0, Lcom/openiv/gtavloader/MainActivity;->btnEnable:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 309
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0, v0, v1}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/openiv/gtavloader/MainActivity;ZZ)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 321
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private fixPermissions()V
    .locals 3

    .line 337
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    const-string v1, "Applying chmod 777 to the mods/ folder...\n"

    const-string v2, "Applying chmod 777 to mods/ folder...\n"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 338
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->btnFix:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 339
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 346
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static format(Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)Ljava/lang/String;
    .locals 3

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/openiv/gtavloader/ShellExecutor$CommandResult;->stdout:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/openiv/gtavloader/ShellExecutor$CommandResult;->stderr:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n[stderr]\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/openiv/gtavloader/ShellExecutor$CommandResult;->stderr:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private openRpfEditor()V
    .locals 4

    const-string v0, "package:"

    .line 350
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v1

    if-nez v1, :cond_0

    .line 351
    const-string v1, "All files access is required for the RPF editor"

    const-string v2, "All files access required for RPF Editor"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    const/16 v1, 0x3eb

    .line 353
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 354
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/openiv/gtavloader/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 355
    invoke-virtual {p0, v2, v1}, Lcom/openiv/gtavloader/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 357
    :catchall_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/openiv/gtavloader/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void

    .line 361
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private optionRow(Ljava/lang/String;Ljava/lang/String;Lcom/openiv/gtavloader/ui/GlassSwitch;)Landroid/view/View;
    .locals 5

    .line 198
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 199
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 200
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 201
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0xb0901

    .line 202
    invoke-static {p0, p1, v3, v4, v2}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41400000    # 12.0f

    const v2, -0x7f0b0901

    const/4 v3, 0x0

    .line 203
    invoke-static {p0, p2, p1, v2, v3}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x3

    invoke-static {p0, p2}, Lcom/openiv/gtavloader/ui/Glass;->stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p1, v3, p2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private pair(Landroid/view/View;Landroid/view/View;)Landroid/view/View;
    .locals 6

    .line 210
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 211
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 212
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 213
    invoke-static {p0, v2}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 214
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    invoke-virtual {v0, p2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private refresh()V
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private refreshLog()V
    .locals 2

    .line 365
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 368
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private refreshOnUi()V
    .locals 7

    const/4 v0, 0x0

    .line 247
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 256
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 260
    const v3, -0xcb2c67

    :try_start_0
    invoke-virtual {p0}, Lcom/openiv/gtavloader/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.thegwchr.fuzzy"

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 261
    iget-object v1, p0, Lcom/openiv/gtavloader/MainActivity;->gameDot:Landroid/view/View;

    iget-object v2, p0, Lcom/openiv/gtavloader/MainActivity;->gameValue:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Installed (v"

    const-string v6, "Installed (v"

    invoke-static {v5, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/openiv/gtavloader/MainActivity;->setStatus(Landroid/view/View;Landroid/widget/TextView;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 263
    :catch_0
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->gameDot:Landroid/view/View;

    iget-object v1, p0, Lcom/openiv/gtavloader/MainActivity;->gameValue:Landroid/widget/TextView;

    const-string v2, "Not found"

    const-string v3, "Not installed"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, -0x48e7b

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/openiv/gtavloader/MainActivity;->setStatus(Landroid/view/View;Landroid/widget/TextView;ILjava/lang/String;)V

    .line 266
    :goto_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 278
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setStatus(Landroid/view/View;Landroid/widget/TextView;ILjava/lang/String;)V
    .locals 0

    .line 220
    invoke-static {p1, p3}, Lcom/openiv/gtavloader/ui/Glass;->setDotColor(Landroid/view/View;I)V

    .line 221
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x7f0b0901

    if-ne p3, p1, :cond_0

    const p3, -0xb0901

    .line 222
    :cond_0
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private statusRow(Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;)Landroid/view/View;
    .locals 4

    .line 186
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 187
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 188
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p2, 0x41500000    # 13.0f

    const v1, -0x470b0901

    const/4 v2, 0x0

    .line 189
    invoke-static {p0, p1, p2, v1, v2}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object p1

    .line 190
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3ec28f5c    # 0.38f

    const/4 v3, -0x2

    invoke-direct {p2, v2, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 191
    invoke-static {p0, v1}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 192
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const p2, 0x3f1eb852    # 0.62f

    invoke-direct {p1, v2, v3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$buildUi$5$com-openiv-gtavloader-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 145
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->enableMods()V

    return-void
.end method

.method synthetic lambda$buildUi$6$com-openiv-gtavloader-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->disableMods()V

    return-void
.end method

.method synthetic lambda$buildUi$7$com-openiv-gtavloader-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 150
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->fixPermissions()V

    return-void
.end method

.method synthetic lambda$buildUi$8$com-openiv-gtavloader-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 153
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->openRpfEditor()V

    return-void
.end method

.method synthetic lambda$buildUi$9$com-openiv-gtavloader-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 154
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refreshLog()V

    return-void
.end method

.method synthetic lambda$disableMods$16$com-openiv-gtavloader-MainActivity(Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)V
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/openiv/gtavloader/ShellExecutor$CommandResult;->stdout:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$disableMods$17$com-openiv-gtavloader-MainActivity()V
    .locals 3

    .line 328
    invoke-static {}, Lcom/openiv/gtavloader/ShellExecutor;->disableMods()Lcom/openiv/gtavloader/ShellExecutor$CommandResult;

    move-result-object v0

    .line 329
    iget-object v1, p0, Lcom/openiv/gtavloader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/openiv/gtavloader/MainActivity;Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$enableMods$14$com-openiv-gtavloader-MainActivity(Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)V
    .locals 2

    .line 317
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->btnEnable:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 318
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/openiv/gtavloader/MainActivity;->format(Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$enableMods$15$com-openiv-gtavloader-MainActivity(ZZ)V
    .locals 1

    .line 310
    invoke-static {p0, p1, p2}, Lcom/openiv/gtavloader/ShellExecutor;->enableModsAndLaunch(Landroid/content/Context;ZZ)Lcom/openiv/gtavloader/ShellExecutor$CommandResult;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 312
    const-class p2, Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p0, p2}, Lcom/openiv/gtavloader/Bridge;->startForeground(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 314
    :cond_0
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lcom/openiv/gtavloader/NSMenuService;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p2}, Lcom/openiv/gtavloader/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 316
    :goto_0
    iget-object p2, p0, Lcom/openiv/gtavloader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/openiv/gtavloader/MainActivity;Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$fixPermissions$18$com-openiv-gtavloader-MainActivity(Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)V
    .locals 2

    .line 342
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->btnFix:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 343
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/openiv/gtavloader/MainActivity;->format(Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    const-string p1, "777 permissions on mods/ applied successfully!"

    const-string v0, "Permissions 777 applied to mods/ successfully!"

    invoke-static {p1, v0}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$fixPermissions$19$com-openiv-gtavloader-MainActivity()V
    .locals 3

    .line 340
    invoke-static {}, Lcom/openiv/gtavloader/ShellExecutor;->fixModsPermissions()Lcom/openiv/gtavloader/ShellExecutor$CommandResult;

    move-result-object v0

    .line 341
    iget-object v1, p0, Lcom/openiv/gtavloader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/openiv/gtavloader/MainActivity;Lcom/openiv/gtavloader/ShellExecutor$CommandResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$new$0$com-openiv-gtavloader-MainActivity()V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$new$1$com-openiv-gtavloader-MainActivity()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$new$2$com-openiv-gtavloader-MainActivity(II)V
    .locals 0

    .line 0
    const/16 p2, 0x3e9

    if-ne p1, p2, :cond_0

    .line 47
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refresh()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$3$com-openiv-gtavloader-MainActivity()V
    .locals 0

    .line 55
    invoke-static {p0}, Lcom/openiv/gtavloader/rpf/GtaCrypto;->init(Landroid/content/Context;)Z

    return-void
.end method

.method synthetic lambda$refreshLog$20$com-openiv-gtavloader-MainActivity(Ljava/lang/String;)V
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->console:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$refreshLog$21$com-openiv-gtavloader-MainActivity()V
    .locals 3

    .line 366
    invoke-static {}, Lcom/openiv/gtavloader/ShellExecutor;->readModsLog()Ljava/lang/String;

    move-result-object v0

    .line 367
    iget-object v1, p0, Lcom/openiv/gtavloader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$refreshOnUi$10$com-openiv-gtavloader-MainActivity(Z)V
    .locals 3

    .line 0
    if-eqz p1, :cond_0

    .line 251
    iget-object p1, p0, Lcom/openiv/gtavloader/MainActivity;->accessDot:Landroid/view/View;

    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->accessValue:Landroid/widget/TextView;

    const-string v1, "Root available (su)"

    const-string v2, "Root available (su)"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, -0xcb2c67

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/openiv/gtavloader/MainActivity;->setStatus(Landroid/view/View;Landroid/widget/TextView;ILjava/lang/String;)V

    goto :goto_0

    .line 253
    :cond_0
    iget-object p1, p0, Lcom/openiv/gtavloader/MainActivity;->accessDot:Landroid/view/View;

    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity;->accessValue:Landroid/widget/TextView;

    const-string v1, "Root unavailable"

    const-string v2, "Root unavailable"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, -0x48e7b

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/openiv/gtavloader/MainActivity;->setStatus(Landroid/view/View;Landroid/widget/TextView;ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$refreshOnUi$11$com-openiv-gtavloader-MainActivity()V
    .locals 3

    .line 248
    invoke-static {}, Lcom/openiv/gtavloader/ShellExecutor;->isRootAvailable()Z

    move-result v0

    .line 249
    iget-object v1, p0, Lcom/openiv/gtavloader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0, v0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/openiv/gtavloader/MainActivity;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$refreshOnUi$12$com-openiv-gtavloader-MainActivity(ZZ)V
    .locals 2

    .line 0
    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    .line 273
    iget-object p1, p0, Lcom/openiv/gtavloader/MainActivity;->modsDot:Landroid/view/View;

    iget-object p2, p0, Lcom/openiv/gtavloader/MainActivity;->modsValue:Landroid/widget/TextView;

    const-string v0, "Active (add-ons and DLC connected)"

    const-string v1, "Active (addons & DLC enabled)"

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, -0xcb2c67

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/openiv/gtavloader/MainActivity;->setStatus(Landroid/view/View;Landroid/widget/TextView;ILjava/lang/String;)V

    goto :goto_0

    .line 275
    :cond_0
    iget-object p1, p0, Lcom/openiv/gtavloader/MainActivity;->modsDot:Landroid/view/View;

    iget-object p2, p0, Lcom/openiv/gtavloader/MainActivity;->modsValue:Landroid/widget/TextView;

    const-string v0, "Disabled (original game)"

    const-string v1, "Disabled (clean game)"

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, -0x7f0b0901

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/openiv/gtavloader/MainActivity;->setStatus(Landroid/view/View;Landroid/widget/TextView;ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$refreshOnUi$13$com-openiv-gtavloader-MainActivity()V
    .locals 5

    .line 267
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Android/data/com.thegwchr.fuzzy/files/openiv.disabled"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v3, "/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/openiv.disabled"

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 268
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 269
    :goto_1
    new-instance v3, Ljava/io/File;

    const-string v4, "/sdcard/Android/data/com.thegwchr.fuzzy/files/game/mods"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Ljava/io/File;

    const-string v4, "/storage/emulated/0/Android/data/com.thegwchr.fuzzy/files/game/mods"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 270
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    move v1, v2

    .line 271
    :cond_3
    iget-object v2, p0, Lcom/openiv/gtavloader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v0, v1}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/openiv/gtavloader/MainActivity;ZZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    invoke-static {p0}, Lcom/openiv/gtavloader/ui/Glass;->enableEdgeToEdge(Landroid/app/Activity;)V

    .line 54
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/openiv/gtavloader/MainActivity;->setContentView(Landroid/view/View;)V

    .line 55
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/openiv/gtavloader/MainActivity;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 59
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refresh()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 70
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 64
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 65
    invoke-direct {p0}, Lcom/openiv/gtavloader/MainActivity;->refresh()V

    return-void
.end method
