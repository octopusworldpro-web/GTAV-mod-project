.class Lcom/thegwchr/fuzzy/TouchOverlay$6;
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

.field final synthetic val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

.field final synthetic val$size:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$6;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/TouchOverlay$6;->val$size:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$6;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(FZ)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$6;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$300(Lcom/thegwchr/fuzzy/TouchOverlay;)I

    move-result v0

    if-gez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$6;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/high16 v1, 0x42f00000    # 120.0f

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    const v2, 0x3f19999a    # 0.6f

    add-float/2addr p1, v2

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$502(Lcom/thegwchr/fuzzy/TouchOverlay;F)F

    iget-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$6;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$700(Lcom/thegwchr/fuzzy/TouchOverlay;Z)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$6;->val$size:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->label:Landroid/widget/TextView;

    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->SIZE_PCT:[Ljava/lang/String;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$6;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$500(Lcom/thegwchr/fuzzy/TouchOverlay;)F

    move-result p0

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
