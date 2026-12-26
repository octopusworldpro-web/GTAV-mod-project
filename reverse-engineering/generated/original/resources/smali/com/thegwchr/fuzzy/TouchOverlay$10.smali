.class Lcom/thegwchr/fuzzy/TouchOverlay$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;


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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$10;->val$gyroSize:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/TouchOverlay$10;->val$gameActivity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$10;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(FZ)V
    .locals 3

    const/high16 v0, 0x40f80000    # 7.75f

    mul-float/2addr p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v0

    const/high16 v1, 0x3e800000    # 0.25f

    add-float/2addr p1, v1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$10;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$200(Lcom/thegwchr/fuzzy/TouchOverlay;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "gyro_sensitivity"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$10;->val$gyroSize:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->label:Landroid/widget/TextView;

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->GYRO_SENS:[Ljava/lang/String;

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$10;->val$gameActivity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->refreshGyro()V

    :cond_0
    return-void
.end method
