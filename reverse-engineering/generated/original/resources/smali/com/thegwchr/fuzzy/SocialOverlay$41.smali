.class Lcom/thegwchr/fuzzy/SocialOverlay$41;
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

.field final synthetic val$rid:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;I)V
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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$41;->val$rid:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$41;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$41;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$41;->val$rid:I

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1702(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$41;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$402(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    sput v1, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$41;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3800(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$41;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3900(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$41;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$4000(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    return-void
.end method
