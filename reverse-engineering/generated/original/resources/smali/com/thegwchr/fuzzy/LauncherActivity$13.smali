.class Lcom/thegwchr/fuzzy/LauncherActivity$13;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->hint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$back:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/Runnable;)V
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

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$13;->val$back:Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$13;->val$action:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$13;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-boolean p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$13;->val$back:Z

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->back()V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V

    :goto_0
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$13;->val$action:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
