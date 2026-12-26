.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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

.field final synthetic val$finished:[Z

.field final synthetic val$session:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;[ZI)V
    .locals 0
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;->val$finished:[Z

    iput p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;->val$session:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;->val$finished:[Z

    const/4 v0, 0x0

    aget-boolean v1, p1, v0

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "text input bar cancel session="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;->val$session:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "GTAVAndroid"

    invoke-static {v1, p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    iget p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$24;->val$session:I

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1300(ILjava/lang/String;Z)V

    return-void
.end method
