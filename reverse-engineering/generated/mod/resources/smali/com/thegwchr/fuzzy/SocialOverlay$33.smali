.class Lcom/thegwchr/fuzzy/SocialOverlay$33;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->buildSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$state:Landroid/widget/TextView;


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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$33;->val$state:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$33;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$33;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialToasts;->enabled(Landroid/content/Context;)Z

    move-result v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$33;->val$state:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->ON_UPPER:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->OFF_UPPER:[Ljava/lang/String;

    :goto_0
    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$33;->val$state:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const v0, -0xc13092

    goto :goto_1

    :cond_1
    const v0, -0x636364

    :goto_1
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
