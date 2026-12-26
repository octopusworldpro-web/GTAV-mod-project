.class public final synthetic Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method public synthetic constructor <init>(ILandroid/widget/LinearLayout;Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;->f$0:I

    iput-object p2, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;->f$2:Lcom/openiv/gtavloader/NSMenuService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;->f$0:I

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda11;->f$2:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {v0, v1, v2}, Lcom/openiv/gtavloader/SkinPage;->lambda$categoryGrid$9(ILandroid/widget/LinearLayout;Lcom/openiv/gtavloader/NSMenuService;)V

    return-void
.end method
