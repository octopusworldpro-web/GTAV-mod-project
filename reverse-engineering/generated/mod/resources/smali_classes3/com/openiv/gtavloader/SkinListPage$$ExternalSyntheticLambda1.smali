.class public final synthetic Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/openiv/gtavloader/NSMenuService;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Lcom/openiv/gtavloader/SkinListStore$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/SkinListStore$Entry;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;->f$0:Lcom/openiv/gtavloader/NSMenuService;

    iput-object p2, p0, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;->f$2:Lcom/openiv/gtavloader/SkinListStore$Entry;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;->f$0:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;->f$2:Lcom/openiv/gtavloader/SkinListStore$Entry;

    invoke-static {v0, v1, v2}, Lcom/openiv/gtavloader/SkinListPage;->lambda$6(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/SkinListStore$Entry;)V

    return-void
.end method
