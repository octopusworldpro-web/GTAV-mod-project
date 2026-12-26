.class Lcom/thegwchr/fuzzy/LauncherActivity$91;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->friendRow(Lorg/json/JSONObject;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$nickname:Ljava/lang/String;

.field final synthetic val$rockstarId:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$91;->val$nickname:Ljava/lang/String;

    iput p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$91;->val$rockstarId:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$91;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$91;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->REMOVE_TITLE:[Ljava/lang/String;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$91;->val$nickname:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$2200(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p1

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->REMOVE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$91$1;

    iget v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$91;->val$rockstarId:I

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$91;->val$nickname:Ljava/lang/String;

    invoke-direct {v1, p0, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity$91$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity$91;ILjava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    const/4 p0, 0x1

    return p0
.end method
