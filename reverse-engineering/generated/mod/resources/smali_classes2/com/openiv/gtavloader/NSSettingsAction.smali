.class final Lcom/openiv/gtavloader/NSSettingsAction;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final action:I

.field private final service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSSettingsAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    iput p2, p0, Lcom/openiv/gtavloader/NSSettingsAction;->action:I

    return-void
.end method

.method private static exitNow(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSHistory;->exit(Landroid/content/Context;)V

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    :try_start_1
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getAppTasks()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$AppTask;

    invoke-virtual {v1}, Landroid/app/ActivityManager$AppTask;->finishAndRemoveTask()V

    goto :goto_1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    :cond_0
    goto :goto_2

    :catch_1
    move-exception v0

    :goto_2
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget v0, p0, Lcom/openiv/gtavloader/NSSettingsAction;->action:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSSettingsAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsRestartTrainer()V

    return-void

    :cond_0
    const/4 v0, 0x2

    iget v1, p0, Lcom/openiv/gtavloader/NSSettingsAction;->action:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSSettingsAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedToggle()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/openiv/gtavloader/NSSettingsAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {v0}, Lcom/openiv/gtavloader/NSSettingsAction;->exitNow(Lcom/openiv/gtavloader/NSMenuService;)V

    return-void
.end method
