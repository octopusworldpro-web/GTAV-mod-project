.class final Lcom/openiv/gtavloader/NSWantedPoll;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSWantedPoll;->service:Lcom/openiv/gtavloader/NSMenuService;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSWantedPoll;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v0, p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedTick(Ljava/lang/Runnable;)V

    return-void
.end method
