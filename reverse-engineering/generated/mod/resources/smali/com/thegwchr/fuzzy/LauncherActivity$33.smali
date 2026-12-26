.class Lcom/thegwchr/fuzzy/LauncherActivity$33;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$content:Landroid/widget/LinearLayout;

.field final synthetic val$description:Landroid/widget/TextView;

.field final synthetic val$pageRows:Ljava/util/List;

.field final synthetic val$runsContent:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$content:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$pageRows:Ljava/util/List;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$description:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$runsContent:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lcom/thegwchr/fuzzy/GtaFrontend;->activeColumn()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$content:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    if-eqz v0, :cond_1

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const v3, 0x3f0ccccd    # 0.55f

    :goto_1
    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0x8c

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$pageRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-boolean v3, v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-eqz v3, :cond_2

    invoke-virtual {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$description:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$content:Landroid/widget/LinearLayout;

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    const-string p0, "Back up or restore Story and Sandbox saves separately."

    goto :goto_3

    :cond_4
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$33;->val$runsContent:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_5

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_RUN:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_5
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_NOTE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_3
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    return-void
.end method
