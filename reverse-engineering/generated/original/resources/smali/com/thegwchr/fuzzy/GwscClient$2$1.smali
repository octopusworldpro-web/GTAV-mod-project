.class Lcom/thegwchr/fuzzy/GwscClient$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GwscClient$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/GwscClient$2;

.field final synthetic val$approval:Z

.field final synthetic val$callback:Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;

.field final synthetic val$code:I

.field final synthetic val$err:Ljava/lang/String;

.field final synthetic val$r:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GwscClient$2;Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;Lorg/json/JSONObject;Ljava/lang/String;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$callback:Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$r:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$err:Ljava/lang/String;

    iput p5, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$code:I

    iput-boolean p6, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$approval:Z

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->this$1:Lcom/thegwchr/fuzzy/GwscClient$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$callback:Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$r:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$err:Ljava/lang/String;

    iget v3, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$code:I

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/GwscClient$2$1;->val$approval:Z

    invoke-interface {v0, v1, v2, v3, p0}, Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;->done(Lorg/json/JSONObject;Ljava/lang/String;IZ)V

    return-void
.end method
