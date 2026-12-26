.class Lcom/openiv/gtavloader/SkinPage$1;
.super Ljava/lang/Object;
.source "SkinPage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/SkinPage;->searchRow(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$page:Landroid/widget/LinearLayout;

.field final synthetic val$s:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/openiv/gtavloader/SkinPage$1;->val$page:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/openiv/gtavloader/SkinPage$1;->val$s:Lcom/openiv/gtavloader/NSMenuService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 108
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/openiv/gtavloader/SkinPage;->access$002(Ljava/lang/String;)Ljava/lang/String;

    .line 109
    iget-object p1, p0, Lcom/openiv/gtavloader/SkinPage$1;->val$page:Landroid/widget/LinearLayout;

    .line 110
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinPage$1;->val$s:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {v0, p1}, Lcom/openiv/gtavloader/SkinPage;->access$100(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
