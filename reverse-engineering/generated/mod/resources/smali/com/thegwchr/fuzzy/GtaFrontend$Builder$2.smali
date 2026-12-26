.class Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

.field final synthetic val$dialog:[Landroid/app/Dialog;

.field final synthetic val$slot:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GtaFrontend$Builder;[Landroid/app/Dialog;I)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->val$dialog:[Landroid/app/Dialog;

    iput p3, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->val$slot:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->this$0:Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->val$dialog:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->this$0:Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->access$200(Lcom/thegwchr/fuzzy/GtaFrontend$Builder;)[Landroid/content/DialogInterface$OnClickListener;

    move-result-object p1

    iget v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->val$slot:I

    aget-object p1, p1, v1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->this$0:Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->access$200(Lcom/thegwchr/fuzzy/GtaFrontend$Builder;)[Landroid/content/DialogInterface$OnClickListener;

    move-result-object p1

    iget v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->val$slot:I

    aget-object p1, p1, v1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->val$dialog:[Landroid/app/Dialog;

    aget-object v0, v1, v0

    invoke-static {}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->access$300()[I

    move-result-object v1

    iget p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder$2;->val$slot:I

    aget p0, v1, p0

    invoke-interface {p1, v0, p0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
