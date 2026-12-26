.class public final Lcom/openiv/gtavloader/NSCustomToggle;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private active:Z

.field private off:Ljava/lang/String;

.field private on:Ljava/lang/String;

.field private service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method public constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSCustomToggle;->service:Lcom/openiv/gtavloader/NSMenuService;

    iput-object p2, p0, Lcom/openiv/gtavloader/NSCustomToggle;->on:Ljava/lang/String;

    iput-object p3, p0, Lcom/openiv/gtavloader/NSCustomToggle;->off:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSCustomToggle;->active:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSCustomToggle;->active:Z

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSCustomToggle;->on:Ljava/lang/String;

    const v2, -0xa9b5

    const v3, 0x3e99999a    # 0.3f

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/openiv/gtavloader/NSCustomToggle;->off:Ljava/lang/String;

    const/4 v2, -0x1

    const v3, 0x3de147ae    # 0.11f

    :goto_0
    iget-object v4, p0, Lcom/openiv/gtavloader/NSCustomToggle;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v4, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsRunCustomCommand(Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v4, v5, v2, v3}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v4

    invoke-static {p1, v2}, Lcom/openiv/gtavloader/ui/NSRedStyle;->chip(Landroid/widget/TextView;I)V

    return-void
.end method
