.class Lcom/thegwchr/fuzzy/SocialOverlay$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->chip(Ljava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$which:I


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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$11;->val$which:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$11;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$11;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$11;->val$which:I

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1502(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$11;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1100(Lcom/thegwchr/fuzzy/SocialOverlay;)V

    return-void
.end method
