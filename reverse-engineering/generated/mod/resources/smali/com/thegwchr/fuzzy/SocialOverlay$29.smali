.class Lcom/thegwchr/fuzzy/SocialOverlay$29;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->loadStore()V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2900(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    if-nez p1, :cond_2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3000(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/TextView;

    move-result-object p0

    const/16 p1, 0x191

    if-ne p3, p1, :cond_1

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->STORE_SIGN_IN:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_1
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    const-string p2, "pending"

    const-wide/16 v0, 0x0

    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p2

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3200(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->BANK:[Ljava/lang/String;

    const-string v5, "bank"

    invoke-virtual {p1, v5, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3100(J)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long v0, p2, v0

    if-lez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->ON_ITS_WAY:[Ljava/lang/String;

    invoke-static {p2, p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3100(J)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_3
    const-string p2, ""

    :goto_0
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p2, "cards"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    const/4 p3, 0x0

    :goto_1
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p3, v0, :cond_5

    invoke-virtual {p2, p3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    const-string v1, "name"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const-string v3, "amount"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3100(J)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->CLAIM:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/thegwchr/fuzzy/SocialOverlay$29$1;

    invoke-direct {v5, p0, v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay$29$1;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay$29;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-static {v2, v1, v3, v4, v5}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3400(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :goto_2
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_5
    const-string p2, "starterPack"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_8

    const-string p2, "owned"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    sget-object p3, Lcom/thegwchr/fuzzy/Tr;->STARTER_PACK:[Ljava/lang/String;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p1, :cond_6

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->YOURS:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_6
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->STARTER_DESC:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    if-eqz p1, :cond_7

    const/4 p1, 0x0

    goto :goto_4

    :cond_7
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->CLAIM:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_4
    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$29$2;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$29$2;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay$29;)V

    invoke-static {p2, p3, v0, p1, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3400(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_8
    :goto_5
    return-void
.end method
