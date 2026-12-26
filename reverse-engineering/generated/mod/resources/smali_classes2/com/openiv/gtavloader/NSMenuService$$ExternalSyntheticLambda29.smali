.class public final synthetic Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/openiv/gtavloader/NSMenuService;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda29;->f$0:Lcom/openiv/gtavloader/NSMenuService;

    iput-object p2, p0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda29;->f$1:Landroid/widget/EditText;

    new-instance v0, Lcom/openiv/gtavloader/AutoEnterInstall;

    invoke-direct {v0, p2}, Lcom/openiv/gtavloader/AutoEnterInstall;-><init>(Landroid/widget/EditText;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda29;->f$0:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda29;->f$1:Landroid/widget/EditText;

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->$r8$lambda$EpzkjbTfW0DjCMIro1iPbw8hFvk(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    return-void
.end method
