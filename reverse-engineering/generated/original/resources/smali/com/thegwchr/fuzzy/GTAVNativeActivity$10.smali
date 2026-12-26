.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->openSocial(ILjava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$argument:Ljava/lang/String;

.field final synthetic val$page:I


# direct methods
.method constructor <init>(ILcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$page:I

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$argument:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$page:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    iget-object v3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$argument:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$argument:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    new-instance v0, Lcom/thegwchr/fuzzy/SocialOverlay;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iget v2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$page:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$10;->val$argument:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p0}, Lcom/thegwchr/fuzzy/SocialOverlay;-><init>(Landroid/app/Activity;ILjava/lang/String;)V

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->show()V

    return-void
.end method
