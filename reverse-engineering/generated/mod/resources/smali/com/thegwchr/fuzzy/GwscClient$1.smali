.class Lcom/thegwchr/fuzzy/GwscClient$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GwscClient;

.field final synthetic val$callback:Lcom/thegwchr/fuzzy/GwscClient$Callback;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GwscClient;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GwscClient$1;->val$callback:Lcom/thegwchr/fuzzy/GwscClient$Callback;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GwscClient$1;->this$0:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;IZ)V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GwscClient$1;->val$callback:Lcom/thegwchr/fuzzy/GwscClient$Callback;

    invoke-interface {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/GwscClient$Callback;->done(Lorg/json/JSONObject;Ljava/lang/String;I)V

    return-void
.end method
