.class Lcom/thegwchr/fuzzy/SocialOverlay$32$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay$32;->done(Lorg/json/JSONObject;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SocialOverlay$32;

.field final synthetic val$face:Landroid/widget/TextView;

.field final synthetic val$preset:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay$32;ILandroid/widget/TextView;)V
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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32$1;->val$preset:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32$1;->val$face:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "preset"

    iget v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32$1;->val$preset:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$32;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/SocialOverlay$32;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$100(Lcom/thegwchr/fuzzy/SocialOverlay;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/SocialOverlay$32$1$1;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$32$1;->val$face:Landroid/widget/TextView;

    invoke-direct {v1, p0, v2}, Lcom/thegwchr/fuzzy/SocialOverlay$32$1$1;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay$32$1;Landroid/widget/TextView;)V

    const-string p0, "POST"

    const-string v2, "/me/avatar/preset"

    invoke-virtual {v0, p0, v2, p1, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method
