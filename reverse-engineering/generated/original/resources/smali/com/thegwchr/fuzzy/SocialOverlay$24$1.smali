.class Lcom/thegwchr/fuzzy/SocialOverlay$24$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$Choice;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay$24;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SocialOverlay$24;

.field final synthetic val$rockstarId:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay$24;I)V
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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24$1;->val$rockstarId:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$24;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public chosen(I)V
    .locals 1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$24;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/SocialOverlay$24;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24$1;->val$rockstarId:I

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2500(Lcom/thegwchr/fuzzy/SocialOverlay;IZ)V

    :cond_0
    return-void
.end method
