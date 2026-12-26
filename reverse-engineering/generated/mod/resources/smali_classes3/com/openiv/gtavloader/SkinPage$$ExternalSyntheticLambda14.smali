.class public final synthetic Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/openiv/gtavloader/NSMenuService;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda14;->f$0:Lcom/openiv/gtavloader/NSMenuService;

    iput-object p2, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda14;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda14;->f$0:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda14;->f$1:Landroid/widget/EditText;

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/SkinPage;->lambda$searchRow$8(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    return-void
.end method
