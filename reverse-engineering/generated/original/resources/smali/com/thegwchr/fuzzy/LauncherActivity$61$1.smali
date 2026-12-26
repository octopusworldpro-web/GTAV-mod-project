.class Lcom/thegwchr/fuzzy/LauncherActivity$61$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity$61;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/LauncherActivity$61;

.field final synthetic val$back:Landroid/widget/ImageView;

.field final synthetic val$front:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity$61;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->val$back:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->val$front:Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$61;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$61;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4900(Lcom/thegwchr/fuzzy/LauncherActivity;)[Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->val$back:Landroid/widget/ImageView;

    aput-object v1, p1, v0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$61;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4900(Lcom/thegwchr/fuzzy/LauncherActivity;)[Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->val$front:Landroid/widget/ImageView;

    aput-object v1, p1, v0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$61;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/LauncherActivity$61;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$61$1;->val$back:Landroid/widget/ImageView;

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5000(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/ImageView;)V

    return-void
.end method
