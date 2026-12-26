.class Lcom/thegwchr/fuzzy/LauncherActivity$16;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->chooseGameLocation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$16;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    if-nez p2, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$16;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/GameFolders;->use(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$16;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1600(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$16;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1700(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$16;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1800(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void

    :cond_1
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$16;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1900(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
