.class final Lcom/thegwchr/fuzzy/NSAutoResetClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSAutoResetClick;->ctx:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSAutoResetClick;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->marker(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    const-string v1, "Auto Driver retry enabled. Select Auto and launch again."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void
.end method
