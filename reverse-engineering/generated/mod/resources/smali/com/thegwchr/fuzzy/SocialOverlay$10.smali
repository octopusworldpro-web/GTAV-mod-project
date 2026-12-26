.class Lcom/thegwchr/fuzzy/SocialOverlay$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->refreshFriends()V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$10;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 0

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$10;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$10;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1200(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$10;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1200(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$10;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1300(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$10;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1402(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$10;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1100(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    return-void
.end method
