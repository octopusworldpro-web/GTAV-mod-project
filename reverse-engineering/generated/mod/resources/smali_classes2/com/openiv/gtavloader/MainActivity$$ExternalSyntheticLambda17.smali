.class public final synthetic Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/openiv/gtavloader/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/openiv/gtavloader/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda17;->f$0:Lcom/openiv/gtavloader/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/openiv/gtavloader/MainActivity$$ExternalSyntheticLambda17;->f$0:Lcom/openiv/gtavloader/MainActivity;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/MainActivity;->lambda$fixPermissions$19$com-openiv-gtavloader-MainActivity()V

    return-void
.end method
