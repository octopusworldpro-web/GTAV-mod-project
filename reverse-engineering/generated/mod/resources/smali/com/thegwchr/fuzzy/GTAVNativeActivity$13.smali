.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->showMissingPackWarning(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$answered:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$filename:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;->val$filename:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;->val$answered:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->MISSING_PACK_TITLE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->MISSING_PACK_BODY:[Ljava/lang/String;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;->val$filename:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->answerGlyphs(I)[Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13$1;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;->val$answered:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v5, p0, v6}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13$1;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;Ljava/util/concurrent/CountDownLatch;)V

    invoke-static/range {v0 .. v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->warning(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/String;Lcom/thegwchr/fuzzy/GtaFrontend$Choice;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    new-instance v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13$2;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;->val$answered:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, p0, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity$13$2;-><init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity$13;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
