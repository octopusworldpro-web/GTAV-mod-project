.class Lcom/thegwchr/fuzzy/SocialOverlay$26;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$done:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->val$done:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 0

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object p3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->val$done:Ljava/lang/String;

    :goto_0
    invoke-static {p3, p2}, Lcom/thegwchr/fuzzy/SocialToasts;->notice(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$500(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1700(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p1

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1700(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1800(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1900(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1900(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$26;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->SELECT_FRIEND:[Ljava/lang/String;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2000(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method
