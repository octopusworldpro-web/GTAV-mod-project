.class final Lcom/thegwchr/fuzzy/SocialToasts;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/SocialToasts$Toast;
    }
.end annotation


# static fields
.field private static final CARD:I = -0x1fdfdfe0

.field private static final GOLD:I = -0x173fb6

.field static final KIND_ACHIEVEMENT:I = 0x3

.field static final KIND_ACHIEVEMENT_ID:I = 0x5

.field static final KIND_FRIEND_ACCEPTED:I = 0x2

.field static final KIND_FRIEND_ONLINE:I = 0x0

.field static final KIND_FRIEND_REQUEST:I = 0x1

.field static final KIND_MESSAGE:I = 0x7

.field static final KIND_NOTICE:I = 0x4

.field private static final ORANGE:I = -0xf5fd0

.field private static final SHOW_MS:J = 0x1388L

.field private static final SLIDE_MS:J = 0x104L

.field private static final SUBTLE:I = -0x272728


# instance fields
.field private final activity:Landroid/app/Activity;

.field private attached:Z

.field private final handler:Landroid/os/Handler;

.field private final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/thegwchr/fuzzy/SocialToasts$Toast;",
            ">;"
        }
    .end annotation
.end field

.field private root:Landroid/widget/FrameLayout;

.field private showing:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->handler:Landroid/os/Handler;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->queue:Ljava/util/ArrayDeque;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/SocialToasts;)Ljava/util/ArrayDeque;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->queue:Ljava/util/ArrayDeque;

    return-object p0
.end method

.method static synthetic access$100(Lcom/thegwchr/fuzzy/SocialToasts;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialToasts;->next()V

    return-void
.end method

.method static synthetic access$200(Lcom/thegwchr/fuzzy/SocialToasts;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->root:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$302(Lcom/thegwchr/fuzzy/SocialToasts;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->showing:Z

    return p1
.end method

.method static synthetic access$400(Lcom/thegwchr/fuzzy/SocialToasts;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result p0

    return p0
.end method

.method private attach()Z
    .locals 10

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->attached:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    :cond_1
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->root:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    const/16 v8, 0x118

    const/4 v9, -0x3

    const/4 v5, -0x2

    const/4 v6, -0x2

    const/4 v7, 0x2

    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v0, 0x800035

    iput v0, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v3

    iput v3, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v0

    iput v0, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v0, "SocialClubToasts"

    invoke-virtual {v4, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialToasts;->root:Landroid/widget/FrameLayout;

    invoke-interface {v0, v3, v4}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    iput-boolean v1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->attached:Z

    return v1

    :catch_0
    move-exception v0

    move-object p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toast window refused: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GTAVSocial"

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method private card(Lcom/thegwchr/fuzzy/SocialToasts$Toast;)Landroid/view/View;
    .locals 11

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v2

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, -0x1fdfdfe0

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setElevation(F)V

    iget v2, p1, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->kind:I

    const/4 v4, 0x5

    const/4 v5, 0x3

    const/4 v6, -0x1

    if-ne v2, v4, :cond_2

    :try_start_0
    iget-object v2, p1, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->body:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move v2, v6

    :goto_0
    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/Achievements;->get(Landroid/content/Context;I)Lcom/thegwchr/fuzzy/Achievements$Definition;

    move-result-object v2

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-static {v4, v2, v1}, Lcom/thegwchr/fuzzy/Achievements;->icon(Landroid/content/Context;Lcom/thegwchr/fuzzy/Achievements$Definition;Z)Landroid/graphics/Bitmap;

    move-result-object v4

    new-instance v7, Lcom/thegwchr/fuzzy/SocialToasts$Toast;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->title:Ljava/lang/String;

    const-string v8, ""

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v2, Lcom/thegwchr/fuzzy/Achievements$Definition;->title:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v2, Lcom/thegwchr/fuzzy/Achievements$Definition;->description:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_1

    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\n"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/Achievements$Definition;->description:Ljava/lang/String;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_1
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_2
    invoke-direct {v7, v5, p1, v8}, Lcom/thegwchr/fuzzy/SocialToasts$Toast;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    move-object p1, v7

    goto :goto_3

    :cond_2
    const/4 v4, 0x0

    :goto_3
    iget v2, p1, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->kind:I

    const/4 v7, 0x1

    if-ne v2, v5, :cond_3

    move v2, v7

    goto :goto_4

    :cond_3
    move v2, v1

    :goto_4
    const/high16 v5, 0x41600000    # 14.0f

    const/4 v8, 0x2

    if-eqz v4, :cond_4

    new-instance v2, Landroid/widget/ImageView;

    iget-object v9, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-direct {v2, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v9

    invoke-direct {v4, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_9

    :cond_4
    new-instance v4, Landroid/widget/TextView;

    iget-object v9, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-direct {v4, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_5

    const-string v9, "\u2605"

    goto :goto_5

    :cond_5
    const-string v9, "SC"

    :goto_5
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v9, 0x11

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz v2, :cond_6

    const v9, -0xd5e000

    goto :goto_6

    :cond_6
    const/high16 v9, -0x1000000

    :goto_6
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v9, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v4, v9, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    if-eqz v2, :cond_7

    const/high16 v9, 0x41a00000    # 20.0f

    goto :goto_7

    :cond_7
    move v9, v5

    :goto_7
    invoke-virtual {v4, v8, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v9, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz v2, :cond_8

    const v2, -0x173fb6

    goto :goto_8

    :cond_8
    const v2, -0xf5fd0

    :goto_8
    invoke-virtual {v9, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v4, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x28

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v9

    invoke-direct {v2, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_9
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, p1, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->title:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v1, v8, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v1, p1, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->body:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object p1, p1, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->body:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x272728

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v1, v8, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0x12c

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setMaxWidth(I)V

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_9
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p1, -0x2

    invoke-direct {p0, p1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private dp(I)I
    .locals 0

    int-to-float p1, p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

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

.method static enabled(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "socialToasts"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private next()V
    .locals 5

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->showing:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->attached:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->attached:Z

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->root:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialToasts;->attach()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialToasts$2;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/SocialToasts$2;-><init>(Lcom/thegwchr/fuzzy/SocialToasts;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->showing:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/SocialToasts$Toast;

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/SocialToasts;->card(Lcom/thegwchr/fuzzy/SocialToasts$Toast;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/16 v2, 0x3c

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/SocialToasts;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x104

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/thegwchr/fuzzy/SocialToasts$3;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/SocialToasts$3;-><init>(Lcom/thegwchr/fuzzy/SocialToasts;Landroid/view/View;)V

    const-wide/16 v3, 0x1388

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_0
    return-void
.end method

.method static notice(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->feedNotice(Ljava/lang/String;)V

    return-void
.end method

.method static setEnabled(Landroid/content/Context;Z)V
    .locals 2

    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "socialToasts"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method detach()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->showing:Z

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/SocialToasts;->attached:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->attached:Z

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->root:Landroid/widget/FrameLayout;

    invoke-interface {v0, p0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method show(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialToasts;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/SocialToasts$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/SocialToasts$1;-><init>(Lcom/thegwchr/fuzzy/SocialToasts;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
