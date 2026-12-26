.class public final Lcom/thegwchr/fuzzy/NSDialogStyle;
.super Ljava/lang/Object;


# direct methods
.method private static background(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->dp(Landroid/content/Context;F)I

    move-result v1

    const v2, -0xbebab6

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method public static builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "Theme.Material.Dialog.Alert"

    const-string v2, "style"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v1
.end method

.method private static button(Landroid/app/AlertDialog;II)V
    .locals 4

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Delete"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const p2, -0x107478

    :cond_0
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_1
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public static edit(Landroid/widget/EditText;)V
    .locals 4

    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, -0xd6d3d0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->background(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    const v1, -0x5f5b57

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0, v2, v2, v2, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    return-void
.end method

.method public static show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .locals 7

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_0

    const v3, -0xe6e4e2

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/NSDialogStyle;->background(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3f6147ae    # 0.88f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/high16 v4, 0x43be0000    # 380.0f

    invoke-static {v1, v4}, Lcom/thegwchr/fuzzy/NSDialogStyle;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, -0x2

    invoke-virtual {v2, v3, v4}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    const-string v2, "alertTitle"

    const/high16 v3, 0x41880000    # 17.0f

    const/4 v4, -0x1

    invoke-static {v0, v2, v3, v4}, Lcom/thegwchr/fuzzy/NSDialogStyle;->styleText(Landroid/app/AlertDialog;Ljava/lang/String;FI)V

    const-string v2, "message"

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x2e2b29

    invoke-static {v0, v2, v3, v4}, Lcom/thegwchr/fuzzy/NSDialogStyle;->styleText(Landroid/app/AlertDialog;Ljava/lang/String;FI)V

    const/4 v2, -0x1

    const v3, -0x8f2b60

    invoke-static {v0, v2, v3}, Lcom/thegwchr/fuzzy/NSDialogStyle;->button(Landroid/app/AlertDialog;II)V

    const/4 v2, -0x2

    const v3, -0x2e2b29

    invoke-static {v0, v2, v3}, Lcom/thegwchr/fuzzy/NSDialogStyle;->button(Landroid/app/AlertDialog;II)V

    const/4 v2, -0x3

    invoke-static {v0, v2, v3}, Lcom/thegwchr/fuzzy/NSDialogStyle;->button(Landroid/app/AlertDialog;II)V

    return-object v0
.end method

.method private static styleText(Landroid/app/AlertDialog;Ljava/lang/String;FI)V
    .locals 5

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-void
.end method
