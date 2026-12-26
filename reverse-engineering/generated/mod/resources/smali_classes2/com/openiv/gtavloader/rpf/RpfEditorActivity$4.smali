.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_openRpf$10(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$rpfArchive:Lcom/openiv/gtavloader/rpf/RpfArchive;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfArchive;Ljava/io/File;)V
    .locals 0
    .param p1, "this$0"    # Lcom/openiv/gtavloader/rpf/RpfEditorActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 290
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;->val$rpfArchive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    iput-object p3, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 293
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;->val$rpfArchive:Lcom/openiv/gtavloader/rpf/RpfArchive;

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$4;->val$file:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_openRpf$8(Lcom/openiv/gtavloader/rpf/RpfArchive;Ljava/io/File;)V

    .line 294
    return-void
.end method
