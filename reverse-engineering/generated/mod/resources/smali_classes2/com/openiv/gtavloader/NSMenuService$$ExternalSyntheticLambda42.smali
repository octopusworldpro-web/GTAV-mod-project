.class public final synthetic Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/openiv/gtavloader/NSMenuService;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda42;->f$0:Lcom/openiv/gtavloader/NSMenuService;

    iput-object p2, p0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda42;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda42;->f$0:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda42;->f$1:Landroid/widget/EditText;

    invoke-static {v0, v1, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->$r8$lambda$kOYGWU46Nm4yEGjmdzhEO7T_yMk(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
