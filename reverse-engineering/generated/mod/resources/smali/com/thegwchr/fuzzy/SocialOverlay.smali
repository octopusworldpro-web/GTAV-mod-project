.class final Lcom/thegwchr/fuzzy/SocialOverlay;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final BAR:I = -0xddcdcdd

.field private static final CARD:I = -0xd5d5d6

.field private static final CARD_HI:I = -0xc5c5c6

.field private static final DIM:I = -0x636364

.field private static final FILTER_ALL:I = 0x0

.field private static final FILTER_OFFLINE:I = 0x2

.field private static final FILTER_ONLINE:I = 0x1

.field private static final GOLD:I = -0x173fb6

.field private static final GREEN:I = -0xc13092

.field private static final LEFT:I = -0xde0e0e1

.field static final PAGE_ADD_FRIEND:I = 0x1

.field static final PAGE_FRIENDS:I = 0x0

.field static final PAGE_PROFILE:I = 0x2

.field static final PAGE_STORE:I = 0x5

.field private static final PANEL:I = -0xde7e7e8

.field private static final TAB_ACHIEVEMENTS:I = 0x2

.field private static final TAB_FRIENDS:I = 0x0

.field private static final TAB_MESSAGES:I = 0x1

.field private static final TAB_SETTINGS:I = 0x4

.field private static final TAB_STORE:I = 0x3

.field private static final TEXT:I = -0x1

.field static joiningName:Ljava/lang/String; = ""

.field static openConversation:I


# instance fields
.field private final activity:Landroid/app/Activity;

.field private addField:Landroid/widget/EditText;

.field private chipRow:Landroid/widget/LinearLayout;

.field private composer:Landroid/widget/EditText;

.field private composerRow:Landroid/view/View;

.field private final content:Landroid/widget/FrameLayout;

.field private conversationList:Landroid/widget/LinearLayout;

.field private conversations:Lorg/json/JSONArray;

.field private final dialog:Landroid/app/Dialog;

.field private final events:Lcom/thegwchr/fuzzy/GwscEvents$Listener;

.field private filter:I

.field private friendList:Landroid/widget/LinearLayout;

.field private friendsResult:Lorg/json/JSONObject;

.field private groupForm:Landroid/widget/LinearLayout;

.field private final gwsc:Lcom/thegwchr/fuzzy/GwscClient;

.field private myAvatar:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;

.field private profilePane:Landroid/widget/LinearLayout;

.field private query:Ljava/lang/String;

.field private selected:I

.field private storeBank:Landroid/widget/TextView;

.field private storeCards:Landroid/widget/LinearLayout;

.field private storeStatus:Landroid/widget/TextView;

.field private tab:I

.field private final tabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private thread:Landroid/widget/LinearLayout;

.field private threadHead:Landroid/widget/LinearLayout;

