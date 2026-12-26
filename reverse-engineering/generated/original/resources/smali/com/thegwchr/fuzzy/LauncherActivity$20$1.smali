.class Lcom/thegwchr/fuzzy/LauncherActivity$20$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity$20;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/LauncherActivity$20;

.field final synthetic val$current:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity$20;Ljava/io/File;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20$1;->val$current:Ljava/io/File;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$20;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$20;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/LauncherActivity$20;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$20$1;->val$current:Ljava/io/File;

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2000(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/io/File;)V

    return-void
.end method
