.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

.field final synthetic val$bar:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Landroid/app/Dialog;)V
    .locals 0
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;->val$bar:Landroid/app/Dialog;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1400(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Landroid/app/Dialog;

    move-result-object p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;->val$bar:Landroid/app/Dialog;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1402(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1400(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1500(Z)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$25;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1600(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    return-void
.end method
