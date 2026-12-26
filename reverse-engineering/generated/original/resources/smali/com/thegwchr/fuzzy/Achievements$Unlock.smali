.class final Lcom/thegwchr/fuzzy/Achievements$Unlock;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/Achievements;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Unlock"
.end annotation


# instance fields
.field final at:J

.field final id:I

.field final offline:Z


# direct methods
.method constructor <init>(IJZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/thegwchr/fuzzy/Achievements$Unlock;->id:I

    iput-wide p2, p0, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    iput-boolean p4, p0, Lcom/thegwchr/fuzzy/Achievements$Unlock;->offline:Z

    return-void
.end method
