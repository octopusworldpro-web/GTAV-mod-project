.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->openStore()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$11;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    new-instance v0, Lcom/thegwchr/fuzzy/SocialOverlay;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$11;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    const/4 v1, 0x5

    const-string v2, ""

    invoke-direct {v0, p0, v1, v2}, Lcom/thegwchr/fuzzy/SocialOverlay;-><init>(Landroid/app/Activity;ILjava/lang/String;)V

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/SocialOverlay;->show()V

    return-void
.end method
