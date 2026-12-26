.class Lcom/thegwchr/fuzzy/LauncherActivity$101;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->editCommandLine()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$editor:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/EditText;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$101;->val$editor:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$101;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$101;->val$editor:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$101;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9100(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$101;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9100(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$101;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9100(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/io/File;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9200(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    :goto_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$101;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    if-eqz p1, :cond_3

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->SAVED:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->SAVE_FAILED:[Ljava/lang/String;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9100(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/io/File;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_2
    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$101;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3300(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
