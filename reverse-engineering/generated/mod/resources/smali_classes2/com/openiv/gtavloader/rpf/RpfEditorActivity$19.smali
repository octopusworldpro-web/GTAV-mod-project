.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptRename(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

.field final synthetic val$editText:Landroid/widget/EditText;

.field final synthetic val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/widget/EditText;Lcom/openiv/gtavloader/rpf/RpfEntry;)V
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

    .line 630
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;->val$editText:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;->val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p2, "i"    # I

    .line 633
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;->val$editText:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$19;->val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_promptRename$27(Landroid/widget/EditText;Lcom/openiv/gtavloader/rpf/RpfEntry;Landroid/content/DialogInterface;I)V

    .line 634
    return-void
.end method
