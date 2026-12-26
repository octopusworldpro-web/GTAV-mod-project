.class Lcom/thegwchr/fuzzy/TouchOverlay$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;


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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$8;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$8;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(I)V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$8;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$200(Lcom/thegwchr/fuzzy/TouchOverlay;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "steering_buttons"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    int-to-float v4, p1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x7

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    iget-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$8;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$302(Lcom/thegwchr/fuzzy/TouchOverlay;I)I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$8;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$400(Lcom/thegwchr/fuzzy/TouchOverlay;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
