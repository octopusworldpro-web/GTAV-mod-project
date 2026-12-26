.class Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$6;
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

.field final synthetic val$th:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;Ljava/lang/Throwable;)V
    .locals 0
    .param p1, "this$0"    # Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$6;->this$0:Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$6;->val$th:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$6;->this$0:Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$6;->val$th:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->synthLambda_saveFileContent$6(Ljava/lang/Throwable;)V

    .line 188
    return-void
.end method
