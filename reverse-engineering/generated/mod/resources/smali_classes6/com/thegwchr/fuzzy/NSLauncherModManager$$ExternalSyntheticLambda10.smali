.class public final synthetic Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/Exception;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda10;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda10;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda10;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda10;->f$1:Ljava/lang/Exception;

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lambda$confirmDelete$24$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/Exception;)V

    return-void
.end method
