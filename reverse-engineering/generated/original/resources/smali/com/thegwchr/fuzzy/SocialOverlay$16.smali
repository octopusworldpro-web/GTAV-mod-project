.class Lcom/thegwchr/fuzzy/SocialOverlay$16;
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

.field final synthetic val$nickname:Ljava/lang/String;

.field final synthetic val$rockstarId:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;ILjava/lang/String;)V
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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$16;->val$rockstarId:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialOverlay$16;->val$nickname:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$16;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$16;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget v1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$16;->val$rockstarId:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$16;->val$nickname:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$2200(Lcom/thegwchr/fuzzy/SocialOverlay;ILjava/lang/String;)V

    return-void
.end method
