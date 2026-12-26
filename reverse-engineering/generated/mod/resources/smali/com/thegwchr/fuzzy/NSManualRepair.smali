.class public final Lcom/thegwchr/fuzzy/NSManualRepair;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private error:Ljava/lang/String;

.field private final host:Lcom/thegwchr/fuzzy/LauncherActivity;

.field private progress:Landroid/app/ProgressDialog;

.field private final refresh:Z


# direct methods
.method private constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->refresh:Z

    return-void
.end method

.method private static checkGameStopped(Landroid/content/Context;)V
    .locals 4

    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    const-string v2, "com.thegwchr.fuzzy:game"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Game process is still running. Force stop GTA V in Android settings, reopen launcher and try again."

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method private static clearShaders(Ljava/io/File;)V
    .locals 3

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "shader-cache"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSManualRepair;->deleteCacheTree(Ljava/io/File;)V

    return-void
.end method

.method private static deleteCacheTree(Ljava/io/File;)V
    .locals 5

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, v0, v1

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSManualRepair;->deleteCacheTree(Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    return-void
.end method

.method private static deleteKnown(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method private static resetPrefs(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not reset trainer preferences"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    return-void
.end method

.method public static rows(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;)V
    .locals 5

    const-string v0, "NS SERVICE"

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x0

    :goto_0
    const-string v1, "REPAIR TRAINER"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_0

    const-string v1, "REFRESH GAME DATA"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_0
    new-instance v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {v2, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSManualRepair;

    invoke-direct {v3, p0, v0}, Lcom/thegwchr/fuzzy/NSManualRepair;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V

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
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "Theme.Material.Dialog.Alert"

    const-string p1, "style"

    const-string p2, "android"

    invoke-virtual {v1, v2, p1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, v0, v2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;I)V

    const-string v2, "NS SERVICE"

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    const-string v2, "Checking and repairing data..."

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->show()V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->progress:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->error:Ljava/lang/String;

    new-instance v1, Ljava/lang/Thread;

    const-string v2, "NS-manual-repair"

    invoke-direct {v1, p0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSDialogStyle;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "REPAIR TRAINER"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Exit the game first.\n\nReset overlay and speedometer settings and clear trainer temporary files.\n\nSaves, mods, custom lists, game directory and graphics are kept. Reopen the app after repair."

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->refresh:Z

    if-eqz v0, :cond_0

    const-string v2, "REFRESH GAME DATA"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Exit the game first.\n\nBack up saves. Reset graphics and trainer settings; clear shader cache.\nSandbox: Default RPF. Story: safety profile retained.\n\nSaves, mods, language, custom lists and game directory are kept. First launch may take longer."

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_0
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v2, "CANCEL"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v2, "REPAIR"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->refresh:Z

    if-eqz v0, :cond_1

    const-string v2, "REFRESH"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-virtual {v1, v2, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-void
.end method

.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->host:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_1

    :try_start_0
    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSManualRepair;->checkGameStopped(Landroid/content/Context;)V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->refresh:Z

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lcom/thegwchr/fuzzy/NSRepairTools;->backup(Landroid/content/Context;Ljava/io/File;Z)V

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lcom/thegwchr/fuzzy/NSRepairTools;->backup(Landroid/content/Context;Ljava/io/File;Z)V

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSManualRepair;->clearShaders(Ljava/io/File;)V

    const-string v3, "ns_gameconfig.xml"

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/NSManualRepair;->deleteKnown(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    const-string v3, "ns_graphics_reset_pending"

    invoke-direct {v4, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->createNewFile()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, Ljava/io/IOException;

    const-string v4, "Could not schedule graphics reset"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_0
    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSRepairTools;->clearTemp(Landroid/content/Context;)V

    const-string v2, "ns_overlay_theme"

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/NSManualRepair;->resetPrefs(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "ns_speed_hud"

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/NSManualRepair;->resetPrefs(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->error:Ljava/lang/String;

    const-string v2, "NSManualRepair"

    const-string v3, "Repair failed"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->progress:Landroid/app/ProgressDialog;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_2
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->error:Ljava/lang/String;

    if-nez v1, :cond_4

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/NSManualRepair;->refresh:Z

    if-eqz v2, :cond_3

    :try_start_1
    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsResetGraphicsDefaults()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_3
    const-string v1, "Repair completed. Close the app, then reopen it before playing. Save games and custom lists were not deleted."

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :catch_1
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_4
    const-string v2, "Repair incomplete. Save files were not deleted. Some settings or cache may already have changed. Details: "

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSDialogStyle;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "NS SERVICE"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v3, "OK"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSDialogStyle;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    :cond_5
    return-void
.end method
