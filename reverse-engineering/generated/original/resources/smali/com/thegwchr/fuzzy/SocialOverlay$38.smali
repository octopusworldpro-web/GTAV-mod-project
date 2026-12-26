.class Lcom/thegwchr/fuzzy/SocialOverlay$38;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->loadConversations(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$openCurrent:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Z)V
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

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->val$openCurrent:Z

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p3

    const/4 v0, 0x1

    if-eq p3, v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1300(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const-string p3, "conversations"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4502(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4500(Lcom/thegwchr/fuzzy/SocialOverlay;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4502(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    :cond_2
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4600(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    sget p2, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4700(Lcom/thegwchr/fuzzy/SocialOverlay;I)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_3

    const/4 p1, 0x0

    sput p1, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4800(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    return-void

    :cond_3
    iget-boolean p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->val$openCurrent:Z

    if-eqz p2, :cond_4

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    sget p1, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4900(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    return-void

    :cond_4
    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$38;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5000(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)V

    return-void
.end method
