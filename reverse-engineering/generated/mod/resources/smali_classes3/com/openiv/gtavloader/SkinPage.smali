.class final Lcom/openiv/gtavloader/SkinPage;
.super Ljava/lang/Object;
.source "SkinPage.java"


# static fields
.field private static final ACCENT:I = -0xa9b5

.field private static final KEY_OUTFIT:Ljava/lang/String; = "skin_random_outfit"

.field private static final KEY_RECENT:Ljava/lang/String; = "skin_recent"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_RESULTS:I = 0x96

.field private static final MAX_RETRY:I = 0x3c

.field private static final PREF:Ljava/lang/String; = "bhai_trainer"

.field private static final RETRY_MS:J = 0x96L

.field private static final RNG:Ljava/util/Random;

.field private static busyToken:I

.field private static category:I

.field private static query:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/openiv/gtavloader/SkinPage;->MAIN:Landroid/os/Handler;

    .line 33
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/openiv/gtavloader/SkinPage;->RNG:Ljava/util/Random;

    const-string v0, ""

    .line 34
    sput-object v0, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    const/4 v0, -0x1

    .line 35
    sput v0, Lcom/openiv/gtavloader/SkinPage;->category:I

    const/4 v0, 0x0

    .line 36
    sput v0, Lcom/openiv/gtavloader/SkinPage;->busyToken:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    sput-object p0, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 23
    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->renderList(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private static apply(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 243
    sget v0, Lcom/openiv/gtavloader/SkinPage;->busyToken:I

    add-int/lit8 v5, v0, 0x1

    sput v5, Lcom/openiv/gtavloader/SkinPage;->busyToken:I

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "skin "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->randomOutfit(Lcom/openiv/gtavloader/NSMenuService;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, " rand"

    goto :goto_0

    :cond_0
    const-string v1, " def"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u2192 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->log(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    .line 246
    invoke-static/range {v1 .. v6}, Lcom/openiv/gtavloader/SkinPage;->attempt(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method static applyQuery(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 2

    move-object v0, p1

    .line 126
    invoke-static {v0}, Lcom/openiv/gtavloader/SkinPage;->findExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 127
    invoke-static {p1}, Lcom/openiv/gtavloader/SkinPage;->model(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/openiv/gtavloader/SkinPage;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/openiv/gtavloader/SkinPage;->apply(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "[a-z0-9_]+|0x[0-9a-f]{1,8}"

    .line 128
    invoke-virtual {v0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0, v0, v0}, Lcom/openiv/gtavloader/SkinPage;->apply(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 129
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "skin not found: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->log(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static applyTyped(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V
    .locals 3

    .line 123
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 124
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "disableInputFocus"

    .line 125
    const-class v2, Landroid/view/View;

    invoke-static {p0, v1, v2, p1}, Lcom/openiv/gtavloader/SkinPage;->invoke(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->applyQuery(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    return-void
.end method

.method private static attempt(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 8

    .line 250
    new-instance v7, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;

    move-object v0, v7

    move v1, p4

    move v2, p5

    move-object v3, p0

    move-object v4, p3

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;-><init>(IILcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v7}, Lcom/openiv/gtavloader/Bridge;->send(Ljava/lang/String;Lcom/openiv/gtavloader/Bridge$Callback;)V

    return-void
.end method

.method static baseName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private static categoryGrid(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)Landroid/view/View;
    .locals 10

    sget v0, Lcom/openiv/gtavloader/SkinPage;->category:I

    if-ltz v0, :cond_0

    sget-object v1, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;

    invoke-direct {v2, v0, p1, p0}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;-><init>(ILandroid/widget/LinearLayout;Lcom/openiv/gtavloader/NSMenuService;)V

    const-string v3, "\u2190 ALL CATEGORIES"

    const v4, -0xa9b5

    invoke-static {p0, v3, v4, v2}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {p0, v5}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1

    .line 133
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 134
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    .line 136
    :goto_0
    sget-object v5, Lcom/openiv/gtavloader/SkinData;->CATEGORIES:[[Ljava/lang/String;

    array-length v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    if-ge v4, v5, :cond_4

    .line 137
    rem-int/lit8 v5, v4, 0x2

    if-nez v5, :cond_1

    .line 138
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 139
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 140
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    :cond_1
    sget-object v5, Lcom/openiv/gtavloader/SkinData;->CATEGORIES:[[Ljava/lang/String;

    aget-object v5, v5, v4

    .line 144
    sget v7, Lcom/openiv/gtavloader/SkinPage;->category:I

    if-ne v7, v4, :cond_2

    sget-object v7, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v1

    goto :goto_1

    :cond_2
    move v7, v3

    .line 145
    :goto_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v9, v5, v3

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "  "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v5

    sub-int/2addr v5, v1

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v7, :cond_3

    const v7, -0xa9b5

    goto :goto_2

    :cond_3
    const/4 v7, -0x1

    :goto_2
    new-instance v8, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;

    invoke-direct {v8, v4, p1, p0}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;-><init>(ILandroid/widget/LinearLayout;Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-static {p0, v5, v7, v8}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v7, 0x41100000    # 9.0f

    .line 151
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 152
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40400000    # 3.0f

    .line 153
    invoke-static {p0, v6}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 154
    invoke-static {p0, v6}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 155
    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 157
    :cond_4
    sget-object p1, Lcom/openiv/gtavloader/SkinData;->CATEGORIES:[[Ljava/lang/String;

    array-length p1, p1

    rem-int/lit8 p1, p1, 0x2

    if-ne p1, v1, :cond_5

    if-eqz v2, :cond_5

    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    return-object v0
.end method

.method static chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    .line 357
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 358
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xb0901

    .line 359
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41200000    # 10.0f

    .line 360
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 361
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    .line 362
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x1

    .line 363
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v1, 0x40a00000    # 5.0f

    .line 364
    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {p0, v3}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 365
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    const p1, 0x3de147ae    # 0.11f

    goto :goto_0

    :cond_0
    const p1, 0x3e99999a    # 0.3f

    :goto_0
    const/high16 v1, 0x41200000    # 10.0f

    .line 366
    invoke-static {p0, v1, p2, p1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object p0

    invoke-static {v0, p2}, Lcom/openiv/gtavloader/ui/NSRedStyle;->chip(Landroid/widget/TextView;I)V

    .line 367
    new-instance p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda8;

    invoke-direct {p0, p3}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static chipGrid(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;[Ljava/lang/String;)V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_2

    aget-object v2, p2, v1

    add-int/lit8 v3, v1, -0x1

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_0

    const/4 v4, 0x0

    new-array v4, v4, [Landroid/view/View;

    invoke-static {p0, v4}, Lcom/openiv/gtavloader/SkinPage;->row(Lcom/openiv/gtavloader/NSMenuService;[Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    invoke-static {v2}, Lcom/openiv/gtavloader/SkinPage;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2}, Lcom/openiv/gtavloader/SkinPage;->note(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_1
    new-instance v6, Lcom/openiv/gtavloader/SkinPage$Apply;

    invoke-direct {v6, p0, v2}, Lcom/openiv/gtavloader/SkinPage$Apply;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    const/4 v7, -0x1

    invoke-static {p0, v5, v7, v6}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x40400000    # 3.0f

    invoke-static {p0, v7}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    array-length v2, p2

    add-int/lit8 v2, v2, -0x1

    rem-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_3

    if-eqz v0, :cond_3

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    return-void
.end method

.method static dp(Lcom/openiv/gtavloader/NSMenuService;F)I
    .locals 0

    .line 332
    invoke-static {p0, p1}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private static findExact(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 292
    sget-object v0, Lcom/openiv/gtavloader/SkinData;->CATEGORIES:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    const/4 v4, 0x1

    .line 293
    :goto_1
    array-length v5, v3

    if-ge v4, v5, :cond_2

    .line 294
    aget-object v5, v3, v4

    invoke-static {v5}, Lcom/openiv/gtavloader/SkinPage;->model(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    aget-object v5, v3, v4

    invoke-static {v5}, Lcom/openiv/gtavloader/SkinPage;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    aget-object p0, v3, v4

    return-object p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method static invoke(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/openiv/gtavloader/NSMenuService;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 324
    :try_start_0
    const-class v0, Lcom/openiv/gtavloader/NSMenuService;

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    .line 325
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 326
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static item(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 8

    .line 191
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 192
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 193
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 194
    invoke-static {p0, v2}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {p0, v4}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v5

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {p0, v6}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v6

    invoke-static {p0, v4}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, 0x3da3d70a    # 0.08f

    const/4 v4, -0x1

    .line 195
    invoke-static {p0, v2, v4, v3}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v2

    invoke-static {v0}, Lcom/openiv/gtavloader/ui/NSRedStyle;->input(Landroid/view/View;)V

    .line 196
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 197
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 198
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 199
    invoke-static {p1}, Lcom/openiv/gtavloader/SkinPage;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, -0xb0901

    .line 200
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41200000    # 10.0f

    .line 201
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 202
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 203
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 204
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/openiv/gtavloader/SkinPage;->note(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez p2, :cond_0

    move-object p2, v6

    goto :goto_0

    :cond_0
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  \u2022  "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    const p2, -0x7f0b0901

    .line 207
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 208
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 209
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 210
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v5, v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "APPLY"

    .line 213
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0xa9b5

    .line 214
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 216
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 217
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 219
    new-instance p2, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0, p1}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda6;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 221
    invoke-static {p0, p2}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 222
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static synthetic lambda$attempt$11(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6

    add-int/lit8 v5, p5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 254
    invoke-static/range {v0 .. v5}, Lcom/openiv/gtavloader/SkinPage;->attempt(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method static synthetic lambda$attempt$12(ILjava/lang/String;ILcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 251
    sget v0, Lcom/openiv/gtavloader/SkinPage;->busyToken:I

    if-eq p0, v0, :cond_0

    return-void

    :cond_0
    const-string v0, "pending"

    if-eqz p1, :cond_1

    .line 252
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x3c

    if-ge p2, v1, :cond_1

    .line 253
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "loading "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u2026 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v0, p2, 0x64

    div-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/openiv/gtavloader/SkinPage;->log(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    .line 254
    sget-object p1, Lcom/openiv/gtavloader/SkinPage;->MAIN:Landroid/os/Handler;

    new-instance v7, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda10;

    move-object v0, v7

    move-object v1, p3

    move-object v2, p5

    move-object v3, p6

    move-object v4, p4

    move v5, p0

    move v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda10;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const-wide/16 p2, 0x96

    invoke-virtual {p1, v7, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    if-eqz p1, :cond_2

    const-string p0, "ok"

    .line 257
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 258
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "skin: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/openiv/gtavloader/SkinPage;->log(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    .line 259
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/openiv/gtavloader/SkinPage;->remember(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_3

    .line 260
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 261
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "err model took too long to load: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/openiv/gtavloader/SkinPage;->log(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    .line 263
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_4
    const-string p1, "err no response"

    :cond_5
    invoke-static {p3, p1}, Lcom/openiv/gtavloader/SkinPage;->log(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$attempt$13(IILcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 250
    sget-object v0, Lcom/openiv/gtavloader/SkinPage;->MAIN:Landroid/os/Handler;

    new-instance v9, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda9;

    move-object v1, v9

    move v2, p0

    move-object/from16 v3, p6

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v1 .. v8}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda9;-><init>(ILjava/lang/String;ILcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$categoryGrid$9(ILandroid/widget/LinearLayout;Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 1

    .line 146
    sget v0, Lcom/openiv/gtavloader/SkinPage;->category:I

    if-ne v0, p0, :cond_0

    const/4 p0, -0x1

    :cond_0
    sput p0, Lcom/openiv/gtavloader/SkinPage;->category:I

    const-string p0, ""

    .line 147
    sput-object p0, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    .line 148
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 149
    invoke-static {p2, p1}, Lcom/openiv/gtavloader/SkinPage;->render(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic lambda$chip$14(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 367
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$item$10(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 219
    invoke-static {p1}, Lcom/openiv/gtavloader/SkinPage;->model(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Lcom/openiv/gtavloader/SkinPage;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/openiv/gtavloader/SkinPage;->apply(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$render$0(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 2

    const-string v0, "player_zero"

    const-string v1, "Michael De Santa"

    .line 46
    invoke-static {p0, v0, v1}, Lcom/openiv/gtavloader/SkinPage;->apply(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$render$1(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 2

    const-string v0, "player_one"

    const-string v1, "Franklin Clinton"

    .line 47
    invoke-static {p0, v0, v1}, Lcom/openiv/gtavloader/SkinPage;->apply(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$render$2(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 2

    const-string v0, "player_two"

    const-string v1, "Trevor Philips"

    .line 48
    invoke-static {p0, v0, v1}, Lcom/openiv/gtavloader/SkinPage;->apply(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$render$3(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 1

    const/4 v0, 0x1

    .line 52
    invoke-static {p0, p1, v0}, Lcom/openiv/gtavloader/SkinPage;->setOutfit(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method static synthetic lambda$render$4(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 1

    const/4 v0, 0x0

    .line 53
    invoke-static {p0, p1, v0}, Lcom/openiv/gtavloader/SkinPage;->setOutfit(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method static synthetic lambda$render$5(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    .line 54
    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->randomSkin(Lcom/openiv/gtavloader/NSMenuService;)V

    return-void
.end method

.method static synthetic lambda$searchRow$6(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 93
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    const-string p2, "enableInputFocus"

    const-class p3, Landroid/widget/EditText;

    invoke-static {p0, p2, p3, p1}, Lcom/openiv/gtavloader/SkinPage;->invoke(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$searchRow$7(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 97
    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->applyTyped(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$searchRow$8(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V
    .locals 0

    .line 114
    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->applyTyped(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    return-void
.end method

.method private static log(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 2

    .line 314
    :try_start_0
    const-class v0, Lcom/openiv/gtavloader/NSMenuService;

    const-string v1, "log"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 315
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 316
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 317
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method static model(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x3a

    .line 309
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static note(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method private static prefs(Lcom/openiv/gtavloader/NSMenuService;)Landroid/content/SharedPreferences;
    .locals 2

    const-string v0, "bhai_trainer"

    const/4 v1, 0x0

    .line 288
    invoke-virtual {p0, v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static randomOutfit(Lcom/openiv/gtavloader/NSMenuService;)Z
    .locals 2

    .line 284
    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->prefs(Lcom/openiv/gtavloader/NSMenuService;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "skin_random_outfit"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static randomSkin(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 8

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 234
    sget-object v1, Lcom/openiv/gtavloader/SkinData;->CATEGORIES:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    const-string v6, "ANIMALS"

    .line 235
    aget-object v7, v5, v3

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_2

    :cond_0
    const/4 v6, 0x1

    .line 236
    :goto_1
    array-length v7, v5

    if-ge v6, v7, :cond_1

    aget-object v7, v5, v6

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 238
    :cond_2
    sget-object v1, Lcom/openiv/gtavloader/SkinPage;->RNG:Ljava/util/Random;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 239
    invoke-static {v0}, Lcom/openiv/gtavloader/SkinPage;->model(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/openiv/gtavloader/SkinPage;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1, v0}, Lcom/openiv/gtavloader/SkinPage;->apply(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static recent(Lcom/openiv/gtavloader/NSMenuService;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/openiv/gtavloader/NSMenuService;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 277
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 278
    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->prefs(Lcom/openiv/gtavloader/NSMenuService;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "skin_recent"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\n"

    .line 279
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static recentSection(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 5

    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->recent(Lcom/openiv/gtavloader/NSMenuService;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "RECENTLY USED"

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/openiv/gtavloader/SkinPage;->item(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method private static remember(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 2

    .line 269
    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->recent(Lcom/openiv/gtavloader/NSMenuService;)Ljava/util/List;

    move-result-object v0

    .line 270
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 271
    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 272
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x5

    if-le p1, v1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 273
    :cond_0
    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->prefs(Lcom/openiv/gtavloader/NSMenuService;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "\n"

    invoke-static {p1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "skin_recent"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static render(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 10

    const-string v0, "MAIN CHARACTERS"

    :goto_0
    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x3

    new-array v1, v0, [Landroid/view/View;

    new-instance v2, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda0;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const-string v3, "MICHAEL"

    const/4 v4, -0x1

    invoke-static {p0, v3, v4, v2}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda1;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const-string v5, "FRANKLIN"

    invoke-static {p0, v5, v4, v2}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x1

    aput-object v2, v1, v5

    new-instance v2, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda2;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const-string v6, "TREVOR"

    invoke-static {p0, v6, v4, v2}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v6, 0x2

    aput-object v2, v1, v6

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->row(Lcom/openiv/gtavloader/NSMenuService;[Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->randomOutfit(Lcom/openiv/gtavloader/NSMenuService;)Z

    move-result v1

    const-string v2, "OUTFIT AFTER SWITCH"

    invoke-static {p0, v2}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-array v0, v0, [Landroid/view/View;

    if-eqz v1, :cond_0

    const-string v2, "RANDOM \u25cf"

    goto :goto_1

    :cond_0
    const-string v2, "RANDOM"

    :goto_1
    const v7, -0xa9b5

    if-eqz v1, :cond_1

    move v8, v7

    goto :goto_2

    :cond_1
    move v8, v4

    :goto_2
    new-instance v9, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda3;

    invoke-direct {v9, p0, p1}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda3;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v2, v8, v9}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v0, v3

    if-nez v1, :cond_2

    const-string v2, "DEFAULT \u25cf"

    goto :goto_3

    :cond_2
    const-string v2, "DEFAULT"

    :goto_3
    if-nez v1, :cond_3

    move v4, v7

    :cond_3
    new-instance v1, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda4;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v2, v4, v1}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v0, v5

    new-instance v1, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda5;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const-string v2, "RANDOM SKIN"

    const v3, -0xa11e01

    invoke-static {p0, v2, v3, v1}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->row(Lcom/openiv/gtavloader/NSMenuService;[Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->searchRow(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinListPage;->renderControls(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    const-string v1, "CATEGORIES"

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->categoryGrid(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->renderList(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->recentSection(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    return-void

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_4

    const-string v0, ""

    sput-object v0, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    const-string v0, "MAIN CHARACTERS"

    goto/32 :goto_0

    :cond_4
    const/4 v5, 0x1

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->searchRow(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinListPage;->renderControls(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v1, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->renderList(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    :cond_5
    return-void
.end method

.method private static renderList(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 11

    .line 162
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 163
    sget-object v0, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_5

    .line 166
    sget-object v0, Lcom/openiv/gtavloader/SkinData;->CATEGORIES:[[Ljava/lang/String;

    array-length v3, v0

    move v4, v1

    move v5, v4

    move v6, v5

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v7, v0, v4

    move v8, v2

    .line 167
    :goto_1
    array-length v9, v7

    if-ge v8, v9, :cond_1

    .line 168
    aget-object v9, v7, v8

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_0

    add-int/lit8 v5, v5, 0x1

    const/16 v9, 0x96

    if-ge v6, v9, :cond_0

    .line 171
    aget-object v9, v7, v8

    aget-object v10, v7, v1

    invoke-static {p0, v9, v10}, Lcom/openiv/gtavloader/SkinPage;->item(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    invoke-virtual {p1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-nez v5, :cond_3

    const-string v0, "No results. Tap APPLY to use the model name directly."

    goto :goto_3

    .line 178
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    if-le v5, v6, :cond_4

    const-string v2, "Showing "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " results, refine your search."

    goto :goto_2

    :cond_4
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " results"

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 177
    :goto_3
    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    return-void

    .line 181
    :cond_5
    sget v0, Lcom/openiv/gtavloader/SkinPage;->category:I

    if-gez v0, :cond_6

    const-string v0, "Pick a category above or type a name to search."

    .line 182
    invoke-static {p0, v0}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 185
    :cond_6
    sget-object v0, Lcom/openiv/gtavloader/SkinData;->CATEGORIES:[[Ljava/lang/String;

    sget v3, Lcom/openiv/gtavloader/SkinPage;->category:I

    aget-object v0, v0, v3

    .line 186
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, v0, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2022 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, v0

    sub-int/2addr v1, v2

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " SKINS"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1, v0}, Lcom/openiv/gtavloader/SkinPage;->chipGrid(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;[Ljava/lang/String;)V

    return-void
.end method

.method private static varargs row(Lcom/openiv/gtavloader/NSMenuService;[Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 8

    .line 346
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 347
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 348
    array-length v2, p1

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p1, v3

    .line 349
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40400000    # 3.0f

    .line 350
    invoke-static {p0, v6}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 351
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static searchRow(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)Landroid/view/View;
    .locals 8

    .line 72
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 73
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 74
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 75
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v3, "search name / model (franklin, a_c_chop...)"

    .line 76
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v3, -0x7f0b0901

    .line 77
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v3, -0x1

    .line 78
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 79
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v3, 0x1

    .line 80
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v3, 0x2

    .line 81
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setImeOptions(I)V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 82
    invoke-static {p0, v3}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v4

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {p0, v5}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v6

    invoke-static {p0, v3}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v3

    invoke-static {p0, v5}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v7

    invoke-virtual {v2, v4, v6, v3, v7}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 83
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x52000000

    .line 84
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 85
    invoke-static {p0, v5}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 86
    invoke-static {p0, v4}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v5

    const v6, 0x33ffffff

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 87
    invoke-static {v2}, Lcom/openiv/gtavloader/ui/NSRedStyle;->input(Landroid/view/View;)V

    .line 88
    sget-object v3, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 89
    sget-object v3, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 90
    sget-object v3, Lcom/openiv/gtavloader/SkinPage;->query:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSelection(I)V

    .line 92
    :cond_0
    new-instance v3, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0, v2}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda12;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 96
    new-instance v3, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v2}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda13;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 100
    new-instance v3, Lcom/openiv/gtavloader/SkinPage$1;

    invoke-direct {v3, p1, p0}, Lcom/openiv/gtavloader/SkinPage$1;-><init>(Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 113
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {p1, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance p1, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0, v2}, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda14;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    const-string v1, "APPLY"

    const v2, -0xa9b5

    invoke-static {p0, v1, v2, p1}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v1, 0x41100000    # 9.0f

    .line 115
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 116
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40400000    # 3.0f

    .line 117
    invoke-static {p0, v2}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 118
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 336
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 337
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x7f0b0901

    .line 338
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 339
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 340
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 341
    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private static setOutfit(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Z)V
    .locals 2

    .line 227
    invoke-static {p0}, Lcom/openiv/gtavloader/SkinPage;->prefs(Lcom/openiv/gtavloader/NSMenuService;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "skin_random_outfit"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 228
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 229
    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->render(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static title(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x3a

    .line 305
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static total()I
    .locals 5

    .line 300
    sget-object v0, Lcom/openiv/gtavloader/SkinData;->CATEGORIES:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v4, v0, v2

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v3
.end method
