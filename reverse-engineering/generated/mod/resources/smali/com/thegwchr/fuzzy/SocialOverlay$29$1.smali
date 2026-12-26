.class Lcom/thegwchr/fuzzy/SocialOverlay$29$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay$29;->done(Lorg/json/JSONObject;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SocialOverlay$29;

.field final synthetic val$card:Lorg/json/JSONObject;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay$29;Lorg/json/JSONObject;Ljava/lang/String;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29$1;->val$card:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29$1;->val$name:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$29;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/sharkcards/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29$1;->val$card:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->CLAIMED:[Ljava/lang/String;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29$1;->val$name:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3300(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
