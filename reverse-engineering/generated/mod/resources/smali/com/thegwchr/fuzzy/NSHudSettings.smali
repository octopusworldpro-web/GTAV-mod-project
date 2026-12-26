.class public final Lcom/thegwchr/fuzzy/NSHudSettings;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private id:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/thegwchr/fuzzy/NSHudSettings;->id:I

    return-void
.end method

.method public static add(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v1, "SPEEDOMETER"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSHudSettings;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v2, "DESIGN"

    sget-boolean v3, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v3, :cond_0

    const-string v2, "DESAIN"

    :cond_0
    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v3, p0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;->get(Landroid/content/SharedPreferences;I)I

    move-result v2

    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/NSHudSettings;->label(II)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/thegwchr/fuzzy/NSHudSettings;

    invoke-direct {v2, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;-><init>(I)V

    invoke-virtual {v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "SPEED UNIT"

    sget-boolean v3, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v3, :cond_1

    const-string v2, "SATUAN KECEPATAN"

    :cond_1
    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v3, p0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 v4, 0x1

    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;->get(Landroid/content/SharedPreferences;I)I

    move-result v2

    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/NSHudSettings;->label(II)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/thegwchr/fuzzy/NSHudSettings;

    invoke-direct {v2, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;-><init>(I)V

    invoke-virtual {v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "SIZE"

    sget-boolean v3, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v3, :cond_2

    const-string v2, "UKURAN"

    :cond_2
    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v3, p0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 v4, 0x2

    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;->get(Landroid/content/SharedPreferences;I)I

    move-result v2

    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/NSHudSettings;->label(II)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/thegwchr/fuzzy/NSHudSettings;

    invoke-direct {v2, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;-><init>(I)V

    invoke-virtual {v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "OPACITY"

    sget-boolean v3, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v3, :cond_3

    const-string v2, "OPASITAS"

    :cond_3
    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v3, p0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 v4, 0x3

    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;->get(Landroid/content/SharedPreferences;I)I

    move-result v2

    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/NSHudSettings;->label(II)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/thegwchr/fuzzy/NSHudSettings;

    invoke-direct {v2, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;-><init>(I)V

    invoke-virtual {v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "GEAR INDICATOR"

    sget-boolean v3, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v3, :cond_4

    const-string v2, "INDIKATOR GIGI"

    :cond_4
    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v3, p0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 v4, 0x4

    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;->get(Landroid/content/SharedPreferences;I)I

    move-result v2

    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/NSHudSettings;->label(II)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/thegwchr/fuzzy/NSHudSettings;

    invoke-direct {v2, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;-><init>(I)V

    invoke-virtual {v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "RPM INDICATOR"

    sget-boolean v3, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v3, :cond_5

    const-string v2, "INDIKATOR RPM"

    :cond_5
    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v3, p0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 v4, 0x5

    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;->get(Landroid/content/SharedPreferences;I)I

    move-result v2

    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/NSHudSettings;->label(II)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/thegwchr/fuzzy/NSHudSettings;

    invoke-direct {v2, v4}, Lcom/thegwchr/fuzzy/NSHudSettings;-><init>(I)V

    invoke-virtual {v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    return-void
.end method

.method private static get(Landroid/content/SharedPreferences;I)I
    .locals 2

    const/4 v0, 0x0

    if-ne p1, v0, :cond_0

    const-string v0, "speedo_classic_blue_v30r3"

    const v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const-string v0, "ns_mph"

    const v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/16 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    const-string v0, "ns_size"

    const v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    const-string v0, "ns_opacity"

    const v1, 0x64

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    const-string v0, "ns_gear"

    const v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/16 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    const-string v0, "ns_rpm"

    const v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/16 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method private static label(II)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-ne p0, v0, :cond_5

    const/16 v0, 0x0

    if-ne p1, v0, :cond_0

    const-string v0, "< ORIGINAL / CLASSIC >"

    return-object v0

    :cond_0
    const/16 v0, 0x1

    if-ne p1, v0, :cond_1

    const-string v0, "< ORIGINAL / SPORT >"

    return-object v0

    :cond_1
    const/16 v0, 0x2

    if-ne p1, v0, :cond_2

    const-string v0, "< ORIGINAL / RACING >"

    return-object v0

    :cond_2
    const/16 v0, 0x3

    if-ne p1, v0, :cond_3

    const-string v0, "< DIGITAL / MINIMAL >"

    return-object v0

    :cond_3
    const/16 v0, 0x4

    if-ne p1, v0, :cond_4

    const-string v0, "< DIGITAL / SPORT >"

    return-object v0

    :cond_4
    const/16 v0, 0x5

    if-ne p1, v0, :cond_5

    const-string v0, "< DIGITAL / RACING >"

    return-object v0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_7

    const/16 v0, 0x0

    if-ne p1, v0, :cond_6

    const-string v0, "< KM/H >"

    return-object v0

    :cond_6
    const/16 v0, 0x1

    if-ne p1, v0, :cond_7

    const-string v0, "< MPH >"

    return-object v0

    :cond_7
    const/4 v0, 0x2

    if-ne p0, v0, :cond_d

    const/16 v0, 0x0

    if-ne p1, v0, :cond_9

    const-string v0, "< SMALL >"

    sget-boolean v1, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v1, :cond_8

    const-string v0, "< KECIL >"

    :cond_8
    return-object v0

    :cond_9
    const/16 v0, 0x1

    if-ne p1, v0, :cond_b

    const-string v0, "< MEDIUM >"

    sget-boolean v1, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v1, :cond_a

    const-string v0, "< SEDANG >"

    :cond_a
    return-object v0

    :cond_b
    const/16 v0, 0x2

    if-ne p1, v0, :cond_d

    const-string v0, "< LARGE >"

    sget-boolean v1, Lcom/thegwchr/fuzzy/NSLauncherID;->indonesian:Z

    if-eqz v1, :cond_c

    const-string v0, "< BESAR >"

    :cond_c
    return-object v0

    :cond_d
    const/4 v0, 0x3

    if-ne p0, v0, :cond_18

    const/16 v0, 0x0

    if-ne p1, v0, :cond_e

    const-string v0, "< 0% >"

    return-object v0

    :cond_e
    const/16 v0, 0x1

    if-ne p1, v0, :cond_f

    const-string v0, "< 10% >"

    return-object v0

    :cond_f
    const/16 v0, 0x2

    if-ne p1, v0, :cond_10

    const-string v0, "< 20% >"

    return-object v0

    :cond_10
    const/16 v0, 0x3

    if-ne p1, v0, :cond_11

    const-string v0, "< 30% >"

    return-object v0

    :cond_11
    const/16 v0, 0x4

    if-ne p1, v0, :cond_12

    const-string v0, "< 40% >"

    return-object v0

    :cond_12
    const/16 v0, 0x5

    if-ne p1, v0, :cond_13

    const-string v0, "< 50% >"

    return-object v0

    :cond_13
    const/16 v0, 0x6

    if-ne p1, v0, :cond_14

    const-string v0, "< 60% >"

    return-object v0

    :cond_14
    const/16 v0, 0x7

    if-ne p1, v0, :cond_15

    const-string v0, "< 70% >"

    return-object v0

    :cond_15
    const/16 v0, 0x8

    if-ne p1, v0, :cond_16

    const-string v0, "< 80% >"

    return-object v0

    :cond_16
    const/16 v0, 0x9

    if-ne p1, v0, :cond_17

    const-string v0, "< 90% >"

    return-object v0

    :cond_17
    const/16 v0, 0xa

    if-ne p1, v0, :cond_18

    const-string v0, "< 100% >"

    return-object v0

    :cond_18
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1a

    const/16 v0, 0x0

    if-ne p1, v0, :cond_19

    const-string v0, "< OFF >"

    return-object v0

    :cond_19
    const/16 v0, 0x1

    if-ne p1, v0, :cond_1a

    const-string v0, "< ON >"

    return-object v0

    :cond_1a
    const/4 v0, 0x5

    if-ne p0, v0, :cond_1c

    const/16 v0, 0x0

    if-ne p1, v0, :cond_1b

    const-string v0, "< OFF >"

    return-object v0

    :cond_1b
    const/16 v0, 0x1

    if-ne p1, v0, :cond_1c

    const-string v0, "< ON >"

    return-object v0

    :cond_1c
    const-string v0, "-"

    return-object v0
.end method

.method private static pref(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    const-string v0, "ns_speed_hud"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSHudSettings;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    iget v2, p0, Lcom/thegwchr/fuzzy/NSHudSettings;->id:I

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSHudSettings;->get(Landroid/content/SharedPreferences;I)I

    move-result v3

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    const/4 v5, 0x0

    if-ne v2, v5, :cond_0

    const-string v5, "speedo_classic_blue_v30r3"

    rem-int/lit8 v3, v3, 0x6

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_0
    const/4 v5, 0x1

    if-ne v2, v5, :cond_1

    const-string v5, "ns_mph"

    rem-int/lit8 v3, v3, 0x2

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_1
    const/4 v5, 0x2

    if-ne v2, v5, :cond_2

    const-string v5, "ns_size"

    rem-int/lit8 v3, v3, 0x3

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_2
    const/4 v5, 0x3

    if-ne v2, v5, :cond_3

    const-string v5, "ns_opacity"

    rem-int/lit8 v3, v3, 0xb

    mul-int/lit8 v3, v3, 0xa

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_3
    const/4 v5, 0x4

    if-ne v2, v5, :cond_4

    const-string v5, "ns_gear"

    rem-int/lit8 v3, v3, 0x2

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_4
    const/4 v5, 0x5

    if-ne v2, v5, :cond_5

    const-string v5, "ns_rpm"

    rem-int/lit8 v3, v3, 0x2

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_5
    :goto_0
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSHudSettings;->get(Landroid/content/SharedPreferences;I)I

    move-result v3

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/NSHudSettings;->label(II)Ljava/lang/String;

    move-result-object v3

    check-cast p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
