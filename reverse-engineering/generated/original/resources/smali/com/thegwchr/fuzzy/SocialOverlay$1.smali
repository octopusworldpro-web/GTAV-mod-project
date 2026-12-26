.class Lcom/thegwchr/fuzzy/SocialOverlay$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;-><init>(Landroid/app/Activity;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$me:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/widget/TextView;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$1;->val$me:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$1;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$1;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const-string p3, "avatar"

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$002(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$1;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$100(Lcom/thegwchr/fuzzy/SocialOverlay;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$1;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$000(Lcom/thegwchr/fuzzy/SocialOverlay;)Ljava/lang/String;

    move-result-object p2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$1;->val$me:Landroid/widget/TextView;

    const/4 p3, 0x1

    invoke-static {p1, p2, p0, p3}, Lcom/thegwchr/fuzzy/Avatars;->load(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V

    :cond_0
    return-void
.end method
