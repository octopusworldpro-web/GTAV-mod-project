.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;->startCrashRelay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

.field final synthetic val$answer:Ljava/io/OutputStream;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$crashed:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;Ljava/io/InputStream;Landroid/content/Context;Ljava/io/OutputStream;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;->val$crashed:Ljava/io/InputStream;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;->val$app:Landroid/content/Context;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;->val$answer:Ljava/io/OutputStream;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;->val$crashed:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->openCrashReport(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;->val$answer:Ljava/io/OutputStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$7;->val$answer:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
