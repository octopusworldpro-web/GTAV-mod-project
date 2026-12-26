.class final Lcom/thegwchr/fuzzy/NSCatalogSelect;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private a:Lcom/thegwchr/fuzzy/LauncherActivity;

.field private rows:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSCatalogSelect;->a:Lcom/thegwchr/fuzzy/LauncherActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSCatalogSelect;->rows:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSCatalogSelect;->rows:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSCatalogSelect;->a:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 v2, -0x2

    if-ne v0, v2, :cond_0

    const-string v0, ""

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->choose(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/app/Activity;->recreate()V

    return-void

    :cond_0
    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    const-string v0, ""

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->choose(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/app/Activity;->recreate()V

    return-void

    :cond_1
    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/NSCatalogJob;->start(Lcom/thegwchr/fuzzy/LauncherActivity;I)V

    return-void
.end method
