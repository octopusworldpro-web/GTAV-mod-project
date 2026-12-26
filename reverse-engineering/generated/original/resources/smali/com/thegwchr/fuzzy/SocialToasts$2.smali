.class Lcom/thegwchr/fuzzy/SocialToasts$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialToasts;->next()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialToasts;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialToasts;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialToasts$2;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialToasts$2;->this$0:Lcom/thegwchr/fuzzy/SocialToasts;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialToasts;->access$100(Lcom/thegwchr/fuzzy/SocialToasts;)V

    return-void
.end method
