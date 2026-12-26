.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->registerBackAsEscape()V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$5;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackInvoked()V
    .locals 4

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$500(Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$5;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$100(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$5$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$5$1;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity$5;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
