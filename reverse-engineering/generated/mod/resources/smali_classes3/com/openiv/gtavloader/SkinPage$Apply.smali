.class final Lcom/openiv/gtavloader/SkinPage$Apply;
.super Ljava/lang/Object;
.source "SkinPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final e:Ljava/lang/String;

.field private final s:Lcom/openiv/gtavloader/NSMenuService;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/SkinPage$Apply;->s:Lcom/openiv/gtavloader/NSMenuService;

    iput-object p2, p0, Lcom/openiv/gtavloader/SkinPage$Apply;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/openiv/gtavloader/SkinPage$Apply;->s:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinPage$Apply;->e:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/openiv/gtavloader/SkinPage;->lambda$item$10(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
