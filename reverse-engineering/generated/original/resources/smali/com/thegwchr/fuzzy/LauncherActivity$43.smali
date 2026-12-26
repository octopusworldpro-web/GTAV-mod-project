.class Lcom/thegwchr/fuzzy/LauncherActivity$43;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->buildCustomGraphics()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$lodValues:[Ljava/lang/String;

.field final synthetic val$pcRows:Landroid/widget/LinearLayout;

.field final synthetic val$saveLod:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;Landroid/widget/LinearLayout;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$43;->val$saveLod:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$43;->val$pcRows:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$43;->val$lodValues:[Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$43;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(I)V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$43;->val$saveLod:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    invoke-interface {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;->changed(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$43;->val$pcRows:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$43;->val$lodValues:[Ljava/lang/String;

    aget-object p0, p0, p1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$4000(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
