.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_promptRename$27(Landroid/widget/EditText;Lcom/openiv/gtavloader/rpf/RpfEntry;Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

.field final synthetic val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

.field final synthetic val$strTrim:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/lang/String;)V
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

    .line 644
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;->val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

    iput-object p3, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;->val$strTrim:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 647
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;->val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$20;->val$strTrim:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_promptRename$26(Lcom/openiv/gtavloader/rpf/RpfEntry;Ljava/lang/String;)V

    .line 648
    return-void
.end method
