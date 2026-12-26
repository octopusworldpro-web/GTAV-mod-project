.class Lcom/thegwchr/fuzzy/SocialWatcher$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialWatcher;->poll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

.field final synthetic val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialWatcher;Lcom/thegwchr/fuzzy/GwscClient;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialWatcher$3;->val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher$3;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 2

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialWatcher$3;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$100(Lcom/thegwchr/fuzzy/SocialWatcher;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialWatcher$3;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$300(Lcom/thegwchr/fuzzy/SocialWatcher;)Landroid/os/Handler;

    move-result-object p2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/SocialWatcher$3;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$200(Lcom/thegwchr/fuzzy/SocialWatcher;)Ljava/lang/Runnable;

    move-result-object p3

    if-nez p1, :cond_1

    const-wide/32 v0, 0xea60

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x4e20

    :goto_0
    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    if-eqz p1, :cond_2

    iget-object p2, p0, Lcom/thegwchr/fuzzy/SocialWatcher$3;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$600(Lcom/thegwchr/fuzzy/SocialWatcher;Lorg/json/JSONObject;)V

    :cond_2
    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher$3;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher$3;->val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$700(Lcom/thegwchr/fuzzy/SocialWatcher;Lcom/thegwchr/fuzzy/GwscClient;)V

    :cond_3
    :goto_1
    return-void
.end method
