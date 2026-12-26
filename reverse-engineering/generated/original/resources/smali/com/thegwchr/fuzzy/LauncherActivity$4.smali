.class Lcom/thegwchr/fuzzy/LauncherActivity$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$Choice;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->showCrash(Lcom/thegwchr/fuzzy/CrashReport$Found;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$canShare:Z

.field final synthetic val$found:Lcom/thegwchr/fuzzy/CrashReport$Found;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;ZLcom/thegwchr/fuzzy/CrashReport$Found;)V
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

    iput-boolean p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$4;->val$canShare:Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$4;->val$found:Lcom/thegwchr/fuzzy/CrashReport$Found;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$4;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public chosen(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$4;->val$canShare:Z

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$4;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$4;->val$found:Lcom/thegwchr/fuzzy/CrashReport$Found;

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/CrashReport;->share(Landroid/app/Activity;Lcom/thegwchr/fuzzy/CrashReport$Found;)V

    :cond_0
    return-void
.end method
