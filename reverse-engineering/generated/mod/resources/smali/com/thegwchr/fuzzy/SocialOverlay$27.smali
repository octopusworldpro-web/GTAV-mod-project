.class Lcom/thegwchr/fuzzy/SocialOverlay$27;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->addFriend(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$nickname:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->val$nickname:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object p3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->REQUEST_SENT:[Ljava/lang/String;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->val$nickname:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-static {p3, p2}, Lcom/thegwchr/fuzzy/SocialToasts;->notice(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$800(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$800(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/EditText;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$800(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/EditText;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$500(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1700(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p1

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$27;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1700(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1800(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    :cond_2
    return-void
.end method
