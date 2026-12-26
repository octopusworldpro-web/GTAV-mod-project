.class Lcom/thegwchr/fuzzy/LauncherActivity$81;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$81;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$81;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1200(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$81;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4300(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$81;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$6900(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7000(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    :cond_1
    return-void
.end method
