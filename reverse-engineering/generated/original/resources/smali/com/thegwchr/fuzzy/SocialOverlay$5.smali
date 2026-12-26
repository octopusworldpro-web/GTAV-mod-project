.class Lcom/thegwchr/fuzzy/SocialOverlay$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;-><init>(Landroid/app/Activity;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;Landroid/app/Activity;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialOverlay$5;->val$activity:Landroid/app/Activity;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$5;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$5;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$300(Lcom/thegwchr/fuzzy/SocialOverlay;)Lcom/thegwchr/fuzzy/GwscEvents$Listener;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GwscEvents;->remove(Lcom/thegwchr/fuzzy/GwscEvents$Listener;)V

    const/4 p1, 0x0

    sput p1, Lcom/thegwchr/fuzzy/SocialOverlay;->openConversation:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$5;->val$activity:Landroid/app/Activity;

    instance-of p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->overlayClosed()V

    :cond_0
    return-void
.end method
