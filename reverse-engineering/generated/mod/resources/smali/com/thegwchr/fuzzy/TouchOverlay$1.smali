.class Lcom/thegwchr/fuzzy/TouchOverlay$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/TouchOverlay;->showEditor()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

.field final synthetic val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$1;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$1;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$1;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$100(Lcom/thegwchr/fuzzy/TouchOverlay;)I

    move-result v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$1;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$200(Lcom/thegwchr/fuzzy/TouchOverlay;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$1;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$200(Lcom/thegwchr/fuzzy/TouchOverlay;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/TouchOverlay$1;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$100(Lcom/thegwchr/fuzzy/TouchOverlay;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$1;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$302(Lcom/thegwchr/fuzzy/TouchOverlay;I)I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$1;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$400(Lcom/thegwchr/fuzzy/TouchOverlay;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
