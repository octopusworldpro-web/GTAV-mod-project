.class Lcom/thegwchr/fuzzy/SocialOverlay$18;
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


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$18;->val$nickname:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$18;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$18;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$18;->val$nickname:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$900(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;)V

    return-void
.end method
