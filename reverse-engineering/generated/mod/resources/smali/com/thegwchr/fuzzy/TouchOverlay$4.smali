.class Lcom/thegwchr/fuzzy/TouchOverlay$4;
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

.field final synthetic val$control:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

.field final synthetic val$size:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$size:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$control:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$300(Lcom/thegwchr/fuzzy/TouchOverlay;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$size:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    invoke-virtual {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$size:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$500(Lcom/thegwchr/fuzzy/TouchOverlay;)F

    move-result v2

    const v3, 0x3f19999a    # 0.6f

    sub-float/2addr v2, v3

    const v3, 0x3f99999a    # 1.2f

    div-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->setFraction(F)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$control:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->label:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$300(Lcom/thegwchr/fuzzy/TouchOverlay;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$600(Lcom/thegwchr/fuzzy/TouchOverlay;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SELECT_CONTROL:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$size:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->label:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SIZE_PCT:[Ljava/lang/String;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$4;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$500(Lcom/thegwchr/fuzzy/TouchOverlay;)F

    move-result p0

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_2
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SIZE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_2
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
