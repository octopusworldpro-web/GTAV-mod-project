.class final Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;
.super Lcom/thegwchr/fuzzy/GtaFrontend$Row;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GtaFrontend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OptionRow"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;
    }
.end annotation


# instance fields
.field private index:I

.field listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

.field private final options:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->options:[Ljava/lang/String;

    array-length p1, p3

    add-int/lit8 p1, p1, -0x1

    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->index:I

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->refresh()V

    return-void
.end method


# virtual methods
.method handle(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    const/4 p1, -0x1

    goto :goto_0

    :cond_1
    move p1, v1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->step(I)V

    return v1
.end method

.method index()I
    .locals 0

    iget p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->index:I

    return p0
.end method

.method refresh()V
    .locals 3

    invoke-super {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->refresh()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->options:[Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2039  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->options:[Ljava/lang/String;

    iget p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->index:I

    aget-object p0, v2, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "  \u203a"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->options:[Ljava/lang/String;

    iget p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->index:I

    aget-object p0, v1, p0

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method setIndex(I)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->options:[Ljava/lang/String;

    array-length v1, v0

    rem-int/2addr p1, v1

    array-length v1, v0

    add-int/2addr p1, v1

    array-length v0, v0

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->index:I

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->refresh()V

    return-void
.end method

.method step(I)V
    .locals 1

    iget v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->index:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->setIndex(I)V

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    if-eqz p1, :cond_0

    iget p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->index:I

    invoke-interface {p1, p0}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;->changed(I)V

    :cond_0
    return-void
.end method
