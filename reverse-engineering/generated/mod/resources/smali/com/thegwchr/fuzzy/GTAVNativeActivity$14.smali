.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GtaFrontend$Choice;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->openMessageBox(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I[ILjava/util/concurrent/CountDownLatch;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$answered:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$choice:[I

.field final synthetic val$original:[I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;[I[ILjava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;->val$choice:[I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;->val$original:[I

    iput-object p4, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;->val$answered:Ljava/util/concurrent/CountDownLatch;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public chosen(I)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;->val$choice:[I

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;->val$original:[I

    aget p1, v1, p1

    const/4 v1, 0x0

    aput p1, v0, v1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$14;->val$answered:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
