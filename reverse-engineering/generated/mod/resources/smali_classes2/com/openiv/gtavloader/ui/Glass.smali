.class public final Lcom/openiv/gtavloader/ui/Glass;
.super Ljava/lang/Object;
.source "Glass.java"


# static fields
.field public static final ACCENT:I = -0xa11e01

.field public static final ACTIVE:I = 0x4

.field public static final BAD:I = -0x48e7b

.field public static final BOLD:I = 0x2

.field public static final DANGER:I = 0x2

.field public static final MEDIUM:I = 0x1

.field public static final NEUTRAL:I = 0x0

.field public static final OK:I = -0xcb2c67

.field public static final PRIMARY:I = 0x1

.field public static final REGULAR:I = 0x0

.field public static final TEXT:I = -0xb0901

.field public static final TEXT_2:I = -0x470b0901

.field public static final TEXT_3:I = -0x7f0b0901

.field public static final WARN:I = -0x440dc

.field public static final WARNING:I = 0x3


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static applySystemBarPadding(Landroid/view/View;IIII)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;
    .param p1, "left"    # I
    .param p2, "top"    # I
    .param p3, "right"    # I
    .param p4, "bottom"    # I

    .line 212
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/View;->setPadding(IIII)V

    .line 213
    new-instance v0, Lcom/openiv/gtavloader/ui/Glass$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/openiv/gtavloader/ui/Glass$$ExternalSyntheticLambda1;-><init>(IIII)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 220
    invoke-virtual {p0}, Landroid/view/View;->requestApplyInsets()V

    .line 221
    return-void
.end method

