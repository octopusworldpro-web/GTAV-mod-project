.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$16;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->requestRefreshRate(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$hz:F


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$16;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iput p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$16;->val$hz:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$16;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iget p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$16;->val$hz:F

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1000(Lcom/thegwchr/fuzzy/GTAVNativeActivity;F)V

    return-void
.end method
