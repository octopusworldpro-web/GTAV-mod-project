.class public final synthetic Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

.field public final synthetic f$1:Landroid/widget/Button;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Landroid/widget/Button;ZLandroid/app/AlertDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;->f$1:Landroid/widget/Button;

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;->f$2:Z

    iput-object p4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;->f$1:Landroid/widget/Button;

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;->f$2:Z

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda18;->f$3:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lambda$editModels$9$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/widget/Button;ZLandroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
