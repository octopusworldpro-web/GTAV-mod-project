.class Lcom/thegwchr/fuzzy/SocialOverlay$31;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->buildSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$31;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$31;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$402(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$31;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3600(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1702(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$31;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3700(Lcom/thegwchr/fuzzy/SocialOverlay;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$31;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3800(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$31;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3900(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$31;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4000(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    return-void
.end method
