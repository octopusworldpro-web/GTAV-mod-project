.class Lcom/thegwchr/fuzzy/SocialOverlay$47$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay$47;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SocialOverlay$47;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay$47;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$47;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 0

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$47;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/SocialToasts;->notice(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$47;

    iget-object p2, p2, Lcom/thegwchr/fuzzy/SocialOverlay$47;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$5700(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/LinearLayout;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$47;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$47;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$700(Lcom/thegwchr/fuzzy/SocialOverlay;Z)V

    return-void
.end method
