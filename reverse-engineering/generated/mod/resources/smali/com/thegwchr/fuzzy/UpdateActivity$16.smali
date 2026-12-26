.class Lcom/thegwchr/fuzzy/UpdateActivity$16;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity;->report(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

.field final synthetic val$done:J

.field final synthetic val$total:J


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    iput-wide p2, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->val$total:J

    iput-wide p4, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->val$done:J

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1800(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    iget-wide v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->val$total:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const/16 v1, 0x3e8

    goto :goto_0

    :cond_0
    iget-wide v5, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->val$done:J

    long-to-double v5, v5

    const-wide v7, 0x408f400000000000L    # 1000.0

    mul-double/2addr v5, v7

    long-to-double v1, v1

    div-double/2addr v5, v1

    double-to-int v1, v5

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$2100(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->DOWNLOADING_FROM:[Ljava/lang/String;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$2000(Lcom/thegwchr/fuzzy/UpdateActivity;)Ljava/net/URL;

    move-result-object v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$2000(Lcom/thegwchr/fuzzy/UpdateActivity;)Ljava/net/URL;

    move-result-object v5

    invoke-virtual {v5}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    const-string v5, ""

    :goto_1
    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v5, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->val$total:J

    cmp-long v3, v5, v3

    if-nez v3, :cond_2

    const/16 v3, 0x64

    goto :goto_2

    :cond_2
    iget-wide v3, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->val$done:J

    long-to-double v3, v3

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v3, v7

    long-to-double v5, v5

    div-double/2addr v3, v5

    double-to-int v3, v3

    :goto_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-wide v4, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->val$done:J

    long-to-double v4, v4

    const-wide/high16 v6, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    iget-wide v8, p0, Lcom/thegwchr/fuzzy/UpdateActivity$16;->val$total:J

    long-to-double v8, v8

    div-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {v3, v4, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v3, "%d%%  \u2022  %.2f / %.2f GiB"

    invoke-static {v2, v3, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
