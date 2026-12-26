.class final Lcom/thegwchr/fuzzy/NSCatalogClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSCatalogClick;->a:Lcom/thegwchr/fuzzy/LauncherActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSCatalogClick;->a:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 v1, -0x3

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSCatalogJob;->start(Lcom/thegwchr/fuzzy/LauncherActivity;I)V

    return-void
.end method
