.class Lcom/thegwchr/fuzzy/AchievementsPage$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/AchievementsPage;->rows(Landroid/app/Activity;Landroid/util/SparseArray;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/thegwchr/fuzzy/Achievements$Unlock;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/thegwchr/fuzzy/Achievements$Unlock;Lcom/thegwchr/fuzzy/Achievements$Unlock;)I
    .locals 2

    .line 2
    iget-wide v0, p2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    iget-wide p0, p1, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1
    check-cast p1, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    check-cast p2, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/AchievementsPage$1;->compare(Lcom/thegwchr/fuzzy/Achievements$Unlock;Lcom/thegwchr/fuzzy/Achievements$Unlock;)I

    move-result p0

    return p0
.end method
