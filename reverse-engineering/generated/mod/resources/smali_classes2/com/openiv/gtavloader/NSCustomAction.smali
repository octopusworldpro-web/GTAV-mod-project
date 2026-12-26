.class public final Lcom/openiv/gtavloader/NSCustomAction;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final command:Ljava/lang/String;

.field private final service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method public constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSCustomAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    iput-object p2, p0, Lcom/openiv/gtavloader/NSCustomAction;->command:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSCustomAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSCustomAction;->command:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsRunCustomCommand(Ljava/lang/String;)V

    return-void
.end method
