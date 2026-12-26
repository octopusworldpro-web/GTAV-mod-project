.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->openTextInputBar(ILjava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$field:Landroid/widget/EditText;

.field final synthetic val$finished:[Z

.field final synthetic val$session:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;[ZILandroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->val$finished:[Z

    iput p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->val$session:I

    iput-object p4, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->val$field:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->val$finished:[Z

    const/4 v1, 0x0

    aget-boolean v2, v0, v1

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "text input bar accept session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->val$session:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " len="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->val$field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GTAVAndroid"

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->val$session:I

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->val$field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1300(ILjava/lang/String;Z)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$21;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1200(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    return-void
.end method
