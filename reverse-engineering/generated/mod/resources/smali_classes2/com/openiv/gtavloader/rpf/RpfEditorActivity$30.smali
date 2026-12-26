.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;
.super Ljava/lang/Object;
.source "RpfEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->replaceEntryFromUri(Lcom/openiv/gtavloader/rpf/RpfFileEntry;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

.field final synthetic val$rpfFileEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Landroid/net/Uri;Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V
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

    .line 829
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iput-object p2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;->val$rpfFileEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 832
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    iget-object v1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;->val$uri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$30;->val$rpfFileEntry:Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    invoke-virtual {v0, v1, v2}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->synthLambda_replaceEntryFromUri$37(Landroid/net/Uri;Lcom/openiv/gtavloader/rpf/RpfFileEntry;)V

    .line 833
    return-void
.end method
