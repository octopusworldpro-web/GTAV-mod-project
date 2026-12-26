.class Lcom/thegwchr/fuzzy/GtaFrontend$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$glyph:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$2;->val$glyph:Ljava/lang/String;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$2;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const-string p1, "B"

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$2;->val$glyph:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->back()V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V

    :goto_0
    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$2;->val$action:Ljava/lang/Runnable;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
