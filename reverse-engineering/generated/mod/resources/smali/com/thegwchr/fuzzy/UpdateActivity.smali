.class public final Lcom/thegwchr/fuzzy/UpdateActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# static fields
.field private static final COMPLETE_MARKER:Ljava/lang/String; = "preload-complete"

.field private static final ORANGE:I = -0xa59dd

.field private static final ORANGE_DARK:I = -0x2679e6

.field private static final PANEL:I = -0x33f4f4f3

.field private static final REQUEST_IMPORT:I = 0xa8c

.field private static final REQUEST_IMPORT_ZIP:I = 0xa8d

.field private static final TEXT_DIM:I = -0x474748


# instance fields
.field private backgroundIndex:I

.field private final backgrounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private compact:Z

.field private complete:Z

.field private cover:Landroid/graphics/Bitmap;

.field private coverView:Landroid/widget/ImageView;

.field private downloadButton:Landroid/widget/Button;

.field private final handler:Landroid/os/Handler;

.field private importButton:Landroid/widget/Button;

.field private indexUrl:Ljava/net/URL;

.field private lastImportProgress:J

.field private layers:[Landroid/widget/ImageView;

.field private final nextBackground:Ljava/lang/Runnable;

.field private progress:Landroid/widget/ProgressBar;

.field private running:Z

.field private serverButton:Landroid/widget/Button;

.field private status:Landroid/widget/TextView;

.field private updateAvailable:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->handler:Landroid/os/Handler;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->backgrounds:Ljava/util/List;

    new-instance v0, Lcom/thegwchr/fuzzy/UpdateActivity$7;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$7;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->nextBackground:Ljava/lang/Runnable;

    return-void
.end method

.method public static synthetic a(Lcom/thegwchr/fuzzy/UpdateActivity;JJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/UpdateActivity;->report(JJ)V

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/UpdateActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->running:Z

    return p0
.end method

.method static synthetic access$002(Lcom/thegwchr/fuzzy/UpdateActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->running:Z

    return p1
.end method

.method static synthetic access$100(Lcom/thegwchr/fuzzy/UpdateActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1002(Lcom/thegwchr/fuzzy/UpdateActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->complete:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->refreshState()V

    return-void
.end method

.method static synthetic access$1200(Lcom/thegwchr/fuzzy/UpdateActivity;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->fetchIndex()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lcom/thegwchr/fuzzy/UpdateActivity;JJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/UpdateActivity;->importProgress(JJ)V

    return-void
.end method

.method static synthetic access$1400(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->serverButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->importButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/thegwchr/fuzzy/UpdateActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->buttonLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->runDownload()V

    return-void
.end method

.method static synthetic access$1800(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->setPrepared()V

    return-void
.end method

.method static synthetic access$200(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->startDownload()V

    return-void
.end method

.method static synthetic access$2000(Lcom/thegwchr/fuzzy/UpdateActivity;)Ljava/net/URL;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->indexUrl:Ljava/net/URL;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$400(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/thegwchr/fuzzy/UpdateActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->backgrounds:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/thegwchr/fuzzy/UpdateActivity;)I
    .locals 0

    iget p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->backgroundIndex:I

    return p0
.end method

.method static synthetic access$602(Lcom/thegwchr/fuzzy/UpdateActivity;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->backgroundIndex:I

    return p1
.end method

.method static synthetic access$700(Lcom/thegwchr/fuzzy/UpdateActivity;)[Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->layers:[Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/thegwchr/fuzzy/UpdateActivity;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->drift(Landroid/widget/ImageView;)V

    return-void
.end method

.method static synthetic access$902(Lcom/thegwchr/fuzzy/UpdateActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->updateAvailable:Z

    return p1
.end method

.method public static synthetic b(Lcom/thegwchr/fuzzy/UpdateActivity;Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->open(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p0

    return-object p0
.end method

.method private buildUi()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v4, 0x258

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ge v3, v4, :cond_0

    move v3, v5

    goto :goto_0

    :cond_0
    move v3, v6

    :goto_0
    iput-boolean v3, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    iget-object v3, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->backgrounds:Ljava/util/List;

    const-string v4, "launcher/background"

    invoke-direct {v0, v3, v4}, Lcom/thegwchr/fuzzy/UpdateActivity;->loadBackgrounds(Ljava/util/List;Ljava/lang/String;)V

    const-string v3, "launcher/cover.png"

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/UpdateActivity;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->cover:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-boolean v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v4, :cond_1

    const/high16 v4, 0x41e00000    # 28.0f

    goto :goto_1

    :cond_1
    const/high16 v4, 0x42300000    # 44.0f

    :goto_1
    invoke-direct {v0, v4}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v4

    iget-boolean v9, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v9, :cond_2

    const/high16 v9, 0x41200000    # 10.0f

    goto :goto_2

    :cond_2
    const/high16 v9, 0x41800000    # 16.0f

    :goto_2
    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v9

    iget-boolean v11, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v11, :cond_3

    const/high16 v11, 0x41e00000    # 28.0f

    goto :goto_3

    :cond_3
    const/high16 v11, 0x42300000    # 44.0f

    :goto_3
    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v11

    iget-boolean v12, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v12, :cond_4

    const/high16 v12, 0x41000000    # 8.0f

    goto :goto_4

    :cond_4
    const/high16 v12, 0x41600000    # 14.0f

    :goto_4
    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v12

    invoke-virtual {v3, v4, v9, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x10

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v11, Lcom/thegwchr/fuzzy/Tr;->TAB_STORY:[Ljava/lang/String;

    invoke-static {v11}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/high16 v12, 0x41700000    # 15.0f

    invoke-static {v0, v11, v12, v2, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v11, -0x1

    invoke-virtual {v2, v11}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v14, 0x11

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v14

    invoke-virtual {v2, v15, v6, v14, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x41f00000    # 30.0f

    invoke-direct {v0, v15}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v15

    const/4 v7, -0x2

    invoke-direct {v14, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v14, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v14, :cond_5

    const/high16 v14, 0x42300000    # 44.0f

    goto :goto_5

    :cond_5
    const/high16 v14, 0x42500000    # 52.0f

    :goto_5
    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v14

    invoke-direct {v2, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v4, -0xeeeeef

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v4, 0x2

    new-array v14, v4, [Landroid/widget/ImageView;

    iput-object v14, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->layers:[Landroid/widget/ImageView;

    move v14, v6

    :goto_6
    const/4 v8, 0x0

    move/from16 v16, v12

    const/high16 v12, 0x3f800000    # 1.0f

    if-ge v14, v4, :cond_7

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v13, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    if-nez v14, :cond_6

    move v8, v12

    :cond_6
    invoke-virtual {v4, v8}, Landroid/view/View;->setAlpha(F)V

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v8, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->layers:[Landroid/widget/ImageView;

    aput-object v4, v8, v14

    add-int/lit8 v14, v14, 0x1

    move/from16 v12, v16

    const/4 v4, 0x2

    goto :goto_6

    :cond_7
    iget-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->backgrounds:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->layers:[Landroid/widget/ImageView;

    aget-object v4, v4, v6

    iget-object v13, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->backgrounds:Ljava/util/List;

    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Bitmap;

    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_8
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    sget-object v14, Landroid/graphics/drawable/GradientDrawable$Orientation;->BL_TR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v15, -0x20000000

    const/high16 v10, 0x60000000

    filled-new-array {v15, v10, v6}, [I

    move-result-object v10

    invoke-direct {v13, v14, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v4, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->cover:Landroid/graphics/Bitmap;

    const/high16 v10, 0x41a00000    # 20.0f

    if-eqz v4, :cond_a

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->coverView:Landroid/widget/ImageView;

    iget-object v13, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->cover:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->coverView:Landroid/widget/ImageView;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    iget-boolean v13, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v13, :cond_9

    const/high16 v13, 0x42dc0000    # 110.0f

    goto :goto_7

    :cond_9
    const/high16 v13, 0x43160000    # 150.0f

    :goto_7
    invoke-direct {v0, v13}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v13

    const v14, 0x800033

    invoke-direct {v4, v13, v7, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v14

    invoke-virtual {v4, v13, v14, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v13, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->coverView:Landroid/widget/ImageView;

    invoke-virtual {v2, v13, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-boolean v13, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v13, :cond_b

    const/high16 v13, 0x41b00000    # 22.0f

    goto :goto_8

    :cond_b
    const/high16 v13, 0x41e00000    # 28.0f

    :goto_8
    const-string v15, "Grand Theft Auto V"

    invoke-static {v0, v15, v13, v11, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v13

    const/high16 v14, 0x40400000    # 3.0f

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, -0x40000000    # -2.0f

    invoke-virtual {v13, v5, v8, v9, v10}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    invoke-virtual {v4, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->makeStatus()Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    iget-boolean v9, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v9, :cond_c

    const/high16 v9, 0x41500000    # 13.0f

    goto :goto_9

    :cond_c
    move/from16 v9, v16

    :goto_9
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v13

    invoke-virtual {v5, v6, v13, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    const/high16 v13, 0x43e60000    # 460.0f

    invoke-direct {v0, v13}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v13

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    invoke-direct {v0, v14}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v13

    int-to-float v13, v13

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v5, v13, v8, v14, v10}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v8, 0x800053

    invoke-direct {v5, v7, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v8

    iget-boolean v13, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v13, :cond_d

    const/high16 v13, 0x41600000    # 14.0f

    goto :goto_a

    :cond_d
    const/high16 v13, 0x41b00000    # 22.0f

    :goto_a
    invoke-direct {v0, v13}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v13

    invoke-virtual {v5, v10, v6, v8, v13}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/ProgressBar;

    const/4 v5, 0x0

    const v8, 0x1010078

    invoke-direct {v4, v0, v5, v8}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    const/16 v5, 0x3e8

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    const v5, 0x40ffffff    # 7.9999995f

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v8

    const/16 v10, 0x50

    invoke-direct {v5, v11, v8, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v3, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v0, v15, v5, v11, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->serverButton:Landroid/widget/Button;

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->SERVER:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->serverButton:Landroid/widget/Button;

    const-string v6, "X"

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->stylePill(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->serverButton:Landroid/widget/Button;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v6

    mul-float v6, v6, v16

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->serverButton:Landroid/widget/Button;

    new-instance v6, Lcom/thegwchr/fuzzy/UpdateActivity$1;

    invoke-direct {v6, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$1;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v6, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->serverButton:Landroid/widget/Button;

    invoke-virtual {v4, v6, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->importButton:Landroid/widget/Button;

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->IMPORT_FILES:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->importButton:Landroid/widget/Button;

    const-string v6, "Y"

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->stylePill(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->importButton:Landroid/widget/Button;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v6

    mul-float v6, v6, v16

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->importButton:Landroid/widget/Button;

    new-instance v6, Lcom/thegwchr/fuzzy/UpdateActivity$2;

    invoke-direct {v6, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$2;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v6, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->importButton:Landroid/widget/Button;

    invoke-virtual {v4, v6, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "B"

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->stylePill(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v6

    mul-float v6, v6, v16

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v6, Lcom/thegwchr/fuzzy/UpdateActivity$3;

    invoke-direct {v6, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$3;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->DOWNLOAD:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    const-string v6, "A"

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->stylePill(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v6

    mul-float v6, v6, v16

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    new-instance v6, Lcom/thegwchr/fuzzy/UpdateActivity$4;

    invoke-direct {v6, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$4;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v6, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v6, :cond_e

    const/high16 v8, 0x42300000    # 44.0f

    goto :goto_b

    :cond_e
    const/high16 v8, 0x42500000    # 52.0f

    :goto_b
    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v6

    invoke-direct {v5, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lcom/thegwchr/fuzzy/UpdateActivity$5;

    invoke-direct {v3, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$5;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private buttonLabel()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->gameFilesMissing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->updateAvailable:Z

    if-eqz p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->UPDATE_AND_PLAY:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DOWNLOAD:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->updateAvailable:Z

    if-eqz p0, :cond_2

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->UPDATE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->CHECK_UPDATES:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private checkForUpdate()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$9;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$9;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    const-string p0, "preload-update-check"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private destination(Ljava/io/File;Lorg/json/JSONObject;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p0, "path"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, ".fuzzy-part"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "\\"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object p2

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid asset path"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private downloadDepot(Lorg/json/JSONObject;)V
    .locals 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot create "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    const-string v3, "files"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const-wide/16 v5, 0x0

    move-wide v13, v5

    const/4 v8, 0x0

    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_3

    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-direct {v0, v2, v9}, Lcom/thegwchr/fuzzy/UpdateActivity;->destination(Ljava/io/File;Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/UpdateActivity;->length(Lorg/json/JSONObject;)J

    move-result-wide v9

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->addExact(JJ)J

    move-result-wide v13

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Duplicate asset path"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-virtual {v4}, Ljava/util/HashSet;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_15

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-static {v4}, Lcom/thegwchr/fuzzy/UpdateActivity;->sha256([B)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    const-string v10, "preload-complete"

    invoke-direct {v8, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/DepotState;->ready(Landroid/content/Context;)Z

    move-result v9

    const-string v15, "url"

    const/4 v10, 0x1

    if-eqz v9, :cond_4

    iput-boolean v10, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->complete:Z

    new-instance v2, Lcom/thegwchr/fuzzy/UpdateActivity$12;

    invoke-direct {v2, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$12;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->PRELOAD_VERIFIED:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_4
    new-instance v9, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;

    invoke-direct {v9, v0}, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;-><init>(Landroid/content/Context;)V

    move v11, v10

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x0

    :goto_2
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v12, v11, :cond_b

    invoke-virtual {v3, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    invoke-direct {v0, v2, v11}, Lcom/thegwchr/fuzzy/UpdateActivity;->destination(Ljava/io/File;Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v18

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/UpdateActivity;->length(Lorg/json/JSONObject;)J

    move-result-wide v19

    const-string v7, "sha256"

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v29, v2

    const-string v2, "[0-9a-f]{64}"

    invoke-virtual {v7, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    const-string v2, "path"

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->length()J

    move-result-wide v22

    cmp-long v2, v22, v19

    if-nez v2, :cond_5

    move-object/from16 v21, v7

    move-object/from16 v16, v9

    invoke-virtual/range {v16 .. v21}, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;->known(Ljava/lang/String;Ljava/io/File;JLjava/lang/String;)Z

    move-result v2

    move-object/from16 v7, v17

    move-object/from16 v17, v3

    move-object v3, v7

    move-object/from16 v7, v16

    move-object/from16 v9, v18

    move/from16 v16, v2

    move-object/from16 v2, v21

    if-eqz v16, :cond_6

    const/16 v16, 0x1

    goto :goto_3

    :cond_5
    move-object/from16 v2, v17

    move-object/from16 v17, v3

    move-object v3, v2

    move-object v2, v7

    move-object v7, v9

    move-object/from16 v9, v18

    :cond_6
    const/16 v16, 0x0

    :goto_3
    if-nez v16, :cond_7

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v18

    if-eqz v18, :cond_7

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v22

    cmp-long v18, v22, v19

    if-nez v18, :cond_7

    move-wide/from16 v30, v5

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->CHECKING_FILE:[Ljava/lang/String;

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    invoke-direct {v0, v9, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->matches(Ljava/io/File;Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-virtual {v7, v3, v9, v2}, Lcom/thegwchr/fuzzy/DepotDownloader$Verified;->remember(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    goto :goto_4

    :cond_7
    move-wide/from16 v30, v5

    :cond_8
    :goto_4
    if-eqz v16, :cond_9

    add-long v5, v30, v19

    invoke-direct {v0, v5, v6, v13, v14}, Lcom/thegwchr/fuzzy/UpdateActivity;->report(JJ)V

    goto :goto_5

    :cond_9
    new-instance v22, Lcom/thegwchr/fuzzy/DepotDownloader$Item;

    new-instance v5, Ljava/net/URL;

    iget-object v6, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->indexUrl:Ljava/net/URL;

    invoke-virtual {v11, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v5, v6, v11}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    move-object/from16 v27, v2

    move-object/from16 v24, v3

    move-object/from16 v28, v5

    move-object/from16 v23, v9

    move-wide/from16 v25, v19

    invoke-direct/range {v22 .. v28}, Lcom/thegwchr/fuzzy/DepotDownloader$Item;-><init>(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;Ljava/net/URL;)V

    move-object/from16 v2, v22

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-wide/from16 v5, v30

    :goto_5
    add-int/lit8 v12, v12, 0x1

    move-object v9, v7

    move-object/from16 v3, v17

    move-object/from16 v2, v29

    goto/16 :goto_2

    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid SHA-256"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    move-wide/from16 v30, v5

    move-object v7, v9

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->DOWNLOADING_FROM:[Ljava/lang/String;

    iget-object v3, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->indexUrl:Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    new-instance v9, Lcom/thegwchr/fuzzy/DepotDownloader;

    new-instance v2, Lcom/thegwchr/fuzzy/y;

    invoke-direct {v2, v0}, Lcom/thegwchr/fuzzy/y;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    new-instance v3, Lcom/thegwchr/fuzzy/z;

    invoke-direct {v3, v0}, Lcom/thegwchr/fuzzy/z;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-direct {v9, v2, v3, v7}, Lcom/thegwchr/fuzzy/DepotDownloader;-><init>(Lcom/thegwchr/fuzzy/DepotDownloader$Opener;Lcom/thegwchr/fuzzy/DepotDownloader$Progress;Lcom/thegwchr/fuzzy/DepotDownloader$Verified;)V

    move-wide/from16 v11, v30

    const/4 v2, 0x1

    invoke-virtual/range {v9 .. v14}, Lcom/thegwchr/fuzzy/DepotDownloader;->download(Ljava/util/List;JJ)V

    goto :goto_6

    :cond_c
    const/4 v2, 0x1

    :goto_6
    invoke-static {v8, v4}, Lcom/thegwchr/fuzzy/UpdateActivity;->writeText(Ljava/io/File;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    iput-boolean v2, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->complete:Z

    :goto_7
    const-string v2, "gameApp"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "apk"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$13;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$13;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_d
    if-eqz v1, :cond_f

    invoke-virtual {v1, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    goto :goto_8

    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "gameApp does not match the APK metadata"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    :goto_8
    if-eqz v1, :cond_10

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/AppUpdate;->isNewer(Landroid/content/Context;Lorg/json/JSONObject;)Z

    move-result v3

    if-nez v3, :cond_10

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->UP_TO_DATE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    return-void

    :cond_10
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v3

    if-nez v3, :cond_11

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->ALLOW_INSTALLS:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$14;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$14;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_11
    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->DOWNLOADING_UPDATE:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    move-object v3, v2

    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "fuzzy-update.apk"

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz v1, :cond_12

    const-wide/16 v3, 0x0

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->length(Lorg/json/JSONObject;)J

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lcom/thegwchr/fuzzy/UpdateActivity;->fetch(Lorg/json/JSONObject;Ljava/io/File;JJ)V

    const-string v3, "versionCode"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v2, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->install(Ljava/io/File;I)V

    return-void

    :cond_12
    invoke-direct {v0, v3, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadGameApp(Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v3

    const-wide/32 v5, 0x7fffffff

    cmp-long v3, v3, v5

    if-gtz v3, :cond_13

    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v3

    long-to-int v1, v3

    invoke-direct {v0, v2, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->install(Ljava/io/File;I)V

    return-void

    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid update APK"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot record the preload"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Empty depot"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private downloadGameApp(Ljava/lang/String;Ljava/io/File;)V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "fuzzy-update.download"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/net/URL;

    iget-object v3, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->indexUrl:Ljava/net/URL;

    move-object/from16 v4, p1

    invoke-direct {v2, v3, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->open(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v2

    :try_start_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_5

    invoke-virtual {v2}, Ljava/net/URLConnection;->getContentLengthLong()J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v7, 0x40000

    :try_start_2
    new-array v7, v7, [B

    const-wide/16 v8, 0x0

    move-wide v10, v8

    move-wide v12, v10

    :cond_0
    :goto_0
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v14

    const/4 v15, -0x1

    if-eq v14, v15, :cond_1

    const/4 v15, 0x0

    invoke-virtual {v6, v7, v15, v14}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v14, v14

    add-long/2addr v10, v14

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    cmp-long v16, v3, v8

    if-lez v16, :cond_0

    sub-long v16, v14, v12

    const-wide/16 v18, 0xfa

    cmp-long v16, v16, v18

    if-ltz v16, :cond_0

    invoke-direct {v0, v10, v11, v3, v4}, Lcom/thegwchr/fuzzy/UpdateActivity;->report(JJ)V

    move-wide v12, v14

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    goto :goto_2

    :cond_1
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    cmp-long v0, v3, v8

    if-ltz v0, :cond_3

    cmp-long v0, v10, v3

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Incomplete update download"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_6

    :cond_3
    :goto_1
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/system/Os;->rename(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    :catchall_2
    move-exception v0

    move-object v1, v0

    goto :goto_4

    :goto_2
    :try_start_5
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_6
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_4
    if-eqz v5, :cond_4

    :try_start_7
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_5
    throw v1

    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Update download HTTP "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :goto_6
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method private dp(F)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private drawnCheck()Landroid/graphics/drawable/Drawable;
    .locals 2

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v0

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$8;

    invoke-direct {v1, p0, v0}, Lcom/thegwchr/fuzzy/UpdateActivity$8;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;I)V

    const/4 p0, 0x0

    invoke-virtual {v1, p0, p0, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-object v1
.end method

.method private drift(Landroid/widget/ImageView;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f8a3d71    # 1.08f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x2710

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private fetch(Lorg/json/JSONObject;Ljava/io/File;JJ)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->length(Lorg/json/JSONObject;)J

    move-result-wide v2

    const-string v4, "sha256"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "[0-9a-f]{64}"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_15

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->CHECKING_FILE:[Ljava/lang/String;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v5, v5, v2

    if-nez v5, :cond_0

    move-object/from16 v5, p2

    invoke-direct {v0, v5, v4}, Lcom/thegwchr/fuzzy/UpdateActivity;->matches(Ljava/io/File;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    return-void

    :cond_0
    move-object/from16 v5, p2

    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot create "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_0
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".fuzzy-part"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    cmp-long v8, v8, v2

    if-lez v8, :cond_5

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_1

    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot reset partial file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_1
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v6}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v10

    sub-long v12, v2, v8

    cmp-long v6, v10, v12

    if-ltz v6, :cond_13

    cmp-long v6, v8, v2

    if-ltz v6, :cond_7

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_2

    :cond_6
    move-wide/from16 v16, v2

    goto/16 :goto_8

    :cond_7
    :goto_2
    new-instance v6, Ljava/net/URL;

    iget-object v10, v0, Lcom/thegwchr/fuzzy/UpdateActivity;->indexUrl:Ljava/net/URL;

    const-string v11, "url"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v10, v1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/UpdateActivity;->open(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v1

    const-wide/16 v10, 0x0

    cmp-long v6, v8, v10

    const-string v12, "-"

    if-lez v6, :cond_8

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "bytes="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "Range"

    invoke-virtual {v1, v14, v13}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :try_start_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v13

    const/16 v14, 0xc8

    if-ne v13, v14, :cond_9

    move-wide v8, v10

    goto :goto_3

    :cond_9
    if-eqz v6, :cond_12

    const/16 v6, 0xce

    if-ne v13, v6, :cond_12

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "bytes "

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v14, 0x1

    sub-long v14, v2, v14

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "/"

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v12, "Content-Range"

    invoke-virtual {v1, v12}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_12

    :goto_3
    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    :try_start_1
    new-instance v12, Ljava/io/FileOutputStream;

    cmp-long v13, v8, v10

    if-lez v13, :cond_a

    const/4 v13, 0x1

    goto :goto_4

    :cond_a
    const/4 v13, 0x0

    :goto_4
    invoke-direct {v12, v7, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const/high16 v13, 0x40000

    :try_start_2
    new-array v13, v13, [B

    :goto_5
    invoke-virtual {v6, v13}, Ljava/io/InputStream;->read([B)I

    move-result v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/4 v14, -0x1

    if-eq v15, v14, :cond_d

    move-wide/from16 v16, v2

    move-object v3, v1

    int-to-long v1, v15

    sub-long v18, v16, v8

    cmp-long v14, v1, v18

    if-gtz v14, :cond_c

    const/4 v14, 0x0

    :try_start_3
    invoke-virtual {v12, v13, v14, v15}, Ljava/io/FileOutputStream;->write([BII)V

    add-long/2addr v8, v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v18, v1, v10

    const-wide/16 v20, 0xfa

    cmp-long v15, v18, v20

    if-ltz v15, :cond_b

    add-long v10, p3, v8

    move-wide/from16 v14, p5

    invoke-direct {v0, v10, v11, v14, v15}, Lcom/thegwchr/fuzzy/UpdateActivity;->report(JJ)V

    move-wide v10, v1

    goto :goto_7

    :catchall_0
    move-exception v0

    :goto_6
    move-object v1, v0

    goto/16 :goto_a

    :cond_b
    move-wide/from16 v14, p5

    :goto_7
    move-object v1, v3

    move-wide/from16 v2, v16

    goto :goto_5

    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Download exceeds declared size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    move-wide/from16 v16, v2

    move-object v3, v1

    invoke-virtual {v12}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :goto_8
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v1

    cmp-long v1, v1, v16

    if-nez v1, :cond_10

    invoke-direct {v0, v7, v4}, Lcom/thegwchr/fuzzy/UpdateActivity;->matches(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_e

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot remove corrupt download"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SHA-256 mismatch for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/system/Os;->rename(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Incomplete download"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_e

    :catchall_2
    move-exception v0

    :goto_9
    move-object v1, v0

    goto :goto_c

    :catchall_3
    move-exception v0

    move-object v3, v1

    goto :goto_6

    :goto_a
    :try_start_6
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_b

    :catchall_4
    move-exception v0

    :try_start_7
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_5
    move-exception v0

    move-object v3, v1

    goto :goto_9

    :goto_c
    if-eqz v6, :cond_11

    :try_start_8
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_d

    :catchall_6
    move-exception v0

    :try_start_9
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_11
    :goto_d
    throw v1

    :catchall_7
    move-exception v0

    move-object v3, v1

    goto :goto_e

    :cond_12
    move-object v3, v1

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected download response "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :goto_e
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not enough free space"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid partial file path"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid SHA-256"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private fetchIndex()Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SELECTING_MIRROR:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Origins;->indexUrl(Landroid/content/Context;)Ljava/net/URL;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->indexUrl:Ljava/net/URL;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SELECTED_MIRROR:[Ljava/lang/String;

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V

    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->indexUrl:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "check"

    invoke-virtual {v1, v3, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->open(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x2000

    new-array v3, v3, [B

    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    add-int/2addr v5, v4

    const/high16 v6, 0x200000

    if-gt v5, v6, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v2, "Index too large"

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/DepotState;->save(Landroid/content/Context;Lorg/json/JSONObject;)V

    return-object v3

    :catchall_1
    move-exception p0

    goto :goto_3

    :goto_1
    if-eqz v1, :cond_2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_3
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0
.end method

.method private gameFilesMissing()Z
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/DepotState;->ready(Landroid/content/Context;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private hideSystemBars()V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private importProgress(JJ)V
    .locals 9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    cmp-long v2, p1, p3

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->lastImportProgress:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    :cond_0
    iput-wide v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->lastImportProgress:J

    new-instance v3, Lcom/thegwchr/fuzzy/UpdateActivity$15;

    move-object v4, p0

    move-wide v7, p1

    move-wide v5, p3

    invoke-direct/range {v3 .. v8}, Lcom/thegwchr/fuzzy/UpdateActivity$15;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;JJ)V

    invoke-virtual {v4, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private install(Ljava/io/File;I)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    int-to-long v3, p2

    cmp-long p2, v0, v3

    if-nez p2, :cond_4

    invoke-static {p0, v3, v4}, Lcom/thegwchr/fuzzy/AppUpdate;->installable(Landroid/content/Context;J)Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object p2

    new-instance v0, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v1

    :try_start_0
    invoke-virtual {p2, v1}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    const-string v4, "base.apk"

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/high16 v0, 0x40000

    :try_start_3
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {v9, v0}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    invoke-virtual {p1, v0, v2, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_2

    :cond_0
    invoke-virtual {v3, p1}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_1

    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object p0, v0

    goto :goto_4

    :cond_1
    :goto_1
    :try_start_5
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/thegwchr/fuzzy/InstallResult;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0xa000000

    invoke-static {p0, v1, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->CONFIRM_INSTALL:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->show(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-virtual {v3}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p0, v0

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object p0, v0

    goto :goto_6

    :goto_2
    if-eqz p1, :cond_2

    :try_start_7
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object p1, v0

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_3
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :goto_4
    :try_start_9
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object p1, v0

    :try_start_a
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :goto_6
    if-eqz v3, :cond_3

    :try_start_b
    invoke-virtual {v3}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v0

    move-object p1, v0

    :try_start_c
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_7
    throw p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    :goto_8
    invoke-virtual {p2, v1}, Landroid/content/pm/PackageInstaller;->abandonSession(I)V

    throw p0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "APK package or version does not match this release"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private length(Lorg/json/JSONObject;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p0, "bytes"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide p0

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    return-wide p0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid file size"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private loadBackgrounds(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x8

    if-gt v0, v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private makeButton(Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 4

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setAllCaps(Z)V

    if-eqz p2, :cond_0

    const/high16 p1, -0x1000000

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const-string p1, "sans-serif-condensed"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_1

    const/high16 p1, 0x41b00000    # 22.0f

    goto :goto_1

    :cond_1
    const/high16 p1, 0x41500000    # 13.0f

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_2

    const p1, 0x3e3851ec    # 0.18f

    goto :goto_2

    :cond_2
    const p1, 0x3ca3d70a    # 0.02f

    :goto_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result p1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, p1, v3}, Landroid/view/View;->setPadding(IIII)V

    if-nez p2, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 p1, 0xd

    const/4 v2, 0x2

    const/16 v3, 0x9

    invoke-virtual {v0, v3, p1, v1, v2}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    :cond_3
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    if-eqz p2, :cond_4

    const/high16 v1, 0x40800000    # 4.0f

    goto :goto_3

    :cond_4
    const/high16 v1, 0x40400000    # 3.0f

    :goto_3
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_5

    const p2, -0xa59dd

    const v1, -0x2679e6

    filled-new-array {p2, v1}, [I

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    sget-object p2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    goto :goto_4

    :cond_5
    const p2, -0x33f4f4f3    # -3.6449332E7f

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result p2

    const v1, 0x40ffffff    # 7.9999995f

    invoke-virtual {p1, p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :goto_4
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Lcom/thegwchr/fuzzy/UpdateActivity$6;

    invoke-direct {p1, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$6;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method private makeStatus()Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v1, -0x474748

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x0

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v1, :cond_0

    const/high16 v1, 0x41600000    # 14.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41b00000    # 22.0f

    :goto_0
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private makeTab(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "sans-serif-condensed"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, 0x3df5c28f    # 0.12f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p1, 0x41800000    # 16.0f

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result p1

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result p0

    invoke-virtual {v0, v1, v2, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    const-string p0, "sans-serif-condensed"

    const/4 p1, 0x1

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method private matches(Ljava/io/File;Ljava/lang/String;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p0, "SHA-256"

    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p1, 0x40000

    :try_start_0
    new-array p1, p1, [B

    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    invoke-virtual {p0, p1, v3, v1}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    array-length v0, p0

    :goto_1
    if-ge v3, v0, :cond_1

    aget-byte v1, p0, v3

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v1, v1, 0xff

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "%02x"

    invoke-static {v2, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p2, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :goto_2
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
.end method

.method private open(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/net/URL;->getAuthority()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->indexUrl:Ljava/net/URL;

    invoke-virtual {p0}, Ljava/net/URL;->getAuthority()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 p1, 0x3a98

    invoke-virtual {p0, p1}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 p1, 0x7530

    invoke-virtual {p0, p1}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const-string p1, "Accept-Encoding"

    const-string v0, "identity"

    invoke-virtual {p0, p1, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Download URL must use the release server"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private primaryParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43960000    # 300.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v1

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v2, :cond_0

    const/high16 v2, 0x42600000    # 56.0f

    goto :goto_0

    :cond_0
    const/high16 v2, 0x42800000    # 64.0f

    :goto_0
    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x41200000    # 10.0f

    goto :goto_1

    :cond_1
    const/high16 v1, 0x41600000    # 14.0f

    :goto_1
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-object v0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_1
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v1
.end method

.method private refreshState()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->buttonLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/DepotState;->ready(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->complete:Z

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->gameFilesMissing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->VERIFY_FILES:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->complete:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->setPrepared()V

    return-void

    :cond_2
    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->GAME_READY:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private report(JJ)V
    .locals 6

    invoke-static {p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/DownloadService;->progress(JJ)V

    new-instance v0, Lcom/thegwchr/fuzzy/UpdateActivity$16;

    move-object v1, p0

    move-wide v4, p1

    move-wide v2, p3

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/UpdateActivity$16;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;JJ)V

    invoke-virtual {v1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private runDownload()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->fetchIndex()Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadDepot(Lorg/json/JSONObject;)V

    return-void
.end method

.method private setPrepared()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->UP_TO_DATE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "preload_check"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->drawnCheck()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static sha256([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private show(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/thegwchr/fuzzy/UpdateActivity$17;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity$17;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startDownload()V
    .locals 3

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->running:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->serverButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->importButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->DOWNLOADING:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->status:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->gameFilesMissing()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->GETTING_LIST:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CONTACTING_SERVER:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_2

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa8b

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_2
    const-class v0, Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/DownloadService;->start(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$11;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$11;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    const-string p0, "preload-download"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private startSlideshow()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->nextBackground:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->backgrounds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->layers:[Landroid/widget/ImageView;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->drift(Landroid/widget/ImageView;)V

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->nextBackground:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2328

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private statusParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->compact:Z

    const/4 v2, -0x2

    if-eqz v1, :cond_0

    const/high16 v1, 0x43aa0000    # 340.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->dp(F)I

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v2

    :goto_0
    invoke-direct {v0, p0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p0, 0x1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return p0

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dispatchMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dispatchKey(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/GtaFrontend;->touched()V

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0xa8c

    const/16 v1, 0xa8d

    if-eq p1, v0, :cond_0

    if-ne p1, v1, :cond_3

    :cond_0
    const/4 v0, -0x1

    if-ne p2, v0, :cond_3

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_3

    iget-boolean p2, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->running:Z

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const/4 p3, 0x1

    const/4 v0, 0x0

    if-ne p1, v1, :cond_2

    move p1, p3

    goto :goto_0

    :cond_2
    move p1, v0

    :goto_0
    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->running:Z

    iget-object p3, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->downloadButton:Landroid/widget/Button;

    invoke-virtual {p3, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object p3, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->serverButton:Landroid/widget/Button;

    invoke-virtual {p3, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object p3, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->importButton:Landroid/widget/Button;

    invoke-virtual {p3, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p3

    const/16 v0, 0x80

    invoke-virtual {p3, v0}, Landroid/view/Window;->addFlags(I)V

    new-instance p3, Ljava/lang/Thread;

    new-instance v0, Lcom/thegwchr/fuzzy/UpdateActivity$10;

    invoke-direct {v0, p0, p1, p2}, Lcom/thegwchr/fuzzy/UpdateActivity$10;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity;ZLandroid/net/Uri;)V

    const-string p0, "game-import"

    invoke-direct {p3, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    :cond_3
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/UiSounds;->init(Landroid/content/Context;)V

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, 0x1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->create(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/DepotState;->ready(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->complete:Z

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->padFocus(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->hideSystemBars()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->refreshState()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->pause()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherMusic;->play(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->hideSystemBars()V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity;->running:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->refreshState()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->checkForUpdate()V

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->startSlideshow()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->hideSystemBars()V

    :cond_0
    return-void
.end method
