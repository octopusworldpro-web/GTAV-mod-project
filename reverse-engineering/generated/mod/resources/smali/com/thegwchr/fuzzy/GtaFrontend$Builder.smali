.class final Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GtaFrontend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# static fields
.field private static final GLYPHS:[Ljava/lang/String;

.field private static final WHICH:[I


# instance fields
.field private final activity:Landroid/app/Activity;

.field private itemListener:Landroid/content/DialogInterface$OnClickListener;

.field private items:[Ljava/lang/String;

.field private final labels:[Ljava/lang/String;

.field private final listeners:[Landroid/content/DialogInterface$OnClickListener;

.field private message:Ljava/lang/CharSequence;

.field private final title:Ljava/lang/CharSequence;

.field private view:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, -0x2

    const/4 v1, -0x3

    const/4 v2, -0x1

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->WHICH:[I

    const-string v0, "B"

    const-string v1, "X"

    const-string v2, "A"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->GLYPHS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Ljava/lang/CharSequence;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->labels:[Ljava/lang/String;

    new-array v0, v0, [Landroid/content/DialogInterface$OnClickListener;

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->listeners:[Landroid/content/DialogInterface$OnClickListener;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->title:Ljava/lang/CharSequence;

    return-void
.end method

.method static synthetic access$100(Lcom/thegwchr/fuzzy/GtaFrontend$Builder;)Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->itemListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/thegwchr/fuzzy/GtaFrontend$Builder;)[Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->listeners:[Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method static synthetic access$300()[I
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->WHICH:[I

    return-object v0
.end method

.method private styleForm(Landroid/view/View;)V
    .locals 5

    instance-of v0, p1, Landroid/widget/EditText;

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    check-cast p1, Landroid/widget/EditText;

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0xf5f5f6

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    const v3, -0x7f000001

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const v0, -0x656566

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setHintTextColor(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v4, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v4, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_3

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    return-void

    :cond_0
    instance-of v0, p1, Landroid/widget/CompoundButton;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    check-cast p1, Landroid/widget/CompoundButton;

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_1
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void

    :cond_2
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->styleForm(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->items:[Ljava/lang/String;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->itemListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->message:Ljava/lang/CharSequence;

    return-object p0
.end method

.method setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->labels:[Ljava/lang/String;

    const/4 v1, 0x1

    aput-object p1, v0, v1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->listeners:[Landroid/content/DialogInterface$OnClickListener;

    aput-object p2, p1, v1

    return-object p0
.end method

.method setNeutralButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->labels:[Ljava/lang/String;

    const/4 v1, 0x2

    aput-object p1, v0, v1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->listeners:[Landroid/content/DialogInterface$OnClickListener;

    aput-object p2, p1, v1

    return-object p0
.end method

.method setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->labels:[Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->listeners:[Landroid/content/DialogInterface$OnClickListener;

    aput-object p2, p1, v1

    return-object p0
.end method

.method setView(Landroid/view/View;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->view:Landroid/view/View;

    return-object p0
.end method

.method show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;
    .locals 17

    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v4, 0x42000000    # 32.0f

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v7, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v7, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v1, v3, v5, v4, v6}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/widget/ScrollView;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    iget-object v6, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->title:Ljava/lang/CharSequence;

    if-nez v6, :cond_0

    const-string v6, ""

    :cond_0
    const/high16 v7, 0x42200000    # 40.0f

    const v8, -0xf37b0

    invoke-static {v5, v6, v7, v8, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v7, 0x11

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/view/View;

    iget-object v8, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-direct {v5, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v8, -0x7f000001

    invoke-virtual {v5, v8}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v10, 0x44020000    # 520.0f

    invoke-static {v9, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v9

    iget-object v11, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v11, v12}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v8, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v9, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v9, v11}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v9, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v9, v13}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v4, v5, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->message:Ljava/lang/CharSequence;

    const/4 v8, -0x1

    if-eqz v5, :cond_1

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_1

    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    iget-object v9, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->message:Ljava/lang/CharSequence;

    const/high16 v13, 0x41880000    # 17.0f

    invoke-static {v5, v9, v13, v8, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v9, 0x0

    const v13, 0x3f99999a    # 1.2f

    invoke-virtual {v5, v9, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-object v9, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v13, 0x441b0000    # 620.0f

    invoke-static {v9, v13}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v9, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v9, v11}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v5, v6, v6, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_1
    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->view:Landroid/view/View;

    const/4 v9, -0x2

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup;

    if-eqz v5, :cond_2

    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->view:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    iget-object v13, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->view:Landroid/view/View;

    invoke-virtual {v5, v13}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->view:Landroid/view/View;

    invoke-direct {v0, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->styleForm(Landroid/view/View;)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->view:Landroid/view/View;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v14, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v14, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v13, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    new-array v5, v2, [Landroid/app/Dialog;

    iget-object v13, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->items:[Ljava/lang/String;

    if-eqz v13, :cond_5

    array-length v13, v13

    new-array v13, v13, [Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    move v14, v6

    :goto_0
    iget-object v15, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->items:[Ljava/lang/String;

    array-length v15, v15

    if-ge v14, v15, :cond_4

    new-instance v15, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    move/from16 v16, v2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    iget-object v11, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->items:[Ljava/lang/String;

    aget-object v11, v11, v14

    invoke-direct {v15, v2, v11}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    aput-object v15, v13, v14

    new-instance v2, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$1;

    invoke-direct {v2, v0, v5, v14}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$1;-><init>(Lcom/thegwchr/fuzzy/GtaFrontend$Builder;[Landroid/app/Dialog;I)V

    invoke-virtual {v15, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v11, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v2, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v11, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v11, v15}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    aget-object v11, v13, v14

    invoke-virtual {v4, v11, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v14, v14, 0x1

    move/from16 v2, v16

    const/high16 v11, 0x41400000    # 12.0f

    goto :goto_0

    :cond_4
    move/from16 v16, v2

    invoke-static {v13}, Lcom/thegwchr/fuzzy/GtaFrontend;->selectable([Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    goto :goto_1

    :cond_5
    move/from16 v16, v2

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v9, v9, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->pillBar(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    move v4, v6

    :goto_2
    const/4 v7, 0x3

    if-ge v4, v7, :cond_7

    iget-object v7, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->labels:[Ljava/lang/String;

    aget-object v7, v7, v4

    if-nez v7, :cond_6

    goto :goto_3

    :cond_6
    iget-object v10, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    sget-object v11, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->GLYPHS:[Ljava/lang/String;

    aget-object v11, v11, v4

    const/4 v12, 0x0

    invoke-static {v10, v11, v7, v12}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v7

    new-instance v10, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;

    invoke-direct {v10, v0, v5, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;-><init>(Lcom/thegwchr/fuzzy/GtaFrontend$Builder;[Landroid/app/Dialog;I)V

    invoke-virtual {v7, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v10, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->WHICH:[I

    aget v10, v10, v4

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v3, v10, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v7}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_7
    iget-object v4, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->labels:[Ljava/lang/String;

    aget-object v4, v4, v16

    if-nez v4, :cond_8

    iget-object v4, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->items:[Ljava/lang/String;

    if-eqz v4, :cond_8

    iget-object v4, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$3;

    invoke-direct {v10, v0, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$3;-><init>(Lcom/thegwchr/fuzzy/GtaFrontend$Builder;[Landroid/app/Dialog;)V

    const-string v11, "B"

    invoke-static {v4, v11, v7, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    :cond_8
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v7, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->activity:Landroid/app/Activity;

    const/high16 v2, -0x1a000000

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->screen(Landroid/app/Activity;Landroid/view/View;I)Landroid/app/Dialog;

    move-result-object v0

    aput-object v0, v5, v6

    new-instance v1, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;-><init>(Landroid/app/Dialog;)V

    iget-object v0, v1, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;->buttons:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    aget-object v0, v5, v6

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-object v1
.end method
