.class final Lcom/thegwchr/fuzzy/NSDriverCatalog;
.super Ljava/lang/Object;


# direct methods
.method static allowed(II)Z
    .locals 2

    if-lez p0, :cond_2

    const/4 v0, 0x7

    if-lt p1, v0, :cond_0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method static asset(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x0

    if-ne p0, v0, :cond_0

    const-string v0, "Turnip_v26.0.0_R4.zip"

    return-object v0

    :cond_0
    const/16 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string v0, "Turnip_v26.0.0_R4_Gmem.zip"

    return-object v0

    :cond_1
    const/16 v0, 0x2

    if-ne p0, v0, :cond_2

    const-string v0, "Turnip_v26.0.0_R4_Sysmem.zip"

    return-object v0

    :cond_2
    const/16 v0, 0x3

    if-ne p0, v0, :cond_3

    const-string v0, "Turnip_v25.3.0_R9.zip"

    return-object v0

    :cond_3
    const/16 v0, 0x4

    if-ne p0, v0, :cond_4

    const-string v0, "Turnip_v25.3.0_R5_Auto.zip"

    return-object v0

    :cond_4
    const/16 v0, 0x5

    if-ne p0, v0, :cond_5

    const-string v0, "Turnip_v25.3.0_R4_Gmem.zip"

    return-object v0

    :cond_5
    const/16 v0, 0x6

    if-ne p0, v0, :cond_6

    const-string v0, "turnip_v24.3.0_R9v2.zip"

    return-object v0

    :cond_6
    const/16 v0, 0x7

    if-ne p0, v0, :cond_7

    const-string v0, "Qualcomm_837_adpkg.zip"

    return-object v0

    :cond_7
    const/16 v0, 0x8

    if-ne p0, v0, :cond_8

    const-string v0, "Qualcomm_840_adpkg.zip"

    return-object v0

    :cond_8
    const-string v0, ""

    return-object v0
.end method

.method static choose(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V
    .locals 3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "vulkanDriver"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method static ensure(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->folder(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/VulkanDrivers;->nsHasPack(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/NSAutoGpu;->download(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static folder(I)Ljava/lang/String;
    .locals 2

    const-string v0, "ns_catalog_"

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static group(Ljava/lang/String;)I
    .locals 2

    if-eqz p0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    const-string v0, "(?i).*Adreno[^0-9]*(618|619|620|630|640|642|643|650|660)([^0-9].*|$)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const-string v0, "(?i).*Adreno[^0-9]*(710|720)([^0-9].*|$)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    return v0

    :cond_1
    const-string v0, "(?i).*Adreno[^0-9]*(730|732|735|740|750)([^0-9].*|$)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method static name(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x0

    if-ne p0, v0, :cond_0

    const-string v0, "Turnip 26.0 R4"

    return-object v0

    :cond_0
    const/16 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string v0, "Turnip 26.0 R4 GMEM"

    return-object v0

    :cond_1
    const/16 v0, 0x2

    if-ne p0, v0, :cond_2

    const-string v0, "Turnip 26.0 R4 SYSMEM"

    return-object v0

    :cond_2
    const/16 v0, 0x3

    if-ne p0, v0, :cond_3

    const-string v0, "Turnip 25.3 R9"

    return-object v0

    :cond_3
    const/16 v0, 0x4

    if-ne p0, v0, :cond_4

    const-string v0, "Turnip 25.3 R5"

    return-object v0

    :cond_4
    const/16 v0, 0x5

    if-ne p0, v0, :cond_5

    const-string v0, "Turnip 25.3 R4 GMEM"

    return-object v0

    :cond_5
    const/16 v0, 0x6

    if-ne p0, v0, :cond_6

    const-string v0, "Turnip 24.3 R9v2 (Legacy)"

    return-object v0

    :cond_6
    const/16 v0, 0x7

    if-ne p0, v0, :cond_7

    const-string v0, "Qualcomm 837 (A7xx experimental)"

    return-object v0

    :cond_7
    const/16 v0, 0x8

    if-ne p0, v0, :cond_8

    const-string v0, "Qualcomm 840 (A7xx experimental)"

    return-object v0

    :cond_8
    const-string v0, ""

    return-object v0
.end method

.method static recommend(Ljava/lang/String;)I
    .locals 2

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->group(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method static show(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V
    .locals 11

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->group(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "System Driver (Default)"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, -0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x9

    if-ge v3, v4, :cond_2

    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->allowed(II)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->name(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  /  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->size(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->folder(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/thegwchr/fuzzy/VulkanDrivers;->nsHasPack(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "  [Installed]"

    goto :goto_1

    :cond_0
    const-string v5, "  [Download]"

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "GPU DRIVER CATALOG - "

    if-nez p1, :cond_3

    const-string p1, "Unknown GPU"

    :cond_3
    invoke-virtual {v4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, " / Vulkan "

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/VulkanDrivers;->systemVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/CharSequence;

    invoke-interface {v1, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/CharSequence;

    new-instance v5, Lcom/thegwchr/fuzzy/NSCatalogSelect;

    invoke-direct {v5, p0, v2}, Lcom/thegwchr/fuzzy/NSCatalogSelect;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v4, "Back"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static size(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x0

    if-ne p0, v0, :cond_0

    const-string v0, "3.44 MB"

    return-object v0

    :cond_0
    const/16 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string v0, "3.44 MB"

    return-object v0

    :cond_1
    const/16 v0, 0x2

    if-ne p0, v0, :cond_2

    const-string v0, "3.44 MB"

    return-object v0

    :cond_2
    const/16 v0, 0x3

    if-ne p0, v0, :cond_3

    const-string v0, "2.62 MB"

    return-object v0

    :cond_3
    const/16 v0, 0x4

    if-ne p0, v0, :cond_4

    const-string v0, "2.53 MB"

    return-object v0

    :cond_4
    const/16 v0, 0x5

    if-ne p0, v0, :cond_5

    const-string v0, "2.53 MB"

    return-object v0

    :cond_5
    const/16 v0, 0x6

    if-ne p0, v0, :cond_6

    const-string v0, "Legacy ZIP"

    return-object v0

    :cond_6
    const/16 v0, 0x7

    if-ne p0, v0, :cond_7

    const-string v0, "12.72 MB"

    return-object v0

    :cond_7
    const/16 v0, 0x8

    if-ne p0, v0, :cond_8

    const-string v0, "ZIP"

    return-object v0

    :cond_8
    const-string v0, ""

    return-object v0
.end method

.method static tag(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x0

    if-ne p0, v0, :cond_0

    const-string v0, "v26.0.0-rc04"

    return-object v0

    :cond_0
    const/16 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string v0, "v26.0.0-rc04"

    return-object v0

    :cond_1
    const/16 v0, 0x2

    if-ne p0, v0, :cond_2

    const-string v0, "v26.0.0-rc04"

    return-object v0

    :cond_2
    const/16 v0, 0x3

    if-ne p0, v0, :cond_3

    const-string v0, "v25.3.0-rc.09"

    return-object v0

    :cond_3
    const/16 v0, 0x4

    if-ne p0, v0, :cond_4

    const-string v0, "v25.3.0-rc.05"

    return-object v0

    :cond_4
    const/16 v0, 0x5

    if-ne p0, v0, :cond_5

    const-string v0, "v25.3.0-rc.04"

    return-object v0

    :cond_5
    const/16 v0, 0x6

    if-ne p0, v0, :cond_6

    const-string v0, "v24.3.0_r9"

    return-object v0

    :cond_6
    const/16 v0, 0x7

    if-ne p0, v0, :cond_7

    const-string v0, "v837"

    return-object v0

    :cond_7
    const/16 v0, 0x8

    if-ne p0, v0, :cond_8

    const-string v0, "v840"

    return-object v0

    :cond_8
    const-string v0, ""

    return-object v0
.end method
