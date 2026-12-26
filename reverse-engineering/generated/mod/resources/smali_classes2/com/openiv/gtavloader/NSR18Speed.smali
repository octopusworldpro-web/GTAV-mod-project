.class public final Lcom/openiv/gtavloader/NSR18Speed;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/openiv/gtavloader/Bridge$Callback;
.implements Ljava/lang/Runnable;


# instance fields
.field private result:Ljava/lang/String;

.field private service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method public constructor <init>(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSR18Speed;->service:Lcom/openiv/gtavloader/NSMenuService;

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/openiv/gtavloader/NSR18Speed;->result:Ljava/lang/String;

    iget-object v0, p0, Lcom/openiv/gtavloader/NSR18Speed;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v0, p0}, Lcom/openiv/gtavloader/NSMenuService;->nsR18PostSpeed(Ljava/lang/Runnable;)V

    return-void
.end method

.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSR18Speed;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSR18Speed;->result:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsR18ShowSpeed(Ljava/lang/String;)V

    return-void
.end method
