.class Lcom/thegwchr/fuzzy/LauncherActivity$20;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->browseGameLocation(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$current:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->val$current:Ljava/io/File;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1700(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->val$current:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->val$current:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->val$current:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->GAME_LOCATION:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2200(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p1

    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherActivity$20$1;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->val$current:Ljava/io/File;

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$20$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$20;Ljava/io/File;)V

    invoke-virtual {p1, p2, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void

    :cond_1
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->val$current:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/GameFolders;->use(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1600(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void

    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->DATA_UNAVAILABLE:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
