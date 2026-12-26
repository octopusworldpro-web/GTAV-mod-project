.class public final Lcom/thegwchr/fuzzy/NSRepairGame;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final host:Lcom/thegwchr/fuzzy/LauncherActivity;

.field private final sandbox:Z


# direct methods
.method private constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSRepairGame;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/NSRepairGame;->sandbox:Z

    return-void
.end method

.method public static rows(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;)V
    .locals 5

    const-string v0, "REPAIR GAME"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_0

    const-string v1, "Repair Story"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_0
    const-string v1, "Repair Sandbox"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    new-instance v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v2, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSRepairGame;

    invoke-direct {v3, p0, v0}, Lcom/thegwchr/fuzzy/NSRepairGame;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v1, -0x2

    invoke-direct {v3, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSRepairGame;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/NSRepairGame;->sandbox:Z

    :try_start_0
    invoke-static {v0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcom/thegwchr/fuzzy/NSRepairTools;->backup(Landroid/content/Context;Ljava/io/File;Z)V

    if-nez v1, :cond_0

    invoke-static {v0, v2, v1}, Lcom/thegwchr/fuzzy/LaunchProfiles;->prepare(Landroid/app/Activity;Ljava/io/File;Z)Z

    move-result v3

    if-eqz v3, :cond_6

    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "ns_gameconfig.xml"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz v1, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v4, Ljava/io/IOException;

    const-string v5, "Could not remove gameconfig override"

    invoke-static/range {v5 .. v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_1
    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string v5, "savedata/test/ori_gameconfig.xml"

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {v4, v3}, Lcom/thegwchr/fuzzy/LaunchProfiles;->install(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_2
    const-string v3, "launcher"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "ns_ped_density"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v4, "ns_vehicle_density"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    if-eqz v1, :cond_3

    const-string v4, "ns_gameconfig_profile"

    const-string v5, "default"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_3
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3

    if-nez v3, :cond_4

    new-instance v4, Ljava/io/IOException;

    const-string v5, "Could not save repaired settings"

    invoke-static/range {v5 .. v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_4
    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSRepairTools;->clearTemp(Landroid/content/Context;)V

    if-eqz v1, :cond_5

    const-string v3, "Sandbox repaired. Default RPF; temporary cache cleared. Existing saves retained. Backup if present."

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_5
    const-string v3, "Story repaired. Original gameconfig; temporary cache cleared. Existing saves retained. Backup if present."

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :goto_0
    const/4 v4, 0x1

    invoke-static {v0, v3, v4}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    :cond_6
    return-void

    :catchall_0
    move-exception v5

    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_0
    move-exception v6

    goto :goto_1

    :catch_1
    move-exception v5

    :goto_1
    const-string v3, "NSRepairGame"

    const-string v4, "Repair failed"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v3, "Repair failed. Save files were not deleted."

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0
.end method
