.class Lcom/thegwchr/fuzzy/SocialOverlay$30;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->claim(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$done:Ljava/lang/String;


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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$30;->val$done:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$30;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$30;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$400(Lcom/thegwchr/fuzzy/SocialOverlay;)I

    move-result p3

    const/4 v0, 0x3

    if-eq p3, v0, :cond_0

    return-void

    :cond_0
    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$30;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3000(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/TextView;

    move-result-object p3

    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$30;->val$done:Ljava/lang/String;

    :cond_1
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$30;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object p1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$30;->val$done:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/SocialToasts;->notice(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$30;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3500(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    return-void
.end method
