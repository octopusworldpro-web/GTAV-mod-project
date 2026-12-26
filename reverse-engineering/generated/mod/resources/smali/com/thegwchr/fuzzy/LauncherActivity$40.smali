.class Lcom/thegwchr/fuzzy/LauncherActivity$40;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->buildSettingsPanel()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$customRows:Landroid/widget/LinearLayout;

.field final synthetic val$saveQuality:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;Landroid/widget/LinearLayout;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$40;->val$saveQuality:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$40;->val$customRows:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$40;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(I)V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$40;->val$saveQuality:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    invoke-interface {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;->changed(I)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$40;->val$customRows:Landroid/widget/LinearLayout;

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
