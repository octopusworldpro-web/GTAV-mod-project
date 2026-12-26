.class Lcom/thegwchr/fuzzy/SocialWatcher$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/SocialWatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialWatcher;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialWatcher;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher$1;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher$1;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$000(Lcom/thegwchr/fuzzy/SocialWatcher;)V

    return-void
.end method
