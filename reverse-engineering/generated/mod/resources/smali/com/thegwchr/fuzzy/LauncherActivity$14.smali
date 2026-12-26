.class Lcom/thegwchr/fuzzy/LauncherActivity$14;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->buildAccountChip()Landroid/view/View;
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$14;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$14;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1200(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$14;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1300(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$1400(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
