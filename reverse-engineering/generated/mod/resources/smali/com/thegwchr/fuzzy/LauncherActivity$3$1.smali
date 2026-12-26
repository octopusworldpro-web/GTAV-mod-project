.class Lcom/thegwchr/fuzzy/LauncherActivity$3$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

.field final synthetic val$report:Lcom/thegwchr/fuzzy/CrashReport$Found;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity$3;Lcom/thegwchr/fuzzy/CrashReport$Found;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->val$report:Lcom/thegwchr/fuzzy/CrashReport$Found;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/LauncherActivity$3;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$202(Lcom/thegwchr/fuzzy/LauncherActivity;Z)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->val$report:Lcom/thegwchr/fuzzy/CrashReport$Found;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/LauncherActivity$3;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/LauncherActivity$3;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$302(Lcom/thegwchr/fuzzy/LauncherActivity;J)J

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/LauncherActivity$3;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->val$report:Lcom/thegwchr/fuzzy/CrashReport$Found;

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$400(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/CrashReport$Found;)V

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/LauncherActivity$3;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$300(Lcom/thegwchr/fuzzy/LauncherActivity;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/LauncherActivity$3;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/LauncherActivity$3;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$3$1$1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$3$1$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$3$1;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
