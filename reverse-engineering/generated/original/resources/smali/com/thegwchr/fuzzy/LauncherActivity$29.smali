.class Lcom/thegwchr/fuzzy/LauncherActivity$29;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$actions:[Ljava/lang/Runnable;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;I)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$29;->val$actions:[Ljava/lang/Runnable;

    iput p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$29;->val$index:I

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$29;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$29;->val$actions:[Ljava/lang/Runnable;

    iget p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$29;->val$index:I

    aget-object p0, p1, p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