.method public static button(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "label"    # Ljava/lang/CharSequence;
    .param p2, "kind"    # I
    .param p3, "click"    # Landroid/view/View$OnClickListener;

    .line 138
    const/high16 v0, 0x41700000    # 15.0f

    const v1, -0xb0901

    const/4 v2, 0x1

    invoke-static {p0, p1, v0, v1, v2}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v0

    .line 139
    .local v0, "b":Landroid/widget/TextView;
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 140
    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 141
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 142
    .local v1, "h":I
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 143
    .local v3, "v":I
    invoke-virtual {v0, v1, v3, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 144
    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, p2, v4}, Lcom/openiv/gtavloader/ui/Glass;->forKind(Landroid/content/Context;IF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 145
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 146
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 147
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    invoke-static {v0}, Lcom/openiv/gtavloader/ui/Glass;->pressFeedback(Landroid/view/View;)V

    .line 149
    return-object v0
.end method

.method public static caption(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .locals 4
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "value"    # Ljava/lang/CharSequence;

    .line 96
    if-nez p1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const v1, -0x7f0b0901

    const/4 v2, 0x1

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {p0, v0, v3, v1, v2}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v0

    .line 97
    .local v0, "t":Landroid/widget/TextView;
    const v1, 0x3df5c28f    # 0.12f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 98
    return-object v0
.end method

.method public static card(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 3
    .param p0, "c"    # Landroid/content/Context;

    .line 103
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    .local v0, "card":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 106
    .local v1, "pad":I
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 107
    invoke-static {p0}, Lcom/openiv/gtavloader/ui/Glass;->cardBackground(Landroid/content/Context;)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    return-object v0
.end method

.method public static cardBackground(Landroid/content/Context;)Lcom/openiv/gtavloader/ui/GlassDrawable;
    .locals 3
    .param p0, "c"    # Landroid/content/Context;

    .line 51
    const/4 v0, -0x1

    const v1, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {p0, v2, v0, v1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    return-object v0
.end method

.method public static chip(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "label"    # Ljava/lang/CharSequence;
    .param p2, "kind"    # I
    .param p3, "click"    # Landroid/view/View$OnClickListener;

    .line 154
    const/high16 v0, 0x41400000    # 12.0f

    const v1, -0xb0901

    const/4 v2, 0x1

    invoke-static {p0, p1, v0, v1, v2}, Lcom/openiv/gtavloader/ui/Glass;->text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;

    move-result-object v1

    .line 155
    .local v1, "b":Landroid/widget/TextView;
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 156
    const/high16 v3, 0x42100000    # 36.0f

    invoke-static {p0, v3}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 157
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 158
    .local v3, "h":I
    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {p0, v4}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 159
    .local v4, "v":I
    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 160
    invoke-static {p0, p2, v0}, Lcom/openiv/gtavloader/ui/Glass;->forKind(Landroid/content/Context;IF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 162
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 163
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 164
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 165
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    invoke-static {v1}, Lcom/openiv/gtavloader/ui/Glass;->pressFeedback(Landroid/view/View;)V

    .line 167
    return-object v1
.end method

.method public static dot(Landroid/content/Context;I)Landroid/view/View;
    .locals 4
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "color"    # I

    .line 119
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 120
    .local v0, "v":Landroid/view/View;
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 121
    .local v1, "d":Landroid/graphics/drawable/GradientDrawable;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 122
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 123
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 124
    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p0, v2}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 125
    .local v2, "size":I
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    return-object v0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 1
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "v"    # F

    .line 43
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public static enableEdgeToEdge(Landroid/app/Activity;)V
    .locals 4
    .param p0, "a"    # Landroid/app/Activity;

    .line 193
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 194
    .local v0, "w":Landroid/view/Window;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 195
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 196
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    .line 197
    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    goto :goto_0

    .line 199
    :cond_0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x700

    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 203
    :goto_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_1

    .line 204
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 205
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 207
    :cond_1
    return-void
.end method

.method private static forKind(Landroid/content/Context;IF)Lcom/openiv/gtavloader/ui/GlassDrawable;
    .locals 2
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "kind"    # I
    .param p2, "radiusDp"    # F

    .line 59
    const v0, -0xc4c5

    packed-switch p1, :pswitch_data_0

    .line 69
    const/4 v0, -0x1

    const v1, 0x3de147ae    # 0.11f

    invoke-static {p0, p2, v0, v1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    return-object v0

    .line 67
    :pswitch_0
    const v1, 0x3e99999a    # 0.3f

    invoke-static {p0, p2, v0, v1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    return-object v0

    .line 65
    :pswitch_1
    const v0, -0x440dc

    const v1, 0x3e75c28f    # 0.24f

    invoke-static {p0, p2, v0, v1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    return-object v0

    .line 63
    :pswitch_2
    const v0, -0x48e7b

    const v1, 0x3e851eb8    # 0.26f

    invoke-static {p0, p2, v0, v1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    return-object v0

    .line 61
    :pswitch_3
    const v1, 0x3eb851ec    # 0.36f

    invoke-static {p0, p2, v0, v1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static insetBackground(Landroid/content/Context;)Lcom/openiv/gtavloader/ui/GlassDrawable;
    .locals 3
    .param p0, "c"    # Landroid/content/Context;

    .line 55
    const/high16 v0, -0x1000000

    const v1, 0x3ea3d70a    # 0.32f

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2, v0, v1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$applySystemBarPadding$1(IIIILandroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4
    .param p0, "left"    # I
    .param p1, "top"    # I
    .param p2, "right"    # I
    .param p3, "bottom"    # I
    .param p4, "view"    # Landroid/view/View;
    .param p5, "insets"    # Landroid/view/WindowInsets;

    .line 214
    invoke-virtual {p5}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    add-int/2addr v0, p0

    .line 215
    invoke-virtual {p5}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    add-int/2addr v1, p1

    .line 216
    invoke-virtual {p5}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    add-int/2addr v2, p2

    .line 217
    invoke-virtual {p5}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    add-int/2addr v3, p3

    .line 214
    invoke-virtual {p4, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 218
    return-object p5
.end method

.method static synthetic lambda$pressFeedback$0(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3
    .param p0, "view"    # Landroid/view/View;
    .param p1, "e"    # Landroid/view/MotionEvent;

    .line 176
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 182
    :pswitch_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x8c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 183
    goto :goto_0

    .line 178
    :pswitch_2
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f7851ec    # 0.97f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x5a

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 179
    nop

    .line 187
    :goto_0
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static pressFeedback(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 175
    new-instance v0, Lcom/openiv/gtavloader/ui/Glass$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/openiv/gtavloader/ui/Glass$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 189
    return-void
.end method

.method public static setDotColor(Landroid/view/View;I)V
    .locals 1
    .param p0, "dot"    # Landroid/view/View;
    .param p1, "color"    # I

    .line 130
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 133
    :cond_0
    return-void
.end method

.method public static setKind(Landroid/widget/TextView;IF)V
    .locals 1
    .param p0, "button"    # Landroid/widget/TextView;
    .param p1, "kind"    # I
    .param p2, "radiusDp"    # F

    .line 171
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/openiv/gtavloader/ui/Glass;->forKind(Landroid/content/Context;IF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    return-void
.end method

.method public static stack(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "topMarginDp"    # I

    .line 112
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 114
    .local v0, "lp":Landroid/widget/LinearLayout$LayoutParams;
    int-to-float v1, p1

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 115
    return-object v0
.end method

.method public static surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;
    .locals 4
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "radiusDp"    # F
    .param p2, "tint"    # I
    .param p3, "strength"    # F

    .line 47
    new-instance v0, Lcom/openiv/gtavloader/ui/GlassDrawable;

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Lcom/openiv/gtavloader/ui/Glass;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2, p2, p3}, Lcom/openiv/gtavloader/ui/GlassDrawable;-><init>(FFIF)V

    return-object v0
.end method

.method public static text(Landroid/content/Context;Ljava/lang/CharSequence;FII)Landroid/widget/TextView;
    .locals 3
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "value"    # Ljava/lang/CharSequence;
    .param p2, "sp"    # F
    .param p3, "color"    # I
    .param p4, "weight"    # I

    .line 75
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 76
    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 78
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 79
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 80
    const-string v2, "sans-serif"

    packed-switch p4, :pswitch_data_0

    .line 88
    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_0

    .line 82
    :pswitch_0
    const/4 v1, 0x1

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 83
    goto :goto_0

    .line 85
    :pswitch_1
    const-string v2, "sans-serif-medium"

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 86
    nop

    .line 91
    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
