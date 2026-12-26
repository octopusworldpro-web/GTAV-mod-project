.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$6;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->openNestedRpf(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

.field final synthetic val$rpfFileEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V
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

    .line 381
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$6;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$6;->val$rpfFileEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 384
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$6;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$6;->val$rpfFileEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-virtual {v0, v1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_openNestedRpf$13(Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    .line 385
    return-void
.end method
