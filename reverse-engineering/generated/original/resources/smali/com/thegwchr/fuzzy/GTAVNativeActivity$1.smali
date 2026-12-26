.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$000(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Lcom/thegwchr/fuzzy/TouchOverlay;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$000(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Lcom/thegwchr/fuzzy/TouchOverlay;

    move-result-object v0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->isEditorOpen()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$000(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Lcom/thegwchr/fuzzy/TouchOverlay;

    move-result-object v0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/TouchOverlay;->showEditor()V

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$1;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$100(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
