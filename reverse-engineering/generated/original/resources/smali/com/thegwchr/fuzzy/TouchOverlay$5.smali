.class Lcom/thegwchr/fuzzy/TouchOverlay$5;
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$5;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$5;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(I)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$5;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$700(Lcom/thegwchr/fuzzy/TouchOverlay;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$5;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$800()[I

    move-result-object v1

    aget p1, v1, p1

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$102(Lcom/thegwchr/fuzzy/TouchOverlay;I)I

    iget-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$5;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$302(Lcom/thegwchr/fuzzy/TouchOverlay;I)I

    iget-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$5;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$902(Lcom/thegwchr/fuzzy/TouchOverlay;I)I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$5;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$400(Lcom/thegwchr/fuzzy/TouchOverlay;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
