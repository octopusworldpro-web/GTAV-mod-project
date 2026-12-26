.class Lcom/thegwchr/fuzzy/LauncherActivity$3$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/thegwchr/fuzzy/LauncherActivity$3$1;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity$3$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1$1;->this$2:Lcom/thegwchr/fuzzy/LauncherActivity$3$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1$1;->this$2:Lcom/thegwchr/fuzzy/LauncherActivity$3$1;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3$1;->this$1:Lcom/thegwchr/fuzzy/LauncherActivity$3;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$3;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$100(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
