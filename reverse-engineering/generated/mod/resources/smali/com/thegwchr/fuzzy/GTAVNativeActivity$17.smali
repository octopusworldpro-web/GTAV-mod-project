.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->showTextInput(ILjava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$initial:Ljava/lang/String;

.field final synthetic val$maxLength:I

.field final synthetic val$session:I

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;ILjava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iput p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$session:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$initial:Ljava/lang/String;

    iput p4, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$maxLength:I

    iput p5, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$type:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$activity:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    iget v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$session:I

    iget-object v2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$initial:Ljava/lang/String;

    iget v3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$maxLength:I

    iget p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$17;->val$type:I

    invoke-static {v0, v1, v2, v3, p0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$1100(Lcom/thegwchr/fuzzy/GTAVNativeActivity;ILjava/lang/String;II)V

    return-void
.end method
