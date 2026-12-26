.class final Lcom/thegwchr/fuzzy/GtaFrontend$Shown;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GtaFrontend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shown"
.end annotation


# instance fields
.field final buttons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;->buttons:Ljava/util/Map;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;->dialog:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method dismiss()V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;->dialog:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method getButton(I)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;->buttons:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method
