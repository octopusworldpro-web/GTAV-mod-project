.class Lcom/thegwchr/fuzzy/SocialOverlay$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscEvents$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$6;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public event(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    const-string v0, "friends"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$6;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$6;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$500(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    return-void

    :cond_0
    const-string v0, "message"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$6;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result v0

    if-ne v0, v1, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$6;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$600(Lcom/thegwchr/fuzzy/SocialOverlay;Lorg/json/JSONObject;)V

    return-void

    :cond_1
    const-string p2, "conversation"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$6;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p1

    if-ne p1, v1, :cond_2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$6;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$700(Lcom/thegwchr/fuzzy/SocialOverlay;Z)V

    :cond_2
    return-void
.end method
