.class Lcom/thegwchr/fuzzy/SocialOverlay$15;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->showProfile(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$rockstarId:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V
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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->val$rockstarId:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p3

    if-nez p3, :cond_2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1700(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p3

    iget v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->val$rockstarId:I

    if-eq p3, v0, :cond_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1900(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewGroup;->removeAllViews()V

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1900(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2000(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$15;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2100(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)V

    :cond_2
    :goto_0
    return-void
.end method
