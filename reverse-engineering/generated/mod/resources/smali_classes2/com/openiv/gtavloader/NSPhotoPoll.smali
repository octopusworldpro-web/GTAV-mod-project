.class public final Lcom/openiv/gtavloader/NSPhotoPoll;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method public constructor <init>(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSPhotoPoll;->service:Lcom/openiv/gtavloader/NSMenuService;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSPhotoPoll;->service:Lcom/openiv/gtavloader/NSMenuService;

    const-string v1, "fcp1"

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsRunCustomCommand(Ljava/lang/String;)V

    return-void
.end method
