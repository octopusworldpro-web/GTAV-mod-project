.class Lcom/thegwchr/fuzzy/SocialOverlay$29$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay$29;->done(Lorg/json/JSONObject;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/SocialOverlay$29;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay$29;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29$2;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29$2;->this$1:Lcom/thegwchr/fuzzy/SocialOverlay$29;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$29;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->STARTER_CLAIMED:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/starterpack"

    invoke-static {p0, v1, v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$3300(Lcom/thegwchr/fuzzy/SocialOverlay;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
