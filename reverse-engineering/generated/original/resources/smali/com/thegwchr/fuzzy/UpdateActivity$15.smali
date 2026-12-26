.class Lcom/thegwchr/fuzzy/UpdateActivity$15;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity;->importProgress(JJ)V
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

    iput-wide p2, p0, Lcom/thegwchr/fuzzy/UpdateActivity$15;->val$total:J

    iput-wide p4, p0, Lcom/thegwchr/fuzzy/UpdateActivity$15;->val$done:J

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$15;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$15;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1800(Lcom/thegwchr/fuzzy/UpdateActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    iget-wide v1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$15;->val$total:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-nez v3, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v3, p0, Lcom/thegwchr/fuzzy/UpdateActivity$15;->val$done:J

    long-to-double v3, v3

    const-wide v5, 0x408f400000000000L    # 1000.0

    mul-double/2addr v3, v5

    long-to-double v1, v1

    div-double/2addr v3, v1

    double-to-int p0, v3

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
