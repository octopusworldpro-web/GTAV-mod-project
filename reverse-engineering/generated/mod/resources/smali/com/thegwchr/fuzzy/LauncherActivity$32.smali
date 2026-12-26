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
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$both:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$category:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-boolean v2, v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-nez v2, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    array-length v4, v0

    :goto_0
    if-ge v2, v4, :cond_2

    aget-object v5, v0, v2

    const/4 v6, 0x0

    if-ne v5, v1, :cond_1

    const/4 v6, 0x1

    move v3, v2

    :cond_1
    invoke-virtual {v5, v6}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$settingsContent:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v4, :cond_5

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_4

    const/16 v6, 0x8

    if-ne v2, v3, :cond_3

    const/4 v6, 0x0

    :cond_3
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$32;->val$description:Landroid/widget/TextView;

    const/4 v2, 0x2

    if-ne v3, v2, :cond_6

    const-string v1, "Back up or restore Story and Sandbox saves separately."

    goto :goto_3

    :cond_6
    if-eqz v3, :cond_7

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->DESC_RUN:[Ljava/lang/String;

    goto :goto_2

    :cond_7
    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_NOTE:[Ljava/lang/String;

    :goto_2
    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
