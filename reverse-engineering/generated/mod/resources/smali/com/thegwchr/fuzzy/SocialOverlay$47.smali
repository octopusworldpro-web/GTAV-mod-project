.class Lcom/thegwchr/fuzzy/SocialOverlay$47;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$name:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/widget/EditText;Ljava/util/List;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47;->val$name:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47;->val$chosen:Ljava/util/List;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "name"

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47;->val$name:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "rockstarIds"

    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47;->val$chosen:Ljava/util/List;

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$100(Lcom/thegwchr/fuzzy/SocialOverlay;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SocialOverlay$47$1;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$47$1;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay$47;)V

    const-string p0, "POST"

    const-string v3, "/conversations"

    invoke-virtual {v1, p0, v3, v0, v2}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    :catch_0
    return-void
.end method
