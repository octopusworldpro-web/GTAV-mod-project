.class final Lcom/openiv/gtavloader/NSRecoveryWorker;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final callback:Lcom/openiv/gtavloader/Bridge$Callback;

.field private final session:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSRecoveryWorker;->callback:Lcom/openiv/gtavloader/Bridge$Callback;

    iput-object p2, p0, Lcom/openiv/gtavloader/NSRecoveryWorker;->session:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSRecoveryWorker;->callback:Lcom/openiv/gtavloader/Bridge$Callback;

    invoke-static {v0}, Lcom/openiv/gtavloader/Bridge;->nsRecoveryCancelled(Lcom/openiv/gtavloader/Bridge$Callback;)V

    return-void
.end method

.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSRecoveryWorker;->callback:Lcom/openiv/gtavloader/Bridge$Callback;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSRecoveryWorker;->session:Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/Bridge;->nsRecoveryRun(Lcom/openiv/gtavloader/Bridge$Callback;Ljava/lang/Object;)V

    return-void
.end method
