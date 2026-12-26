.class Lcom/thegwchr/fuzzy/SocialOverlay$46$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay$46;->done(Lorg/json/JSONObject;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SocialOverlay$46;

.field final synthetic val$chosen:Ljava/util/List;

.field final synthetic val$f:Lorg/json/JSONObject;

.field final synthetic val$pick:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay$46;Lorg/json/JSONObject;Ljava/util/List;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->val$f:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->val$chosen:Ljava/util/List;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->val$pick:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$46;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->val$f:Lorg/json/JSONObject;

    const-string v0, "rockstarId"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->val$chosen:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->val$chosen:Ljava/util/List;

    if-nez v0, :cond_0

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :goto_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->val$pick:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_1

    const-string v0, "\u25a0  "

    goto :goto_1

    :cond_1
    const-string v0, "\u25a1  "

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$46$1;->val$f:Lorg/json/JSONObject;

    const-string v0, "nickname"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
