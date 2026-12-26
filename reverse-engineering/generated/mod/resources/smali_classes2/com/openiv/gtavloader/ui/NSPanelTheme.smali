.class public final Lcom/openiv/gtavloader/ui/NSPanelTheme;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final button:Landroid/widget/ImageView;

.field private final panel:Landroid/view/View;

.field private final prefs:Landroid/content/SharedPreferences;

.field private solid:Z


# direct methods
.method private constructor <init>(Landroid/view/View;Landroid/widget/ImageView;Landroid/content/SharedPreferences;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->panel:Landroid/view/View;

    iput-object p2, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->button:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "solid"

    const/4 v1, 0x0

    invoke-interface {p3, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->solid:Z

    invoke-direct {p0}, Lcom/openiv/gtavloader/ui/NSPanelTheme;->update()V

    return-void
.end method

.method public static attach(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 5

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v1, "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"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    array-length v3, v1

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41e00000    # 28.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const-string v1, "ns_overlay_theme"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Lcom/openiv/gtavloader/ui/NSPanelTheme;

    invoke-direct {v2, p2, v0, v1}, Lcom/openiv/gtavloader/ui/NSPanelTheme;-><init>(Landroid/view/View;Landroid/widget/ImageView;Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private update()V
    .locals 3

    iget-object v0, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->panel:Landroid/view/View;

    iget-boolean v1, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->solid:Z

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/ui/NSRedStyle;->panelMode(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->button:Landroid/widget/ImageView;

    if-eqz v1, :cond_0

    const-string v2, "Solid theme. Tap for transparent theme."

    goto :goto_0

    :cond_0
    const-string v2, "Transparent theme. Tap for solid theme."

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-boolean v0, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->solid:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->solid:Z

    invoke-direct {p0}, Lcom/openiv/gtavloader/ui/NSPanelTheme;->update()V

    iget-object v1, p0, Lcom/openiv/gtavloader/ui/NSPanelTheme;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "solid"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
