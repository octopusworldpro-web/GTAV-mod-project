.class Lcom/thegwchr/fuzzy/LauncherMusic$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherMusic$1;->onCompletion(Landroid/media/MediaPlayer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherMusic$1;

.field final synthetic val$mp:Landroid/media/MediaPlayer;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherMusic$1;Landroid/media/MediaPlayer;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherMusic$1$1;->val$mp:Landroid/media/MediaPlayer;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherMusic$1$1;->this$0:Lcom/thegwchr/fuzzy/LauncherMusic$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$000()Landroid/media/MediaPlayer;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherMusic$1$1;->val$mp:Landroid/media/MediaPlayer;

    if-ne v0, v1, :cond_1

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$100()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherMusic$1$1;->val$mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/LauncherMusic;->access$202(J)J

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherMusic$1$1;->val$mp:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->start()V

    :cond_1
    :goto_0
    return-void
.end method
