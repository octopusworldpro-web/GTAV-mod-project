.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$21;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_promptRename$26(Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

.field final synthetic val$str:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/openiv/gtavloader/rpf/RpfEditorActivity;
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

    .line 656
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$21;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$21;->val$str:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 659
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$21;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$21;->val$str:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_promptRename$24(Ljava/lang/String;)V

    .line 660
    return-void
.end method
