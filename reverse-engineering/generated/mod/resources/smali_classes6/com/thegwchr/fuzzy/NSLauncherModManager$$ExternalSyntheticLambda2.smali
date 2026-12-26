.class public final synthetic Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;ZLandroid/app/AlertDialog;Landroid/widget/Button;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;->f$1:Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;->f$3:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;->f$1:Z

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda2;->f$3:Landroid/widget/Button;

    invoke-virtual {v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lambda$editModels$8$com-thegwchr-fuzzy-NSLauncherModManager(ZLandroid/app/AlertDialog;Landroid/widget/Button;)V

    return-void
.end method
