.class Lcom/thegwchr/fuzzy/LauncherActivity$59;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$onlineTab:Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V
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

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$59;->val$onlineTab:Z

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$59;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$59;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$59;->val$onlineTab:Z

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$700(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V

    return-void
.end method
