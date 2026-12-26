.class Lcom/thegwchr/fuzzy/UpdateActivity$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity;->downloadDepot(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/UpdateActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$12;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$12;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1800(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/ProgressBar;

    move-result-object p0

    const/16 v0, 0x3e8

    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
