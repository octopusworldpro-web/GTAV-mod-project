.class Lcom/thegwchr/fuzzy/SocialWatcher$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/Achievements$Synced;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialWatcher;->syncAchievements(Lcom/thegwchr/fuzzy/GwscClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialWatcher;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialWatcher;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher$4;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Landroid/util/SparseArray;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/thegwchr/fuzzy/Achievements$Unlock;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher$4;->this$0:Lcom/thegwchr/fuzzy/SocialWatcher;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$400(Lcom/thegwchr/fuzzy/SocialWatcher;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Achievements;->recordFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/SocialWatcher;->access$802(Lcom/thegwchr/fuzzy/SocialWatcher;J)J

    :cond_0
    return-void
.end method
