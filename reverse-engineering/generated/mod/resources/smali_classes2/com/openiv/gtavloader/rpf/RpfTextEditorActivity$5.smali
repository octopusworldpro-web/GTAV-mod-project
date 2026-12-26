.class Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$5;
.super Ljava/lang/Object;
.source "RpfTextEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->synthLambda_saveFileContent$7(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$5;->this$0:Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$5;->this$0:Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;

    invoke-virtual {v0}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->synthLambda_saveFileContent$5()V

    .line 181
    return-void
.end method
