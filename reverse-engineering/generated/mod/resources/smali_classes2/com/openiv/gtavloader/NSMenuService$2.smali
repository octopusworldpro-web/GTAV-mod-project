.class Lcom/openiv/gtavloader/NSMenuService$2;
.super Ljava/lang/Object;
.source "NSMenuService.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/NSMenuService;->pageVehicle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    .line 702
    iput-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$2;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 706
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService$2;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$fputvehSearchQuery(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    .line 707
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$2;->this$0:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p1}, Lcom/openiv/gtavloader/NSMenuService;->-$$Nest$mrenderVehicleBody(Lcom/openiv/gtavloader/NSMenuService;)V

    .line 708
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 703
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 704
    return-void
.end method
