.class Lcom/thegwchr/fuzzy/SocialOverlay$23$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$Choice;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SocialOverlay$23;

.field final synthetic val$nickname:Ljava/lang/String;

.field final synthetic val$rockstarId:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay$23;ILjava/lang/String;)V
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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$23$1;->val$rockstarId:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$23$1;->val$nickname:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$23$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public chosen(I)V
    .locals 2

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$23$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$23;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/SocialOverlay$23;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1702(Lcom/thegwchr/fuzzy/SocialOverlay;I)I

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$23$1;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$23;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/SocialOverlay$23;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/friends/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$23$1;->val$rockstarId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->REMOVED:[Ljava/lang/String;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$23$1;->val$nickname:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "DELETE"

    invoke-static {p1, v1, v0, p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$1600(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