.field private threadScroll:Landroid/widget/ScrollView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->tabs:Ljava/util/List;

    const/4 v3, -0x1

    iput v3, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->tab:I

    const/4 v4, 0x0

    iput v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->filter:I

    const-string v5, ""

    iput-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->query:Ljava/lang/String;

    new-instance v5, Lcom/thegwchr/fuzzy/SocialOverlay$6;

    invoke-direct {v5, v0}, Lcom/thegwchr/fuzzy/SocialOverlay$6;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iput-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->events:Lcom/thegwchr/fuzzy/GwscEvents$Listener;

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    iput-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    iput-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/GwscClient;->fromLauncherPrefs(Landroid/content/Context;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object v5

    iput-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    const-string v6, "launcher"

    invoke-virtual {v1, v6, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    iput-object v6, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->prefs:Landroid/content/SharedPreferences;

    const/4 v7, 0x2

    if-ne v2, v7, :cond_0

    invoke-static/range {p3 .. p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->rockstarIdOf(Ljava/lang/String;)I

    move-result v8

    iput v8, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->selected:I

    :cond_0
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v10, 0x1c

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v11

    const/16 v12, 0x12

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v12

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v13

    const/16 v14, 0xa

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v15

    invoke-virtual {v8, v11, v12, v13, v15}, Landroid/view/View;->setPadding(IIII)V

    const-string v11, "Social Club"

    const/16 v12, 0xf

    invoke-direct {v0, v11, v12, v3, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v11

    const v12, 0x3da3d70a    # 0.08f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v12, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v11, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v11, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    const v12, -0xde7e7e8

    const/16 v15, 0x16

    invoke-direct {v0, v12, v15}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v11, v9}, Landroid/view/View;->setClipToOutline(Z)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v3, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v15

    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v15, 0x24

    invoke-direct {v0, v15}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v15

    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v8, v11, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v12, 0x10

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v15, -0xddcdcdd

    invoke-direct {v0, v15, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    invoke-virtual {v11, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v15, 0x8

    invoke-direct {v0, v15}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/4 v14, 0x6

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    invoke-direct {v0, v15}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v15

    invoke-virtual {v11, v7, v10, v4, v15}, Landroid/view/View;->setPadding(IIII)V

    const-string v4, "nickname"

    const-string v7, "?"

    invoke-interface {v6, v4, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x22

    invoke-direct {v0, v4, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->avatar(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    new-instance v6, Lcom/thegwchr/fuzzy/SocialOverlay$1;

    invoke-direct {v6, v0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay$1;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/widget/TextView;)V

    const-string v7, "GET"

    const-string v10, "/me"

    const/4 v15, 0x0

    invoke-virtual {v5, v7, v10, v15, v6}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    new-instance v5, Lcom/thegwchr/fuzzy/SocialOverlay$2;

    invoke-direct {v5, v0}, Lcom/thegwchr/fuzzy/SocialOverlay$2;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v11, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->FRIENDS:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->MESSAGES:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->ACHIEVEMENTS:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->STORE:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->titleCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_TITLE:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v4, v5, v6, v7, v10}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x5

    if-ge v5, v6, :cond_1

    aget-object v6, v4, v5

    const/16 v7, 0xe

    invoke-direct {v0, v6, v7, v3, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/16 v10, 0x9

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v15

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    invoke-virtual {v6, v7, v15, v3, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Lcom/thegwchr/fuzzy/SocialOverlay$3;

    invoke-direct {v3, v0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay$3;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    invoke-virtual {v6, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v11, v6, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->tabs:Ljava/util/List;

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    const/4 v3, -0x1

    goto :goto_0

    :cond_1
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xc

    invoke-direct {v0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v8, v11, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-array v3, v9, [Landroid/app/Dialog;

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->EXIT_OVERLAY:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const v7, -0x636364

    const/16 v10, 0xb

    invoke-direct {v0, v5, v10, v7, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v5, "B"

    const/4 v7, -0x1

    invoke-direct {v0, v5, v10, v7, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const/16 v7, 0x11

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    const v7, -0x7f000001

    const/4 v10, 0x0

    invoke-direct {v0, v10, v7, v14}, Lcom/thegwchr/fuzzy/SocialOverlay;->outlined(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x1c

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    const/16 v11, 0x18

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v11

    invoke-direct {v7, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0x8

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v4, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v5, 0xa

    invoke-direct {v0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    invoke-direct {v0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    const/4 v11, 0x2

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v11

    invoke-virtual {v4, v7, v10, v5, v11}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Lcom/thegwchr/fuzzy/SocialOverlay$4;

    invoke-direct {v5, v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay$4;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;[Landroid/app/Dialog;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, -0x38000000    # -131072.0f

    invoke-static {v1, v8, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->screen(Landroid/app/Activity;Landroid/view/View;I)Landroid/app/Dialog;

    move-result-object v4

    iput-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->dialog:Landroid/app/Dialog;

    const/16 v16, 0x0

    aput-object v4, v3, v16

    new-instance v3, Lcom/thegwchr/fuzzy/SocialOverlay$5;

    invoke-direct {v3, v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay$5;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/app/Activity;)V

    invoke-virtual {v4, v3}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    if-ne v2, v9, :cond_2

    invoke-virtual {v4}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_2

    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_2
    if-ne v2, v6, :cond_3

    const/4 v10, 0x3

    goto :goto_1

    :cond_3
    const/4 v10, 0x0

    :goto_1
    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->select(I)V

    if-ne v2, v9, :cond_4

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->addField:Landroid/widget/EditText;

    if-eqz v1, :cond_4

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->addField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_4
    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/SocialOverlay;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->myAvatar:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$002(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->myAvatar:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/thegwchr/fuzzy/SocialOverlay;)Lcom/thegwchr/fuzzy/GwscClient;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->query:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintFriends()V

    return-void
.end method

.method static synthetic access$1200(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dimLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1402(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendsResult:Lorg/json/JSONObject;

    return-object p1
.end method

.method static synthetic access$1502(Lcom/thegwchr/fuzzy/SocialOverlay;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->filter:I

    return p1
.end method

.method static synthetic access$1600(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/thegwchr/fuzzy/SocialOverlay;)I
    .locals 0

    iget p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->selected:I

    return p0
.end method

.method static synthetic access$1702(Lcom/thegwchr/fuzzy/SocialOverlay;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->selected:I

    return p1
.end method

.method static synthetic access$1800(Lcom/thegwchr/fuzzy/SocialOverlay;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->showProfile(I)V

    return-void
.end method

.method static synthetic access$1900(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/thegwchr/fuzzy/SocialOverlay;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->select(I)V

    return-void
.end method

.method static synthetic access$2000(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->centred(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintProfile(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/thegwchr/fuzzy/SocialOverlay;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->join(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/thegwchr/fuzzy/SocialOverlay;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->chatWith(I)V

    return-void
.end method

.method static synthetic access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/thegwchr/fuzzy/SocialOverlay;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->block(IZ)V

    return-void
.end method

.method static synthetic access$2600(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2800(Lcom/thegwchr/fuzzy/SocialOverlay;II)Landroid/view/View;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->progress(II)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2900(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeCards:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$300(Lcom/thegwchr/fuzzy/SocialOverlay;)Lcom/thegwchr/fuzzy/GwscEvents$Listener;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->events:Lcom/thegwchr/fuzzy/GwscEvents$Listener;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3100(J)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->money(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3200(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeBank:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->claim(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/SocialOverlay;->storeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$3500(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->loadStore()V

    return-void
.end method

.method static synthetic access$3600(Lcom/thegwchr/fuzzy/SocialOverlay;)I
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result p0

    return p0
.end method

.method static synthetic access$3700(Lcom/thegwchr/fuzzy/SocialOverlay;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tabs:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$3800(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$3900(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->buildFriends()V

    return-void
.end method

.method static synthetic access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I
    .locals 0

    iget p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tab:I

    return p0
.end method

.method static synthetic access$4000(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintTabs()V

    return-void
.end method

.method static synthetic access$402(Lcom/thegwchr/fuzzy/SocialOverlay;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tab:I

    return p1
.end method

.method static synthetic access$4100(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->parseColour(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$4200(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->toggleGroupForm()V

    return-void
.end method

.method static synthetic access$4300(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->sendMessage()V

    return-void
.end method

.method static synthetic access$4400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversationList:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$4500(Lcom/thegwchr/fuzzy/SocialOverlay;)Lorg/json/JSONArray;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    return-object p0
.end method

.method static synthetic access$4502(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    return-object p1
.end method

.method static synthetic access$4600(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintConversations()V

    return-void
.end method

.method static synthetic access$4700(Lcom/thegwchr/fuzzy/SocialOverlay;I)Lorg/json/JSONObject;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->conversation(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4800(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintThreadEmpty()V

    return-void
.end method

.method static synthetic access$4900(Lcom/thegwchr/fuzzy/SocialOverlay;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->openThread(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->refreshFriends()V

    return-void
.end method

.method static synthetic access$5000(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintThreadHead(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$5100(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$5200(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;Lorg/json/JSONObject;)Landroid/view/View;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->bubble(Lorg/json/JSONObject;Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5300(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->scrollToEnd()V

    return-void
.end method

.method static synthetic access$5400(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->markRead(Lorg/json/JSONObject;I)V

    return-void
.end method

.method static synthetic access$5500(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->composer:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$5600(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$5700(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$5800(Lcom/thegwchr/fuzzy/SocialOverlay;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->buildMessages(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->chatMessage(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$700(Lcom/thegwchr/fuzzy/SocialOverlay;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->loadConversations(Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->addField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$900(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->addFriend(Ljava/lang/String;)V

    return-void
.end method

.method private achievementLine(ILjava/lang/String;)Landroid/view/View;
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/Achievements;->get(Landroid/content/Context;I)Lcom/thegwchr/fuzzy/Achievements$Definition;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3, v4, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-static {v3, v0, v4}, Lcom/thegwchr/fuzzy/Achievements;->icon(Landroid/content/Context;Lcom/thegwchr/fuzzy/Achievements$Definition;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x1e

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, v0, Lcom/thegwchr/fuzzy/Achievements$Definition;->title:Ljava/lang/String;

    :goto_0
    const/16 v0, 0xd

    const/4 v2, -0x1

    invoke-direct {p0, p1, v0, v2, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v0

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    invoke-virtual {p1, v0, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p1, 0xb

    const v0, -0x636364

    invoke-direct {p0, p2, p1, v0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$26;

    invoke-direct {v1, p0, p3}, Lcom/thegwchr/fuzzy/SocialOverlay$26;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p1, p2, p0, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private addFriend(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "nickname"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v2, Lcom/thegwchr/fuzzy/SocialOverlay$27;

    invoke-direct {v2, p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay$27;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V

    const-string p0, "POST"

    const-string p1, "/friends"

    invoke-virtual {v1, p0, p1, v0, v2}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    :catch_0
    :goto_0
    return-void
.end method

.method private avatar(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 8

    const/4 v0, 0x2

    const-string v1, "?"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    :goto_0
    move-object v4, v1

    :goto_1
    mul-int/lit8 v5, p2, 0x2

    div-int/lit8 v5, v5, 0x5

    const/high16 v6, -0x1000000

    invoke-direct {p0, v4, v5, v6, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    if-nez p1, :cond_2

    move-object p1, v1

    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    array-length v1, p1

    move v5, v2

    move v6, v5

    :goto_2
    if-ge v5, v1, :cond_3

    aget-char v7, p1, v5

    mul-int/lit8 v6, v6, 0x1f

    add-int/2addr v6, v7

    add-int/2addr v5, v3

    goto :goto_2

    :cond_3
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v1, 0x7fffffff

    and-int/2addr v1, v6

    rem-int/lit16 v1, v1, 0x168

    int-to-float v1, v1

    const/4 v5, 0x3

    new-array v5, v5, [F

    aput v1, v5, v2

    const v1, 0x3f0ccccd    # 0.55f

    aput v1, v5, v3

    const v1, 0x3f733333    # 0.95f

    aput v1, v5, v0

    invoke-static {v5}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v4, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v0

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    invoke-direct {p1, v0, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v4
.end method

.method private block(IZ)V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    if-eqz p2, :cond_0

    const-string v1, "POST"

    goto :goto_0

    :cond_0
    const-string v1, "DELETE"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/users/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/block"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/thegwchr/fuzzy/SocialOverlay$49;

    invoke-direct {v3, p0, p2, p1}, Lcom/thegwchr/fuzzy/SocialOverlay$49;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;ZI)V

    const/4 p0, 0x0

    invoke-virtual {v0, v1, v2, p0, v3}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private bubble(Lorg/json/JSONObject;Lorg/json/JSONObject;)Landroid/view/View;
    .locals 11

    const-string v0, "sender"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    const-string v2, "system"

    const-string v5, "kind"

    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v6, "body"

    const/4 v7, 0x6

    const/16 v8, 0xc

    if-eqz v2, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->nameIn(Lorg/json/JSONObject;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, -0x636364

    invoke-direct {p0, p1, v8, p2, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p2

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    invoke-virtual {p1, v4, p2, v4, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1

    :cond_1
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v2, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    const/16 v10, 0x8

    invoke-direct {p0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    invoke-virtual {v2, v9, v10, v8, v7}, Landroid/view/View;->setPadding(IIII)V

    if-eqz v1, :cond_2

    const v7, -0xd29147

    goto :goto_1

    :cond_2
    const v7, -0xc5c5c6

    :goto_1
    const/16 v8, 0xe

    invoke-direct {p0, v7, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-nez v1, :cond_3

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "group"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->nameIn(Lorg/json/JSONObject;I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0xb

    const v5, -0x173fb6

    invoke-direct {p0, p1, v0, v5, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_3
    const-string p1, "deleted"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->MESSAGE_DELETED:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    const/16 v3, 0xf

    const/4 v5, -0x1

    invoke-direct {p0, v0, v3, v5, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    const p1, 0x3f19999a    # 0.6f

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_5
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string p1, "at"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->time(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0xa

    const v3, -0x4f000001

    invoke-direct {p0, p1, v0, v3, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x800005

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {p1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    const v0, 0x800003

    :goto_3
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string p0, "id"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object v2
.end method

.method private buildAchievements()V
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, -0xde0e0e1

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v4, 0x18

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    const/16 v5, 0x16

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/16 v7, 0x14

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/16 v8, 0xe

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3ea3d70a    # 0.32f

    const/4 v7, 0x0

    invoke-direct {v4, v7, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->ACHIEVEMENTS:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v5, v3, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/ScrollView;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x12

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/16 v8, 0x10

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-virtual {v5, v6, v9, v2, v8}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f2e147b    # 0.68f

    invoke-direct {v2, v7, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u2026"

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dimLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result v3

    int-to-long v3, v3

    new-instance v6, Lcom/thegwchr/fuzzy/SocialOverlay$28;

    invoke-direct {v6, p0, v1, v5}, Lcom/thegwchr/fuzzy/SocialOverlay$28;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    invoke-static {v0, v2, v3, v4, v6}, Lcom/thegwchr/fuzzy/Achievements;->sync(Landroid/content/Context;Lcom/thegwchr/fuzzy/GwscClient;JLcom/thegwchr/fuzzy/Achievements$Synced;)V

    return-void
.end method

.method private buildFriends()V
    .locals 13

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, -0xde0e0e1

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v4, 0x14

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/16 v7, 0xe

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/16 v8, 0xa

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    invoke-virtual {v1, v4, v6, v7, v9}, Landroid/view/View;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3ec28f5c    # 0.38f

    const/4 v7, 0x0

    invoke-direct {v4, v7, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->FRIENDS:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x16

    invoke-direct {p0, v6, v9, v3, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v6

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "+"

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->roundIcon(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    new-instance v10, Lcom/thegwchr/fuzzy/SocialOverlay$7;

    invoke-direct {v10, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$7;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->ADD_BY_NICKNAME:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    iput-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->addField:Landroid/widget/EditText;

    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->addField:Landroid/widget/EditText;

    new-instance v10, Lcom/thegwchr/fuzzy/SocialOverlay$8;

    invoke-direct {v10, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$8;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->addField:Landroid/widget/EditText;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->fieldParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v1, v4, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\ud83d\udd0d  "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->SEARCH_FRIENDS:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    new-instance v10, Lcom/thegwchr/fuzzy/SocialOverlay$9;

    invoke-direct {v10, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$9;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->fieldParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v1, v4, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v10, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v4, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->chipRow:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->chipRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/ScrollView;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v4, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    const/16 v4, 0x1c

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v2, v6, v8, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3f1eb852    # 0.62f

    invoke-direct {v2, v7, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    const-string v1, "\u2026"

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dimLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->refreshFriends()V

    iget v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->selected:I

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->showProfile(I)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SELECT_FRIEND:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->centred(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildMessages(I)V
    .locals 16

    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v5, -0xde0e0e1

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v5, 0x14

    invoke-direct {v0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    const/16 v6, 0x12

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/16 v8, 0xe

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    const/16 v10, 0xa

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v11

    invoke-virtual {v2, v5, v7, v9, v11}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x3eb851ec    # 0.36f

    const/4 v9, 0x0

    invoke-direct {v5, v9, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v11, Lcom/thegwchr/fuzzy/Tr;->MESSAGES:[Ljava/lang/String;

    invoke-static {v11}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x16

    invoke-direct {v0, v11, v12, v4, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v11

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v13, v9, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v11, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v11, "+"

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->roundIcon(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    new-instance v13, Lcom/thegwchr/fuzzy/SocialOverlay$36;

    invoke-direct {v13, v0}, Lcom/thegwchr/fuzzy/SocialOverlay$36;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-virtual {v11, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v5, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v5, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    const/16 v11, 0x8

    invoke-virtual {v5, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/ScrollView;

    iget-object v13, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v5, v13}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v13, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v13, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversationList:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v13, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversationList:Landroid/widget/LinearLayout;

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v14

    invoke-virtual {v13, v9, v14, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    iget-object v13, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversationList:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v4, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v13, 0x3f23d70a    # 0.64f

    invoke-direct {v5, v9, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/16 v13, 0xc

    invoke-direct {v0, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v14

    invoke-virtual {v1, v5, v8, v6, v14}, Landroid/view/View;->setPadding(IIII)V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ScrollView;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadScroll:Landroid/widget/ScrollView;

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    const/4 v6, 0x6

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    invoke-virtual {v1, v5, v6, v8, v10}, Landroid/view/View;->setPadding(IIII)V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadScroll:Landroid/widget/ScrollView;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadScroll:Landroid/widget/ScrollView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->SEND_MESSAGE:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    iput-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->composer:Landroid/widget/EditText;

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->composer:Landroid/widget/EditText;

    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->composer:Landroid/widget/EditText;

    const v5, 0x24001

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setInputType(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->composer:Landroid/widget/EditText;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v9, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->SEND:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/thegwchr/fuzzy/SocialOverlay$37;

    invoke-direct {v5, v0}, Lcom/thegwchr/fuzzy/SocialOverlay$37;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-direct {v0, v4, v3, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iput-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->composerRow:Landroid/view/View;

    invoke-virtual {v1, v11}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sput p1, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->loadConversations(Z)V

    return-void
.end method

.method private buildSettings()V
    .locals 14

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x20

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    const/16 v4, 0x18

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "nickname"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v6, 0x40

    invoke-direct {p0, v2, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->avatar(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v6

    iget-object v7, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->myAvatar:Ljava/lang/String;

    invoke-static {v7, v8, v6, v1}, Lcom/thegwchr/fuzzy/Avatars;->load(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    const/16 v8, 0x16

    const/4 v10, -0x1

    invoke-direct {p0, v2, v8, v10, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Rockstar ID "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "   \u2022   "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->prefs:Landroid/content/SharedPreferences;

    const-string v12, "email"

    invoke-interface {v11, v12, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v11, 0xc

    const v12, -0x636364

    invoke-direct {p0, v8, v11, v12, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v8, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-virtual {v8}, Lcom/thegwchr/fuzzy/GwscClient;->host()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8, v11, v12, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v7, Lcom/thegwchr/fuzzy/SocialOverlay$31;

    invoke-direct {v7, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$31;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->card()Landroid/widget/LinearLayout;

    move-result-object v3

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->PICTURE:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7, v5, v10, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0xa

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    const/4 v13, 0x6

    invoke-direct {p0, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v13

    invoke-virtual {v7, v9, v8, v9, v13}, Landroid/view/View;->setPadding(IIII)V

    new-instance v8, Landroid/widget/HorizontalScrollView;

    iget-object v13, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v8, v13}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    invoke-virtual {v8, v7}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->PICTURE_WEB:[Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8, v11, v12, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->cardParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v3, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v8, Lcom/thegwchr/fuzzy/SocialOverlay$32;

    invoke-direct {v8, p0, v2, v6, v7}, Lcom/thegwchr/fuzzy/SocialOverlay$32;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    const-string v2, "GET"

    const-string v6, "/avatars/presets"

    const/4 v7, 0x0

    invoke-virtual {v3, v2, v6, v7, v8}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->card()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->TOAST_SETTING:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xf

    invoke-direct {p0, v6, v7, v10, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v7, v9, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0xd

    invoke-direct {p0, v4, v6, v10, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v1

    new-instance v4, Lcom/thegwchr/fuzzy/SocialOverlay$33;

    invoke-direct {v4, p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay$33;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/widget/TextView;)V

    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$34;

    invoke-direct {v1, p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay$34;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/Runnable;)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->cardParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/GwscClient;->webUrl:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->OPEN_WEBSITE:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/thegwchr/fuzzy/SocialOverlay$35;

    invoke-direct {v5, p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay$35;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V

    invoke-direct {p0, v4, v9, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method private buildStore()V
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, -0xde0e0e1

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v4, 0x18

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    const/16 v5, 0x16

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/16 v7, 0x14

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    const/16 v9, 0xe

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    invoke-virtual {v1, v4, v6, v8, v9}, Landroid/view/View;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3ea3d70a    # 0.32f

    const/4 v8, 0x0

    invoke-direct {v4, v8, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->STORE:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->titleCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v5, v3, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v4, 0x1a

    const v5, -0xc13092

    const-string v6, ""

    invoke-direct {p0, v6, v4, v5, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeBank:Landroid/widget/TextView;

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/4 v9, 0x4

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    invoke-virtual {v4, v8, v6, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeBank:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->STORE_FREE:[Ljava/lang/String;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/GwscClient;->host()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0xd

    const v9, -0x636364

    invoke-direct {p0, v4, v6, v9, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeStatus:Landroid/widget/TextView;

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v4, v8, v6, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeStatus:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v1, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeCards:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeCards:Landroid/widget/LinearLayout;

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v7, v5}, Landroid/view/View;->setPadding(IIII)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeCards:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3f2e147b    # 0.68f

    invoke-direct {v2, v8, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeCards:Landroid/widget/LinearLayout;

    const-string v1, "\u2026"

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dimLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->loadStore()V

    return-void
.end method

.method private card()Landroid/widget/LinearLayout;
    .locals 5

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, -0xd5d5d6

    const/16 v2, 0x10

    invoke-direct {p0, v1, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    invoke-virtual {v0, v2, v4, v1, p0}, Landroid/view/View;->setPadding(IIII)V

    return-object v0
.end method

.method private cardParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private centred(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const v0, -0x636364

    const/4 v1, 0x0

    const/16 v2, 0xf

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v0, 0x18

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v1

    const/16 v2, 0x3c

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v0

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    invoke-virtual {p1, v1, v3, v0, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private chatMessage(Lorg/json/JSONObject;)V
    .locals 8

    const-string v0, "deleted"

    const-string v1, "sender"

    const-string v2, "unread"

    const-string v3, "conversationId"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->conversation(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_0

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->loadConversations(Z)V

    return-void

    :cond_0
    const/4 v5, 0x1

    :try_start_0
    const-string v6, "last"

    invoke-virtual {v4, v6, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget v6, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    if-eq v3, v6, :cond_1

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result v7

    if-eq v6, v7, :cond_1

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v6, v5

    invoke-virtual {v4, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintConversations()V

    sget v6, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    if-eq v3, v6, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->openThread(I)V

    return-void

    :cond_3
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    invoke-direct {p0, v4, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->bubble(Lorg/json/JSONObject;Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->scrollToEnd()V

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result v1

    if-eq v0, v1, :cond_4

    :try_start_1
    invoke-virtual {v4, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, v4, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->markRead(Lorg/json/JSONObject;I)V

    :cond_4
    :goto_0
    return-void
.end method

.method private chatWith(I)V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "rockstarId"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$48;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$48;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    const-string p0, "POST"

    const-string v2, "/conversations"

    invoke-virtual {p1, p0, v2, v0, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    :catch_0
    return-void
.end method

.method private chip(Ljava/lang/String;II)V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_0

    const-string v1, "\u25cf "

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x1

    const/16 v1, 0xc

    const/4 v2, 0x1

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    new-instance v3, Landroid/text/SpannableString;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v4, p3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v4, v0, v2, v0}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p3

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v1

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-virtual {p1, p3, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->filter:I

    const/16 v1, 0x8

    if-ne p2, p3, :cond_2

    const p3, -0xb5b5b6

    invoke-direct {p0, p3, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    goto :goto_1

    :cond_2
    const p3, 0x40ffffff    # 7.9999995f

    invoke-direct {p0, v0, p3, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->outlined(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    :goto_1
    invoke-virtual {p1, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p3, Lcom/thegwchr/fuzzy/SocialOverlay$11;

    invoke-direct {p3, p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay$11;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p2, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->chipRow:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private claim(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lcom/thegwchr/fuzzy/SocialOverlay$30;

    invoke-direct {v2, p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay$30;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V

    const-string p0, "POST"

    invoke-virtual {v0, p0, p1, v1, v2}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private conversation(I)Lorg/json/JSONObject;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-ne v1, p1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static date(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "null"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v2, "UTC"

    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {v1, p0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    :goto_0
    return-object v0
.end method

.method private dimLine(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const v0, -0x636364

    const/4 v1, 0x0

    const/16 v2, 0xd

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    invoke-virtual {p1, v1, v2, v3, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private dp(I)I
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private field(Ljava/lang/String;)Landroid/widget/EditText;
    .locals 4

    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const p1, -0x636364

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setHintTextColor(I)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const p1, 0x80001

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setInputType(I)V

    const p1, -0xebebec    # -1.9683E38f

    const/16 v1, 0xc

    invoke-direct {p0, p1, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0xe

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v1

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    invoke-virtual {v0, v1, v3, p1, p0}, Landroid/view/View;->setPadding(IIII)V

    return-object v0
.end method

.method private fieldParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private friendRow(Lorg/json/JSONObject;I)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const-string v3, "rockstarId"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "nickname"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v6, 0xa

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/16 v7, 0x8

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    invoke-virtual {v5, v6, v8, v9, v7}, Landroid/view/View;->setPadding(IIII)V

    iget v6, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->selected:I

    const/4 v7, 0x0

    const/16 v8, 0xc

    if-ne v3, v6, :cond_0

    const v6, -0xc5c5c6

    invoke-direct {v0, v6, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object v6, v7

    :goto_0
    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v6, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x28

    invoke-direct {v0, v4, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->avatar(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v9

    iget-object v10, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    const-string v11, "avatar"

    invoke-virtual {v1, v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    invoke-static {v10, v11, v9, v12}, Lcom/thegwchr/fuzzy/Avatars;->load(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V

    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v9, "online"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    const/4 v11, 0x2

    if-nez v2, :cond_2

    new-instance v13, Landroid/view/View;

    iget-object v14, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v13, v14}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v14, v12}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz v9, :cond_1

    const v15, -0xc13092

    goto :goto_1

    :cond_1
    const v15, -0x959596

    :goto_1
    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v15

    const v10, -0xde0e0e1

    invoke-virtual {v14, v15, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v13, v14}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v14

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v15

    const v7, 0x800055

    invoke-direct {v10, v14, v15, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v13, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/4 v10, 0x6

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    const/4 v13, 0x0

    invoke-virtual {v6, v7, v13, v10, v13}, Landroid/view/View;->setPadding(IIII)V

    const/16 v7, 0xf

    const/4 v10, -0x1

    invoke-direct {v0, v4, v7, v10, v12}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v7, "inGtao"

    if-ne v2, v12, :cond_3

    sget-object v15, Lcom/thegwchr/fuzzy/Tr;->FRIEND_REQUEST:[Ljava/lang/String;

    invoke-static {v15}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v10, "%1$s"

    const-string v12, ""

    invoke-virtual {v15, v10, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    const-string v15, "%s"

    invoke-virtual {v10, v15, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_3
    if-ne v2, v11, :cond_4

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->SENT_UPPER:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_4
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->IN_GTA_ONLINE:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_5
    if-eqz v9, :cond_6

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->PLAYING_GTAV:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_6
    const-string v10, "lastSeen"

    const/4 v12, 0x0

    invoke-virtual {v1, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->seen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :goto_2
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    if-eqz v9, :cond_7

    if-nez v2, :cond_7

    goto :goto_3

    :cond_7
    const v1, -0x636364

    goto :goto_4

    :cond_8
    :goto_3
    const v1, -0xc13092

    :goto_4
    invoke-direct {v0, v10, v8, v1, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v6, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v1, v13, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-ne v2, v7, :cond_9

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->ACCEPT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SocialOverlay$12;

    invoke-direct {v2, v0, v3, v4}, Lcom/thegwchr/fuzzy/SocialOverlay$12;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;ILjava/lang/String;)V

    invoke-direct {v0, v1, v7, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$13;

    invoke-direct {v1, v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay$13;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    const-string v2, "\u2715"

    invoke-direct {v0, v2, v13, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_9
    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$14;

    invoke-direct {v1, v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay$14;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    invoke-virtual {v5, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v5
.end method

.method private join(ILjava/lang/String;)V
    .locals 1

    sput-object p2, Lcom/thegwchr/fuzzy/SocialOverlay;->joiningName:Ljava/lang/String;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->JOINING:[Ljava/lang/String;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialToasts;->notice(Landroid/content/Context;Ljava/lang/String;)V

    int-to-long p0, p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->joinGamer(J)V

    return-void
.end method

.method private loadConversations(Z)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$38;

    invoke-direct {v1, p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay$38;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Z)V

    const-string p0, "GET"

    const-string p1, "/conversations"

    const/4 v2, 0x0

    invoke-virtual {v0, p0, p1, v2, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private loadStore()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$29;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$29;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    const-string p0, "GET"

    const-string v2, "/sharkcards"

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v2, v3, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private markRead(Lorg/json/JSONObject;I)V
    .locals 3

    if-lez p2, :cond_1

    const-string v0, "unread"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintConversations()V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v1, "lastId"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/conversations/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "id"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/read"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$43;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$43;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    const-string p0, "POST"

    invoke-virtual {p2, p0, p1, v0, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static money(J)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/text/NumberFormat;->getIntegerInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private myId()I
    .locals 2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "rockstarId"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private nameIn(Lorg/json/JSONObject;I)Ljava/lang/String;
    .locals 2

    const-string p0, "members"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 p1, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_1

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "rockstarId"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, p2, :cond_0

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "nickname"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const-string p0, "?"

    return-object p0
.end method

.method private openThread(I)V
    .locals 4

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->conversation(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sput p1, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintConversations()V

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->paintThreadHead(Lorg/json/JSONObject;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->composerRow:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    const-string v2, "\u2026"

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dimLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/conversations/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/messages"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/thegwchr/fuzzy/SocialOverlay$42;

    invoke-direct {v3, p0, p1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay$42;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;ILorg/json/JSONObject;)V

    const-string p0, "GET"

    const/4 p1, 0x0

    invoke-virtual {v1, p0, v2, p1, v3}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private other(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 4

    const-string v0, "members"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "rockstarId"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result v3

    if-eq v2, v3, :cond_0

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-lez p0, :cond_2

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private outlined(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    invoke-direct {p0, p1, p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    const/4 p3, 0x1

    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    invoke-virtual {p1, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object p1
.end method

.method private oval(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object p0
.end method

.method private paintConversations()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversationList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversationList:Landroid/widget/LinearLayout;

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->NO_CONVERSATIONS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dimLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_9

    iget-object v3, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversations:Lorg/json/JSONArray;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v6, 0xa

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/16 v8, 0x8

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v11

    invoke-virtual {v5, v7, v9, v10, v11}, Landroid/view/View;->setPadding(IIII)V

    sget v7, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    const/4 v9, 0x0

    const/16 v10, 0xc

    if-ne v4, v7, :cond_1

    const v7, -0xc5c5c6

    invoke-direct {v0, v7, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v9

    :goto_1
    invoke-virtual {v5, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v7, "group"

    const-string v11, "kind"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v12, "#"

    goto :goto_2

    :cond_2
    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->other(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "nickname"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    :goto_2
    const/16 v13, 0x28

    invoke-direct {v0, v12, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->avatar(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v12

    const/4 v13, 0x1

    if-eqz v7, :cond_3

    const v7, -0xb5b5b6

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v12, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    :cond_3
    iget-object v7, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->other(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v14

    const-string v15, "avatar"

    invoke-virtual {v14, v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9, v12, v13}, Lcom/thegwchr/fuzzy/Avatars;->load(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V

    :goto_3
    invoke-virtual {v5, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    const/4 v12, 0x6

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v12

    invoke-virtual {v7, v9, v1, v12, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->titleOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v9

    const/16 v12, 0xf

    const/4 v14, -0x1

    invoke-direct {v0, v9, v12, v14, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v7, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v9, "last"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v15, ""

    if-nez v9, :cond_4

    goto :goto_4

    :cond_4
    const-string v14, "deleted"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_5

    sget-object v9, Lcom/thegwchr/fuzzy/Tr;->MESSAGE_DELETED:[Ljava/lang/String;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    goto :goto_4

    :cond_5
    const-string v14, "system"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v14, "body"

    const-string v6, "sender"

    if-eqz v11, :cond_6

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v0, v3, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->nameIn(Lorg/json/JSONObject;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    goto :goto_4

    :cond_6
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result v8

    if-ne v6, v8, :cond_7

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->YOU_PREFIX:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    :cond_7
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    :goto_4
    const v6, -0x636364

    invoke-direct {v0, v15, v10, v6, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v7, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v6, v1, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "unread"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const/4 v6, 0x2

    if-lez v3, :cond_8

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/high16 v7, -0x1000000

    invoke-direct {v0, v3, v10, v7, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v7, 0x8

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v11

    invoke-virtual {v3, v8, v10, v7, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    const v7, -0x173fb6

    const/16 v8, 0xa

    invoke-direct {v0, v7, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_8
    new-instance v3, Lcom/thegwchr/fuzzy/SocialOverlay$39;

    invoke-direct {v3, v0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay$39;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->conversationList:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_9
    return-void
.end method

.method private paintFriends()V
    .locals 12

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendsResult:Lorg/json/JSONObject;

    if-eqz v0, :cond_c

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    goto/16 :goto_7

    :cond_0
    const-string v1, "friends"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendsResult:Lorg/json/JSONObject;

    const-string v2, "incoming"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendsResult:Lorg/json/JSONObject;

    const-string v3, "outgoing"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v0, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    :goto_0
    move v5, v3

    move v6, v5

    :goto_1
    const-string v7, "online"

    if-ge v5, v4, :cond_3

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    add-int/lit8 v6, v6, 0x1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->chipRow:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->ALL:[Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "  "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v3, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->chip(Ljava/lang/String;II)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/thegwchr/fuzzy/Tr;->ONLINE:[Ljava/lang/String;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v9, -0xc13092

    const/4 v10, 0x1

    invoke-direct {p0, v5, v10, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->chip(Ljava/lang/String;II)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/thegwchr/fuzzy/Tr;->OFFLINE:[Ljava/lang/String;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int v6, v4, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v6, -0x636364

    const/4 v8, 0x2

    invoke-direct {p0, v5, v8, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->chip(Ljava/lang/String;II)V

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_4

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->query:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->REQUESTS_UPPER:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move v5, v3

    :goto_2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_4

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-direct {p0, v9, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->friendRow(Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    move v1, v3

    move v5, v1

    :goto_3
    if-ge v1, v4, :cond_9

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    iget v11, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->filter:I

    if-ne v11, v10, :cond_5

    if-eqz v9, :cond_8

    :cond_5
    if-ne v11, v8, :cond_6

    if-eqz v9, :cond_6

    goto :goto_4

    :cond_6
    iget-object v9, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->query:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    const-string v9, "nickname"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    iget-object v11, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->query:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    goto :goto_4

    :cond_7
    iget-object v9, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v6, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->friendRow(Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    :cond_8
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_9
    if-nez v5, :cond_b

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    if-nez v4, :cond_a

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->NO_FRIENDS:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_a
    const-string v1, "\u2014"

    :goto_5
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dimLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_b
    if-eqz v2, :cond_c

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_c

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    iget v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->filter:I

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SENT_UPPER:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_6
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v3, v0, :cond_c

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->friendList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {p0, v1, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->friendRow(Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_c
    :goto_7
    return-void
.end method

.method private paintProfile(Lorg/json/JSONObject;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "rockstarId"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "nickname"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "relation"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "online"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "inGtao"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v9, 0x40

    invoke-direct {v0, v3, v9}, Lcom/thegwchr/fuzzy/SocialOverlay;->avatar(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v9

    iget-object v10, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    const-string v11, "avatar"

    const/4 v12, 0x0

    invoke-virtual {v1, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x1

    invoke-static {v10, v11, v9, v13}, Lcom/thegwchr/fuzzy/Avatars;->load(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V

    invoke-virtual {v7, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    const-string v10, "crewTag"

    const-string v14, ""

    invoke-virtual {v1, v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    const-string v8, "null"

    if-nez v16, :cond_1

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_0

    goto :goto_0

    :cond_0
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "  ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "]"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    :cond_1
    :goto_0
    move-object v10, v14

    :goto_1
    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x16

    const/4 v12, -0x1

    invoke-direct {v0, v10, v11, v12, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v6, :cond_2

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->IN_GTA_ONLINE:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_2
    if-eqz v5, :cond_3

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->PLAYING_GTAV:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_3
    const-string v10, "lastSeen"

    const/4 v15, 0x0

    invoke-virtual {v1, v10, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->seen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :goto_2
    const v15, -0x636364

    if-nez v6, :cond_5

    if-eqz v5, :cond_4

    goto :goto_3

    :cond_4
    move v5, v15

    goto :goto_4

    :cond_5
    :goto_3
    const v5, -0xc13092

    :goto_4
    const/16 v11, 0xd

    const/4 v13, 0x0

    invoke-direct {v0, v10, v11, v5, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v5, "createdAt"

    const/4 v10, 0x0

    invoke-virtual {v1, v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->date(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Rockstar ID "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_6

    move-object v5, v14

    goto :goto_5

    :cond_6
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "   \u2022   "

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v11, Lcom/thegwchr/fuzzy/Tr;->MEMBER_SINCE:[Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v11, v5}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_5
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v10, 0xc

    const/4 v13, 0x0

    invoke-direct {v0, v5, v10, v15, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v5, v13, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v5, "bio"

    invoke-virtual {v1, v5, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->FRIENDS_N:[Ljava/lang/String;

    const-string v9, "friendsCount"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v7, v9}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    const/16 v8, 0xf

    const/4 v13, 0x0

    invoke-direct {v0, v5, v8, v12, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const/16 v8, 0xe

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v8

    invoke-virtual {v5, v13, v8, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v8, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_6
    const/16 v5, 0xc

    goto :goto_7

    :cond_7
    const/4 v13, 0x0

    goto :goto_6

    :goto_7
    invoke-direct {v0, v7, v5, v15, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v7

    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v7, v13, v5, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x10

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const-string v8, "friends"

    if-eqz v6, :cond_8

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    iget-object v9, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    instance-of v9, v9, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-eqz v9, :cond_8

    sget-object v9, Lcom/thegwchr/fuzzy/Tr;->JOIN_SESSION:[Ljava/lang/String;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcom/thegwchr/fuzzy/SocialOverlay$16;

    invoke-direct {v10, v0, v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay$16;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;ILjava/lang/String;)V

    const/4 v11, 0x1

    invoke-direct {v0, v9, v11, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_8
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    iget-object v9, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    instance-of v9, v9, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-eqz v9, :cond_9

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->inOnlineSession()Z

    move-result v9

    if-eqz v9, :cond_9

    sget-object v9, Lcom/thegwchr/fuzzy/Tr;->INVITE_SESSION:[Ljava/lang/String;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/16 v17, 0x1

    xor-int/lit8 v6, v6, 0x1

    new-instance v10, Lcom/thegwchr/fuzzy/SocialOverlay$17;

    invoke-direct {v10, v0, v3, v2}, Lcom/thegwchr/fuzzy/SocialOverlay$17;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;I)V

    invoke-direct {v0, v9, v6, v10}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_9
    const-string v6, "none"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->ADD_FRIEND:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/thegwchr/fuzzy/SocialOverlay$18;

    invoke-direct {v8, v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay$18;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V

    const/4 v11, 0x1

    invoke-direct {v0, v6, v11, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_8

    :cond_a
    const/4 v11, 0x1

    const-string v6, "incoming"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->ACCEPT:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/thegwchr/fuzzy/SocialOverlay$19;

    invoke-direct {v8, v0, v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay$19;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;ILjava/lang/String;)V

    invoke-direct {v0, v6, v11, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->DECLINE:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/thegwchr/fuzzy/SocialOverlay$20;

    invoke-direct {v8, v0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay$20;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    const/4 v13, 0x0

    invoke-direct {v0, v6, v13, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_8

    :cond_b
    const/4 v13, 0x0

    const-string v6, "outgoing"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/thegwchr/fuzzy/SocialOverlay$21;

    invoke-direct {v8, v0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay$21;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    invoke-direct {v0, v6, v13, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_8

    :cond_c
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->MESSAGE_BUTTON:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/thegwchr/fuzzy/SocialOverlay$22;

    invoke-direct {v8, v0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay$22;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    const/4 v11, 0x1

    invoke-direct {v0, v6, v11, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->REMOVE:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/thegwchr/fuzzy/SocialOverlay$23;

    invoke-direct {v8, v0, v3, v2}, Lcom/thegwchr/fuzzy/SocialOverlay$23;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;I)V

    const/4 v13, 0x0

    invoke-direct {v0, v6, v13, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_d
    :goto_8
    const-string v6, "self"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    const-string v4, "blocked"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->UNBLOCK:[Ljava/lang/String;

    goto :goto_9

    :cond_e
    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->BLOCK:[Ljava/lang/String;

    :goto_9
    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcom/thegwchr/fuzzy/SocialOverlay$24;

    invoke-direct {v8, v0, v4, v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay$24;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;ZILjava/lang/String;)V

    const/4 v13, 0x0

    invoke-direct {v0, v6, v13, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_a

    :cond_f
    const/4 v13, 0x0

    :goto_a
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_10

    new-instance v3, Landroid/widget/HorizontalScrollView;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v13}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    invoke-virtual {v3, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_10
    const-string v3, "achievements"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_11

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->FRIENDS_ONLY:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2, v15, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x16

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    invoke-virtual {v1, v13, v2, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_11
    invoke-direct {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->card()Landroid/widget/LinearLayout;

    move-result-object v4

    const-string v5, "count"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "total"

    const/16 v7, 0x4d

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v11, 0x1

    invoke-static {v6, v11}, Ljava/lang/Math;->max(II)I

    move-result v6

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->ACHIEVEMENTS:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    invoke-direct {v0, v7, v8, v12, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->ACH_PROGRESS:[Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xc

    const/4 v13, 0x0

    invoke-direct {v0, v7, v8, v15, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {v0, v5, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->progress(II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v5, "recent"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_12

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->RECENT_UNLOCKS:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x1

    invoke-direct {v0, v5, v8, v15, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/4 v7, 0x4

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/4 v13, 0x0

    invoke-virtual {v5, v13, v6, v13, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v5, 0x0

    :goto_b
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_12

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "id"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "at"

    const/4 v15, 0x0

    invoke-virtual {v6, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->date(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v7, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->achievementLine(ILjava/lang/String;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :cond_12
    const/4 v15, 0x0

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->myId()I

    move-result v3

    if-ne v2, v3, :cond_13

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->ACHIEVEMENTS:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u203a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, -0x173fb6

    const/16 v5, 0xd

    const/4 v11, 0x1

    invoke-direct {v0, v2, v5, v3, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0xa

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    const/4 v13, 0x0

    invoke-virtual {v2, v13, v3, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Lcom/thegwchr/fuzzy/SocialOverlay$25;

    invoke-direct {v3, v0}, Lcom/thegwchr/fuzzy/SocialOverlay$25;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_13
    iget-object v2, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->cardParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "game"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_15

    const-string v2, "hasStats"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "characters"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_14

    goto :goto_c

    :cond_14
    const-string v3, "lastCharacter"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    move-object v15, v2

    :goto_c
    if-eqz v15, :cond_15

    const-string v2, "active"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->card()Landroid/widget/LinearLayout;

    move-result-object v2

    const-string v3, "GTA Online"

    const/16 v8, 0x10

    const/4 v11, 0x1

    invoke-direct {v0, v3, v8, v12, v11}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->GTAO_RANK:[Ljava/lang/String;

    const-string v4, "rank"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xd

    const/4 v13, 0x0

    invoke-direct {v0, v3, v5, v12, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "wallet"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string v6, "bank"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    add-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "$%,d"

    invoke-static {v3, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const v3, -0xc13092

    const/16 v5, 0xd

    const/4 v13, 0x0

    invoke-direct {v0, v1, v5, v3, v13}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->cardParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_15
    return-void
.end method

.method private paintTabs()V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tabs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tab:I

    if-ne v0, v2, :cond_0

    const v2, -0xc3c3c4

    const/16 v3, 0x14

    invoke-direct {p0, v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tabs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tab:I

    if-ne v0, v2, :cond_1

    const/4 v2, -0x1

    goto :goto_2

    :cond_1
    const v2, -0x2f2f30

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private paintThreadEmpty()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->thread:Landroid/widget/LinearLayout;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->PICK_CONVERSATION:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->centred(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->composerRow:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private paintThreadHead(Lorg/json/JSONObject;)V
    .locals 10

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    const-string v0, "kind"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "group"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "nickname"

    if-eqz v0, :cond_0

    const-string v2, "#"

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->other(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    const/16 v3, 0x28

    invoke-direct {p0, v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->avatar(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    const v5, -0xb5b5b6

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->other(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "avatar"

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v2, v4}, Lcom/thegwchr/fuzzy/Avatars;->load(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V

    :goto_1
    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v6

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v2, v6, v8, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->titleOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x11

    const/4 v9, -0x1

    invoke-direct {p0, v6, v7, v9, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_3

    const-string v3, "members"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move v7, v8

    :goto_2
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_5

    if-lez v7, :cond_2

    const-string v9, ", "

    goto :goto_3

    :cond_2
    const-string v9, ""

    :goto_3
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_3
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->other(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v7, "online"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->ONLINE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_4
    const-string v7, "lastSeen"

    invoke-virtual {v1, v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->seen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v3, -0x636364

    invoke-direct {p0, v1, v5, v3, v8}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->LEAVE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SocialOverlay$40;

    invoke-direct {v2, p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay$40;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)V

    invoke-direct {p0, v1, v8, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_6
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->other(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "rockstarId"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadHead:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$41;

    invoke-direct {v1, p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay$41;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    const-string p1, "\u203a"

    invoke-direct {p0, p1, v8, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static parseColour(Ljava/lang/String;)I
    .locals 0

    :try_start_0
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const p0, -0x777778

    return p0
.end method

.method private pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;
    .locals 4

    if-eqz p2, :cond_0

    const/high16 v0, -0x1000000

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0xe

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v1

    const/16 v2, 0xb

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v0

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p2, :cond_1

    const p2, -0xf0f10

    goto :goto_1

    :cond_1
    const p2, -0xc5c5c6

    :goto_1
    const/16 v0, 0x18

    invoke-direct {p0, p2, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Lcom/thegwchr/fuzzy/SocialOverlay$51;

    invoke-direct {p2, p0, p3}, Lcom/thegwchr/fuzzy/SocialOverlay$51;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p2, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p3, 0xa

    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private progress(II)Landroid/view/View;
    .locals 4

    new-instance v0, Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    const/4 v2, 0x0

    const v3, 0x1010078

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v0, p2}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    const p1, -0x173fb6

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    const p1, -0xb5b5b6

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p2, 0x8

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {p1, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private refreshFriends()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$10;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$10;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    const-string p0, "GET"

    const-string v2, "/friends"

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v2, v3, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private static rockstarIdOf(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    :try_start_0
    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    aget-object v1, p0, v0

    const-string v2, "SC"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_1
    return v0
.end method

.method private roundIcon(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const/16 v0, 0x12

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v1, -0xc5c5c6

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x24

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    invoke-direct {v0, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private rounded(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private scrollToEnd()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->threadScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$45;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$45;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x636364

    const/4 v1, 0x1

    const/16 v2, 0xb

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3da3d70a    # 0.08f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v0

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private seen(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "null"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd\'T\'HH:mm:ss"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v0, "UTC"

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, p1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide p0

    sub-long/2addr v0, p0

    const-wide/32 p0, 0xea60

    div-long/2addr v0, p0

    const-wide/16 p0, 0x3c

    cmp-long v2, v0, p0

    if-gez v2, :cond_1

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SEEN_MIN:[Ljava/lang/String;

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-wide/16 v2, 0x5a0

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SEEN_HOURS:[Ljava/lang/String;

    div-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SEEN_DAYS:[Ljava/lang/String;

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->OFFLINE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->OFFLINE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private select(I)V
    .locals 5

    iget v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tab:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tab:I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tabs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->tabs:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-ne v1, p1, :cond_1

    const v3, -0xc3c3c4

    const/16 v4, 0x14

    invoke-direct {p0, v3, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-ne v1, p1, :cond_2

    const/4 v3, -0x1

    goto :goto_2

    :cond_2
    const v3, -0x2f2f30

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->signedIn()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->content:Landroid/widget/FrameLayout;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN_FIRST:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->centred(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_4
    sput v0, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    if-nez p1, :cond_5

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->buildFriends()V

    return-void

    :cond_5
    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->buildMessages(I)V

    return-void

    :cond_6
    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->buildAchievements()V

    return-void

    :cond_7
    const/4 v0, 0x3

    if-ne p1, v0, :cond_8

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->buildStore()V

    return-void

    :cond_8
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->buildSettings()V

    return-void
.end method

.method private sendMessage()V
    .locals 5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->composer:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget v1, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->composer:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "body"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/conversations/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/messages"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/thegwchr/fuzzy/SocialOverlay$44;

    invoke-direct {v4, p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay$44;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V

    const-string p0, "POST"

    invoke-virtual {v2, p0, v3, v1, v4}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method private showProfile(I)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->profilePane:Landroid/widget/LinearLayout;

    const-string v1, "\u2026"

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dimLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/users/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/profile"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SocialOverlay$15;

    invoke-direct {v2, p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay$15;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    const-string p0, "GET"

    const/4 p1, 0x0

    invoke-virtual {v0, p0, v1, p1, v2}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private signedIn()Z
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/GwscClient;->host()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "token"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;
    .locals 5

    if-eqz p2, :cond_0

    const/high16 v0, -0x1000000

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0xc

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v0

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-virtual {p1, v0, v3, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p2, :cond_1

    const p2, -0xf0f10

    goto :goto_1

    :cond_1
    const p2, -0xc5c5c6

    :goto_1
    const/16 v0, 0x10

    invoke-direct {p0, p2, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Lcom/thegwchr/fuzzy/SocialOverlay$50;

    invoke-direct {p2, p0, p3}, Lcom/thegwchr/fuzzy/SocialOverlay$50;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p2, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private storeCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 6

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v5, -0x1

    invoke-direct {p0, p1, v2, v5, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-nez p3, :cond_0

    const p1, -0xc13092

    goto :goto_0

    :cond_0
    const p1, -0x636364

    :goto_0
    const/16 v2, 0xd

    invoke-direct {p0, p2, v2, p1, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_1

    invoke-direct {p0, p3, v4, p4}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_1
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0xa

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->storeCards:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private text(Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    const-string p0, "sans-serif-medium"

    goto :goto_0

    :cond_0
    const-string p0, "sans-serif"

    :goto_0
    const/4 p1, 0x0

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x2

    int-to-float p1, p2

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object v0
.end method

.method private static time(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "null"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v2, "UTC"

    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/text/DateFormat;->getTimeInstance(I)Ljava/text/DateFormat;

    move-result-object v2

    invoke-virtual {v1, p0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    :goto_0
    return-object v0
.end method

.method private static titleCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private titleOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    const-string v0, "kind"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "group"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "name"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->other(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "nickname"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private toggleGroupForm()V
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->GROUP_NAME:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->fieldParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->dp(I)I

    move-result v4

    invoke-virtual {v2, v1, v5, v1, v4}, Landroid/view/View;->setPadding(IIII)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v5, Lcom/thegwchr/fuzzy/SocialOverlay$46;

    invoke-direct {v5, p0, v1, v2}, Lcom/thegwchr/fuzzy/SocialOverlay$46;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/util/List;Landroid/widget/LinearLayout;)V

    const-string v2, "GET"

    const-string v6, "/friends"

    const/4 v7, 0x0

    invoke-virtual {v4, v2, v6, v7, v5}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->groupForm:Landroid/widget/LinearLayout;

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->NEW_GROUP:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/thegwchr/fuzzy/SocialOverlay$47;

    invoke-direct {v5, p0, v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay$47;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/widget/EditText;Ljava/util/List;)V

    invoke-direct {p0, v4, v3, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->pillButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method show()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->activity:Landroid/app/Activity;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay;->events:Lcom/thegwchr/fuzzy/GwscEvents$Listener;

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/GwscEvents;->add(Landroid/content/Context;Lcom/thegwchr/fuzzy/GwscEvents$Listener;)V

    return-void
.end method
