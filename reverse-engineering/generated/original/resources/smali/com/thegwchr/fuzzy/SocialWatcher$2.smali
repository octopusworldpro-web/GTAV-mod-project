.class Lcom/thegwchr/fuzzy/SocialWatcher$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscEvents$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/SocialWatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialWatcher;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialWatcher;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher$2;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public event(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher$2;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$100(Lcom/thegwchr/fuzzy/SocialWatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v0, "friends"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher$2;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$300(Lcom/thegwchr/fuzzy/SocialWatcher;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialWatcher$2;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$200(Lcom/thegwchr/fuzzy/SocialWatcher;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher$2;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$300(Lcom/thegwchr/fuzzy/SocialWatcher;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher$2;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$200(Lcom/thegwchr/fuzzy/SocialWatcher;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    const-string v0, "message"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "deleted"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "kind"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "system"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_1

    :cond_2
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher$2;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$400(Lcom/thegwchr/fuzzy/SocialWatcher;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "rockstarId"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const-string v0, "sender"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-eq v0, p1, :cond_6

    const-string p1, "conversationId"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    sget v0, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    if-ne p1, v0, :cond_3

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "nickname"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "conversationKind"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "group"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  \u2022  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "conversationName"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    const-string v0, ""

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "body"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher$2;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$500(Lcom/thegwchr/fuzzy/SocialWatcher;)Lcom/thegwchr/fuzzy/SocialWatcher$Sink;

    move-result-object p0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x8c

    if-le v0, v2, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u2026"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_5
    const/4 v0, 0x7

    invoke-interface {p0, v0, p1, p2}, Lcom/thegwchr/fuzzy/SocialWatcher$Sink;->toast(ILjava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method
