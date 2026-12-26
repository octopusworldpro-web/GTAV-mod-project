.class Lcom/thegwchr/fuzzy/SocialOverlay$46;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->toggleGroupForm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$chosen:Ljava/util/List;

.field final synthetic val$picks:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/util/List;Landroid/widget/LinearLayout;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->val$chosen:Ljava/util/List;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->val$picks:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 7

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string p2, "friends"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_0
    const/4 p2, 0x0

    move p3, p2

    :goto_1
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p3, v0, :cond_1

    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25a1  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "nickname"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xe

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v4, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2600(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/CharSequence;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    move-result v2

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/16 v5, 0x8

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    move-result v4

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v6, v3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    move-result v3

    iget-object v6, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v6, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2700(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    move-result v5

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->val$chosen:Ljava/util/List;

    invoke-direct {v2, p0, v0, v3, v1}, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay$46;Lorg/json/JSONObject;Ljava/util/List;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46;->val$picks:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
