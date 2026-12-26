.class Lcom/thegwchr/fuzzy/LauncherActivity$31;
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

.field final synthetic val$run:Lcom/thegwchr/fuzzy/BenchmarkResults;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/BenchmarkResults;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$31;->val$run:Lcom/thegwchr/fuzzy/BenchmarkResults;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$31;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$31;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$31;->val$run:Lcom/thegwchr/fuzzy/BenchmarkResults;

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3200(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/BenchmarkResults;)V

    return-void
.end method
