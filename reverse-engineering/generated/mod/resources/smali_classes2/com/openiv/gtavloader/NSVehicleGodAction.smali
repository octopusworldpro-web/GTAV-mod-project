.class public final Lcom/openiv/gtavloader/NSVehicleGodAction;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final enabled:Z

.field private final service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method public constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSVehicleGodAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    iput-boolean p2, p0, Lcom/openiv/gtavloader/NSVehicleGodAction;->enabled:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSVehicleGodAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget-boolean v1, p0, Lcom/openiv/gtavloader/NSVehicleGodAction;->enabled:Z

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsVehicleGod(Z)V

    return-void
.end method
