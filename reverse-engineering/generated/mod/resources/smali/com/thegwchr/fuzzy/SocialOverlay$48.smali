.class Lcom/thegwchr/fuzzy/SocialOverlay$48;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->chatWith(I)V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$48;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 0

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$48;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialToasts;->notice(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$48;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/4 p3, 0x1

    invoke-static {p2, p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$402(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$48;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4000(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$48;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3800(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$48;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5800(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    return-void
.end method
