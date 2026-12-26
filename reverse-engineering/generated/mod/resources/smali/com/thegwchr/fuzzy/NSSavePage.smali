.class public final Lcom/thegwchr/fuzzy/NSSavePage;
.super Ljava/lang/Object;


# direct methods
.method public static append(Ljava/util/List;Landroid/widget/LinearLayout;)V
    .locals 5

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-eqz v4, :cond_0

    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static install(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)[Lcom/thegwchr/fuzzy/GtaFrontend$Row;
    .locals 5

    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const-string v1, "Save Data"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/NSSaveBackup;->rows(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/NSRepairGame;->rows(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;)V

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    filled-new-array {p3, p4, v0}, [Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    move-result-object v0

    return-object v0
.end method

.method public static setup(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 9

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v3, p1}, Lcom/thegwchr/fuzzy/NSSavePage;->append(Ljava/util/List;Landroid/widget/LinearLayout;)V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const-string v7, "Back up or restore save data. Story and Sandbox are kept separate."

    invoke-static/range {v7 .. v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherActivity$36;

    move-object v1, p0

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/LauncherActivity$36;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Ljava/util/List;Ljava/util/Map;Landroid/widget/TextView;)V

    iput-object v0, v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->onSelect:Ljava/lang/Runnable;

    goto :goto_0

    :cond_0
    return-void
.end method
