.class Lcom/thegwchr/fuzzy/UpdateActivity$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/UpdateActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$1;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$1;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$000(Lcom/thegwchr/fuzzy/UpdateActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$1;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    new-instance v0, Lcom/thegwchr/fuzzy/UpdateActivity$1$1;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$1$1;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity$1;)V

    const/4 p0, 0x0

    invoke-static {p1, v0, p0}, Lcom/thegwchr/fuzzy/MirrorPicker;->show(Landroid/app/Activity;Ljava/lang/Runnable;Z)V

    return-void
.end method
