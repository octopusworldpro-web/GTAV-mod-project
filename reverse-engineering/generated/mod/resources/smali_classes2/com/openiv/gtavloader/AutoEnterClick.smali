.class final Lcom/openiv/gtavloader/AutoEnterClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static render(Landroid/widget/TextView;)V
    .locals 6

    const-string v0, "NS_VEH_AUTO_ENTER"

    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v2, "AUTO ENTER \u25cf"

    const v3, -0xa9b5

    const v5, 0x3e99999a    # 0.3f

    goto/16 :goto_0

    :cond_0
    const-string v2, "AUTO ENTER"

    const v3, -0x1

    const v5, 0x3de147ae    # 0.11f

    :goto_0
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xb0901

    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v4, 0x41200000    # 10.0f

    invoke-static {v2, v4, v3, v5}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v2

    invoke-static {p0, v3}, Lcom/openiv/gtavloader/ui/NSRedStyle;->chip(Landroid/widget/TextView;I)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "NS_VEH_AUTO_ENTER"

    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "0"

    :cond_0
    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    check-cast p1, Landroid/widget/TextView;

    invoke-static {p1}, Lcom/openiv/gtavloader/AutoEnterClick;->render(Landroid/widget/TextView;)V

    return-void
.end method
