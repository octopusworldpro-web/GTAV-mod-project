.class public final synthetic Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Landroid/net/Uri;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lambda$importFile$17$com-thegwchr-fuzzy-NSLauncherModManager(Landroid/net/Uri;I)V

    return-void
.end method
