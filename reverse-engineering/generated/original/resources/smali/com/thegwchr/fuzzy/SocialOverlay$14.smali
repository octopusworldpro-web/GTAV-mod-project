.class Lcom/thegwchr/fuzzy/SocialOverlay$14;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->friendRow(Lorg/json/JSONObject;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$rockstarId:I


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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$14;->val$rockstarId:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$14;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$14;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$14;->val$rockstarId:I

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1702(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$14;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1100(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$14;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$14;->val$rockstarId:I

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1800(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    return-void
.end method
