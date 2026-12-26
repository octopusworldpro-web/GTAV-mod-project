.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$3;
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$3;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$3;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$300()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->hasPointerCapture()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->requestPointerCapture()V

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->hasPointerCapture()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->releasePointerCapture()V

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$3;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$100(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
