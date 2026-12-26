.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$23;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptDelete(Lcom/openiv/gtavloader/rpf/RpfEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

.field final synthetic val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEntry;)V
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

    .line 684
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$23;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$23;->val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p2, "i"    # I

    .line 687
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$23;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$23;->val$rpfEntry:Lcom/openiv/gtavloader/rpf/RpfEntry;

    invoke-virtual {v0, v1, p1, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_promptDelete$31(Lcom/openiv/gtavloader/rpf/RpfEntry;Landroid/content/DialogInterface;I)V

    .line 688
    return-void
.end method
