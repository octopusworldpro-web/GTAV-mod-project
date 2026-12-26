.class Lcom/thegwchr/fuzzy/SocialOverlay$42;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->openThread(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$c:Lorg/json/JSONObject;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;ILorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->val$id:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->val$c:Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 4

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p3

    const/4 v0, 0x1

    if-ne p3, v0, :cond_4

    sget p3, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    iget v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->val$id:I

    if-eq p3, v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5100(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewGroup;->removeAllViews()V

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5100(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1300(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    const-string p2, "messages"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_2

    const/4 p2, -0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    sub-int/2addr p2, v0

    :goto_0
    const/4 p3, 0x0

    :goto_1
    if-ltz p2, :cond_3

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5100(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->val$c:Lorg/json/JSONObject;

    invoke-static {v2, v3, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5200(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result p3

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5300(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$42;->val$c:Lorg/json/JSONObject;

    invoke-static {p1, p0, p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5400(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;I)V

    :cond_4
    :goto_2
    return-void
.end method
