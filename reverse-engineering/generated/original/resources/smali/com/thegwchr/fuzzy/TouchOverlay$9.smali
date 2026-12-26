.class Lcom/thegwchr/fuzzy/TouchOverlay$9;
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

.field final synthetic val$gameActivity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$gyroSize:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$9;->val$gyroSize:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/TouchOverlay$9;->val$gameActivity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$9;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(I)V
    .locals 5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$9;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$200(Lcom/thegwchr/fuzzy/TouchOverlay;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    const-string v4, "gyro_aim"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$9;->val$gyroSize:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    if-ne p1, v2, :cond_1

    move v1, v2

    :cond_1
    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$9;->val$gameActivity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->refreshGyro()V

    return-void
.end method
