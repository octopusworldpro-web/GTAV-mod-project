.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->extractEntry(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/io/File;)V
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

    .line 736
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;->val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

    iput-object p3, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 739
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;->val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$27;->val$file:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_extractEntry$34(Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/io/File;)V

    .line 740
    return-void
.end method
