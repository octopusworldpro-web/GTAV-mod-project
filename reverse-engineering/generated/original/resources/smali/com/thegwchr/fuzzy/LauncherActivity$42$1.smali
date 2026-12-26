.class Lcom/thegwchr/fuzzy/LauncherActivity$42$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity$42;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/LauncherActivity$42;

.field final synthetic val$reload:Z

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity$42;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;->val$text:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;->val$reload:Z

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$42;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$42;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/LauncherActivity$42;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;->val$text:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;->val$reload:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$42;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$42;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    :cond_0
    return-void
.end method
