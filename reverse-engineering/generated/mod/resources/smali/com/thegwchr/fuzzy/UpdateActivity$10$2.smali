.class Lcom/thegwchr/fuzzy/UpdateActivity$10$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity$10;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$002(Lcom/thegwchr/fuzzy/UpdateActivity;Z)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$300(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1400(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1500(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$300(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/Button;

    move-result-object v0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$2;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1600(Lcom/thegwchr/fuzzy/UpdateActivity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
