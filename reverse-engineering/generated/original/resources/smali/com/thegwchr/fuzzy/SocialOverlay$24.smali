.class Lcom/thegwchr/fuzzy/SocialOverlay$24;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;->paintProfile(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$blocked:Z

.field final synthetic val$nickname:Ljava/lang/String;

.field final synthetic val$rockstarId:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;ZILjava/lang/String;)V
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

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->val$blocked:Z

    iput p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->val$rockstarId:I

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->val$nickname:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->val$blocked:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->val$rockstarId:I

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2500(Lcom/thegwchr/fuzzy/SocialOverlay;IZ)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2400(Lcom/thegwchr/fuzzy/SocialOverlay;)Landroid/app/Activity;

    move-result-object v1

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BLOCK_CONFIRM:[Ljava/lang/String;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->val$nickname:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BLOCK:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "A"

    const-string v2, "B"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/thegwchr/fuzzy/SocialOverlay$24$1;

    iget v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$24;->val$rockstarId:I

    invoke-direct {v6, p0, v0}, Lcom/thegwchr/fuzzy/SocialOverlay$24$1;-><init>(Lcom/thegwchr/fuzzy/SocialOverlay$24;I)V

    const-string v2, "Social Club"

    invoke-static/range {v1 .. v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->warning(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/String;Lcom/thegwchr/fuzzy/GtaFrontend$Choice;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method
