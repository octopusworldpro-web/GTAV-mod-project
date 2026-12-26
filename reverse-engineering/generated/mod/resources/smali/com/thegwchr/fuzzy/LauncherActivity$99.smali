.class Lcom/thegwchr/fuzzy/LauncherActivity$99;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$Choice;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->storyOffline(Ljava/lang/String;)V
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

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$99;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public chosen(I)V
    .locals 0

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$99;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9000(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V

    :cond_0
    return-void
.end method
