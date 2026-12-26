.class final Lcom/thegwchr/fuzzy/NSSplitExit;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSSplitExit;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSSplitExit;->a:Landroid/app/Activity;

    check-cast v0, Lcom/thegwchr/fuzzy/LauncherActivity;

    new-instance v1, Lcom/thegwchr/fuzzy/NSExitGameClick;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/NSExitGameClick;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lcom/thegwchr/fuzzy/NSExitGameClick;->onClick(Landroid/view/View;)V

    return-void
.end method
