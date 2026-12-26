.class Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GtaFrontend$Row;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$background:I

.field final synthetic val$fromBackground:I

.field final synthetic val$fromText:I

.field final synthetic val$mix:Landroid/animation/ArgbEvaluator;

.field final synthetic val$text:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/animation/ArgbEvaluator;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$mix:Landroid/animation/ArgbEvaluator;

    iput p3, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$fromBackground:I

    iput p4, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$background:I

    iput p5, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$fromText:I

    iput p6, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$text:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->this$0:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->this$0:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$mix:Landroid/animation/ArgbEvaluator;

    iget v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$fromBackground:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$background:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$mix:Landroid/animation/ArgbEvaluator;

    iget v3, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$fromText:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row$1;->val$text:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v2, p1, v3, p0}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->access$000(Lcom/thegwchr/fuzzy/GtaFrontend$Row;II)V

    return-void
.end method
