.class public final synthetic Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/openiv/gtavloader/Bridge$Callback;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/openiv/gtavloader/NSMenuService;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(IILcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$0:I

    iput p2, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$2:Lcom/openiv/gtavloader/NSMenuService;

    iput-object p4, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onResult(Ljava/lang/String;)V
    .locals 7

    iget v0, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$0:I

    iget v1, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$2:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v3, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/openiv/gtavloader/SkinPage$$ExternalSyntheticLambda7;->f$5:Ljava/lang/String;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lcom/openiv/gtavloader/SkinPage;->lambda$attempt$13(IILcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
