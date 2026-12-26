.class final Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/BenchmarkResults;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pass"
.end annotation


# instance fields
.field at30:Ljava/lang/String;

.field at60:Ljava/lang/String;

.field avg:F

.field index:I

.field max:F

.field min:F

.field p99:I


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "?"

    iput-object v0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->at60:Ljava/lang/String;

    iput-object v0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->at30:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->p99:I

    return-void
.end method
