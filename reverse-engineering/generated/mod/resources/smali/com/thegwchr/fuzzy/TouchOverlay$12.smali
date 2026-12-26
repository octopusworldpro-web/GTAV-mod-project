.class Lcom/thegwchr/fuzzy/TouchOverlay$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$12;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$12;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 6

    iget-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$12;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$700(Lcom/thegwchr/fuzzy/TouchOverlay;Z)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$12;->val$preview:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/TouchOverlay;->stop()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    iget-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$12;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$1002(Lcom/thegwchr/fuzzy/TouchOverlay;Z)Z

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$12;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/TouchOverlay;->access$1102(Lcom/thegwchr/fuzzy/TouchOverlay;Landroid/app/Dialog;)Landroid/app/Dialog;

    return-void
.end method
