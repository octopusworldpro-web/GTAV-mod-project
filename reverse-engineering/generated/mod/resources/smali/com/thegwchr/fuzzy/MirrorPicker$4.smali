.class Lcom/thegwchr/fuzzy/MirrorPicker$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/MirrorPicker;->show(Landroid/app/Activity;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$onChosen:Ljava/lang/Runnable;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;

.field final synthetic val$results:Ljava/util/List;

.field final synthetic val$selected:[I

.field final synthetic val$testing:[Z


# direct methods
.method constructor <init>([I[ZLjava/util/List;Landroid/content/SharedPreferences;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$selected:[I

    iput-object p2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$testing:[Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$results:Ljava/util/List;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$dialog:Landroid/app/Dialog;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$onChosen:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$selected:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$testing:[Z

    aget-boolean v1, v2, v1

    if-nez v1, :cond_1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$results:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$results:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/Origins$Mirror;

    iget v1, v1, Lcom/thegwchr/fuzzy/Origins$Mirror;->state:I

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$results:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/Origins$Mirror;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/Origins$Mirror;->url:Ljava/net/URL;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Origins;->choose(Ljava/net/URL;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$results:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/Origins$Mirror;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/Origins$Mirror;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "picked"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$4;->val$onChosen:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_1
    :goto_0
    return-void
.end method
