.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->showMessageBox(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$answered:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$buttons:[Ljava/lang/String;

.field final synthetic val$choice:[I

.field final synthetic val$defaultButton:I

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$taken:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/util/concurrent/CountDownLatch;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$taken:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$answered:Ljava/util/concurrent/CountDownLatch;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$title:Ljava/lang/String;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$message:Ljava/lang/String;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$buttons:[Ljava/lang/String;

    iput p7, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$defaultButton:I

    iput-object p8, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$choice:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$taken:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$title:Ljava/lang/String;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$message:Ljava/lang/String;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$buttons:[Ljava/lang/String;

    iget v5, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$defaultButton:I

    iget-object v6, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$choice:[I

    iget-object v7, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$answered:Ljava/util/concurrent/CountDownLatch;

    invoke-static/range {v1 .. v7}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$900(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I[ILjava/util/concurrent/CountDownLatch;)V

    return-void

    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$12;->val$answered:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
