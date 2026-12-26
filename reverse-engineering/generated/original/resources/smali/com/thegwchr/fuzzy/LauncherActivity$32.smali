.class Lcom/thegwchr/fuzzy/LauncherActivity$32;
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

.field final synthetic val$both:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$category:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$description:Landroid/widget/TextView;

.field final synthetic val$runsCategory:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$runsContent:Landroid/widget/LinearLayout;

.field final synthetic val$scroll:Landroid/widget/ScrollView;

.field final synthetic val$settingsContent:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$category:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$both:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$runsCategory:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$runsContent:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$settingsContent:Landroid/widget/LinearLayout;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$scroll:Landroid/widget/ScrollView;

    iput-object p8, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$description:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$category:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-boolean v0, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$both:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_2

    aget-object v5, v0, v3

    iget-object v6, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$category:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-ne v5, v6, :cond_1

    goto :goto_1

    :cond_1
    move v4, v2

    :goto_1
    invoke-virtual {v5, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$category:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$runsCategory:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-ne v0, v1, :cond_3

    move v0, v4

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$runsContent:Landroid/widget/LinearLayout;

    goto :goto_3

    :cond_4
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$settingsContent:Landroid/widget/LinearLayout;

    :goto_3
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_4

    :cond_5
    move v4, v2

    :goto_4
    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$settingsContent:Landroid/widget/LinearLayout;

    const/16 v5, 0x8

    if-eqz v0, :cond_6

    move v6, v5

    goto :goto_5

    :cond_6
    move v6, v2

    :goto_5
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$runsContent:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    move v5, v2

    :cond_7
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    if-eqz v4, :cond_8

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0x8c

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_8
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$description:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->DESC_RUN:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_9
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_NOTE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
