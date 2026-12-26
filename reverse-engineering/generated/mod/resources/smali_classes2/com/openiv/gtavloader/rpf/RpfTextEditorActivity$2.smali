.class Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$2;
.super Ljava/lang/Object;
.source "RpfTextEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->synthLambda_loadFileContent$4()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;Ljava/lang/String;)V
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

    .line 130
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$2;->this$0:Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$2;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$2;->this$0:Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity$2;->val$str:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/rpf/RpfTextEditorActivity;->synthLambda_loadFileContent$2(Ljava/lang/String;)V

    .line 134
    return-void
.end method
