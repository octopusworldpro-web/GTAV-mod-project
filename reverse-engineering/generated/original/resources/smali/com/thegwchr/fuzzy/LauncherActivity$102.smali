.class Lcom/thegwchr/fuzzy/LauncherActivity$102;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->confirmClearCache()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$102;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9300()[Ljava/lang/String;

    move-result-object p1

    array-length p2, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_0

    aget-object v3, p1, v2

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/LauncherActivity$102;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9400(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/io/File;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$9500(Ljava/io/File;)Z

    move-result v3

    and-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$102;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    if-eqz v0, :cond_1

    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->CACHE_CLEARED:[Ljava/lang/String;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->CACHE_PARTIAL:[Ljava/lang/String;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$102;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3300(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method
