.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$19;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->openTextInputBar(ILjava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$acceptRef:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;[Ljava/lang/Runnable;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$19;->val$acceptRef:[Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$19;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$19;->val$acceptRef:[Ljava/lang/Runnable;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
