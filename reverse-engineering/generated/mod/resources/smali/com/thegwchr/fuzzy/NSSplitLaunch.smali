.class public final Lcom/thegwchr/fuzzy/NSSplitLaunch;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final sandbox:Z

.field private final view:Lcom/thegwchr/fuzzy/NSSplitLanding;


# direct methods
.method public constructor <init>(Lcom/thegwchr/fuzzy/NSSplitLanding;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSSplitLaunch;->view:Lcom/thegwchr/fuzzy/NSSplitLanding;

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/NSSplitLaunch;->sandbox:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitLaunch;->view:Lcom/thegwchr/fuzzy/NSSplitLanding;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/NSSplitLaunch;->sandbox:Z

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/NSSplitLanding;->launchSelected(Z)V

    return-void
.end method
