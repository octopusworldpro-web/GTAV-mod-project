.class Lcom/thegwchr/fuzzy/UpdateActivity$2;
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$2;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$2;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$000(Lcom/thegwchr/fuzzy/UpdateActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$2;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->IMPORT_FILES:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;)V

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->IMPORT_FOLDER:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->IMPORT_ZIP:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/UpdateActivity$2$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/UpdateActivity$2$1;-><init>(Lcom/thegwchr/fuzzy/UpdateActivity$2;)V

    invoke-virtual {p1, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method
