.class final Lcom/openiv/gtavloader/NSMoneyChoice;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field private service:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSMoneyChoice;->service:Lcom/openiv/gtavloader/NSMenuService;

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMoneyChoice;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsMoneyMenu()V

    const/4 v0, 0x1

    return v0
.end method
