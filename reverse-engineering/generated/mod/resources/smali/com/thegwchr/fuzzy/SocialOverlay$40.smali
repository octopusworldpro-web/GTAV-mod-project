.class Lcom/thegwchr/fuzzy/SocialOverlay$40;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->paintThreadHead(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$c:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$40;->val$c:Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$40;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$40;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$100(Lcom/thegwchr/fuzzy/SocialOverlay;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/conversations/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$40;->val$c:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/members/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$40;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3600(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/SocialOverlay$40$1;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/SocialOverlay$40$1;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay$40;)V

    const-string p0, "DELETE"

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v1, v3, v2}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method
