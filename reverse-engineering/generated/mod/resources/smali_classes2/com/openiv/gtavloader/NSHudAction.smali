.class final Lcom/openiv/gtavloader/NSHudAction;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final id:I

.field private final service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSHudAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    iput p2, p0, Lcom/openiv/gtavloader/NSHudAction;->id:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSHudAction;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget v1, p0, Lcom/openiv/gtavloader/NSHudAction;->id:I

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsHudChange(I)V

    return-void
.end method
