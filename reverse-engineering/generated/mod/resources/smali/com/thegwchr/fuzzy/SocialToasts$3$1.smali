.class Lcom/thegwchr/fuzzy/SocialToasts$3$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialToasts$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SocialToasts$3;

.field final synthetic val$card:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialToasts$3;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialToasts$3$1;->val$card:Landroid/view/View;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialToasts$3$1;->this$1:Lcom/thegwchr/fuzzy/SocialToasts$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts$3$1;->this$1:Lcom/thegwchr/fuzzy/SocialToasts$3;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SocialToasts$3;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialToasts;->access$200(Lcom/thegwchr/fuzzy/SocialToasts;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialToasts$3$1;->val$card:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts$3$1;->this$1:Lcom/thegwchr/fuzzy/SocialToasts$3;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SocialToasts$3;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SocialToasts;->access$302(Lcom/thegwchr/fuzzy/SocialToasts;Z)Z

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialToasts$3$1;->this$1:Lcom/thegwchr/fuzzy/SocialToasts$3;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialToasts$3;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialToasts;->access$100(Lcom/thegwchr/fuzzy/SocialToasts;)V

    return-void
.end method
