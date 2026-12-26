.class Lcom/thegwchr/fuzzy/SocialOverlay$32;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->buildSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$face:Landroid/widget/TextView;

.field final synthetic val$nickname:Ljava/lang/String;

.field final synthetic val$presets:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->val$nickname:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->val$face:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->val$presets:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 6

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string p2, "colours"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_0
    const/4 p2, 0x0

    move p3, p2

    :goto_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p3, v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->val$nickname:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    const-string v1, "?"

    goto :goto_2

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->val$nickname:Ljava/lang/String;

    invoke-virtual {v1, p2, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    :goto_2
    const/16 v3, 0x14

    const/4 v4, -0x1

    invoke-static {v0, v1, v3, v4, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2600(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4100(Ljava/lang/String;)I

    move-result v4

    const v5, -0xeeeeef

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$32$1;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->val$face:Landroid/widget/TextView;

    invoke-direct {v1, p0, p3, v2}, Lcom/thegwchr/fuzzy/SocialOverlay$32$1;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay$32;ILandroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/16 v3, 0x30

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    move-result v2

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v4, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->val$presets:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method
