.class Lcom/thegwchr/fuzzy/UpdateActivity$9$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/UpdateActivity$9;

.field final synthetic val$found:Z

.field final synthetic val$prepared:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity$9;ZZ)V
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

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->val$found:Z

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->val$prepared:Z

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$9;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$9;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->val$found:Z

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$902(Lcom/thegwchr/fuzzy/UpdateActivity;Z)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$9;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$9;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$000(Lcom/thegwchr/fuzzy/UpdateActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$9;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/UpdateActivity$9;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->val$prepared:Z

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1002(Lcom/thegwchr/fuzzy/UpdateActivity;Z)Z

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9$1;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$9;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$9;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1100(Lcom/thegwchr/fuzzy/UpdateActivity;)V

    :cond_0
    return-void
.end method
