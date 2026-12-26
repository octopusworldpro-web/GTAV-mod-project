.class Lcom/thegwchr/fuzzy/LauncherActivity$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$8;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    new-instance v0, Lcom/thegwchr/fuzzy/NSExitButtonInstall;

    invoke-direct {v0, p1}, Lcom/thegwchr/fuzzy/NSExitButtonInstall;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance p0, Landroid/os/Handler;

    invoke-direct {p0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$8;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$900(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
