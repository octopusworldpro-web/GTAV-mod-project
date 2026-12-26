.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/SocialWatcher$Sink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$4;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toast(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$4;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$400(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Lcom/thegwchr/fuzzy/SocialToasts;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/SocialToasts;->show(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
