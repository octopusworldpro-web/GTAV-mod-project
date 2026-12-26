.class Lcom/thegwchr/fuzzy/SocialToasts$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialToasts;->show(ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialToasts;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$kind:I

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialToasts;ILjava/lang/String;Ljava/lang/String;)V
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

    iput p2, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->val$kind:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->val$title:Ljava/lang/String;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->val$body:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialToasts;->access$000(Lcom/thegwchr/fuzzy/SocialToasts;)Ljava/util/ArrayDeque;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialToasts;->access$000(Lcom/thegwchr/fuzzy/SocialToasts;)Ljava/util/ArrayDeque;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/SocialToasts;->access$000(Lcom/thegwchr/fuzzy/SocialToasts;)Ljava/util/ArrayDeque;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/SocialToasts$Toast;

    iget v2, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->val$kind:I

    iget-object v3, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->val$title:Ljava/lang/String;

    const-string v4, ""

    if-nez v3, :cond_1

    move-object v3, v4

    :cond_1
    iget-object v5, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->val$body:Ljava/lang/String;

    if-nez v5, :cond_2

    goto :goto_0

    :cond_2
    move-object v4, v5

    :goto_0
    invoke-direct {v1, v2, v3, v4}, Lcom/thegwchr/fuzzy/SocialToasts$Toast;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialToasts$1;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialToasts;->access$100(Lcom/thegwchr/fuzzy/SocialToasts;)V

    return-void
.end method
