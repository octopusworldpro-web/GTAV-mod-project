.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$14;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->promptAddFile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/openiv/gtavloader/rpf/RpfEditorActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 542
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$14;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialogInterface"    # Landroid/content/DialogInterface;
    .param p2, "i"    # I

    .line 545
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$14;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-virtual {v0, p1, p2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_promptAddFile$19(Landroid/content/DialogInterface;I)V

    .line 546
    return-void
.end method
