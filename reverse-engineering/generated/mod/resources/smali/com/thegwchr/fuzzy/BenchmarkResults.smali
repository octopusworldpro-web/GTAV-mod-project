.class final Lcom/thegwchr/fuzzy/BenchmarkResults;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;
    }
.end annotation


# instance fields
.field display:Ljava/lang/String;

.field final file:Ljava/io/File;

.field final passes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/io/File;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->passes:Ljava/util/List;

    const-string v0, ""

    iput-object v0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->display:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->file:Ljava/io/File;

    return-void
.end method

.method private static parseFloat(Ljava/lang/String;)F
    .locals 0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private static parseInt(Ljava/lang/String;)I
    .locals 0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private static pass(Lcom/thegwchr/fuzzy/BenchmarkResults;I)Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->passes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;

    iget v2, v1, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->index:I

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    new-instance v0, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;-><init>()V

    iput p1, v0, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->index:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->passes:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method static read(Ljava/io/File;)Lcom/thegwchr/fuzzy/BenchmarkResults;
    .locals 13

    const-string v0, "%"

    new-instance v1, Lcom/thegwchr/fuzzy/BenchmarkResults;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/BenchmarkResults;-><init>(Ljava/io/File;)V

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p0, ""

    const/4 v3, 0x0

    :goto_0
    move-object v4, p0

    :cond_0
    :goto_1
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_c

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Frames Per Second"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v7, "fps"

    if-eqz v6, :cond_1

    move-object v4, v7

    goto :goto_1

    :cond_1
    :try_start_2
    const-string v6, "Time in milliseconds"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v4, "ms"

    goto :goto_1

    :catchall_0
    move-exception p0

    goto/16 :goto_2

    :cond_2
    const-string v6, "Frames under 16ms"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v8, "60"

    if-eqz v6, :cond_3

    move-object v4, v8

    goto :goto_1

    :cond_3
    :try_start_3
    const-string v6, "Frames under 33ms"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v9, "30"

    if-eqz v6, :cond_4

    move-object v4, v9

    goto :goto_1

    :cond_4
    :try_start_4
    const-string v6, "Percentiles in ms for pass"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v10, "pct"

    const/4 v11, 0x1

    if-eqz v6, :cond_5

    const/16 v3, 0x20

    :try_start_5
    invoke-virtual {v5, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/2addr v3, v11

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/BenchmarkResults;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/BenchmarkResults;->pass(Lcom/thegwchr/fuzzy/BenchmarkResults;I)Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;

    move-result-object v3

    move-object v4, v10

    goto :goto_1

    :cond_5
    const-string v6, "Display:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    iput-object v5, v1, Lcom/thegwchr/fuzzy/BenchmarkResults;->display:Ljava/lang/String;

    goto :goto_1

    :cond_6
    const-string v6, "==="

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_0

    :cond_7
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v7, "Pass "

    const/4 v12, 0x5

    if-eqz v6, :cond_8

    :try_start_6
    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {v5, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x4

    if-lt v6, v7, :cond_0

    const/4 v6, 0x0

    aget-object v6, v5, v6

    invoke-static {v6}, Lcom/thegwchr/fuzzy/BenchmarkResults;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v6}, Lcom/thegwchr/fuzzy/BenchmarkResults;->pass(Lcom/thegwchr/fuzzy/BenchmarkResults;I)Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;

    move-result-object v6

    aget-object v7, v5, v11

    invoke-static {v7}, Lcom/thegwchr/fuzzy/BenchmarkResults;->parseFloat(Ljava/lang/String;)F

    move-result v7

    iput v7, v6, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->min:F

    const/4 v7, 0x2

    aget-object v7, v5, v7

    invoke-static {v7}, Lcom/thegwchr/fuzzy/BenchmarkResults;->parseFloat(Ljava/lang/String;)F

    move-result v7

    iput v7, v6, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->max:F

    const/4 v7, 0x3

    aget-object v5, v5, v7

    invoke-static {v5}, Lcom/thegwchr/fuzzy/BenchmarkResults;->parseFloat(Ljava/lang/String;)F

    move-result v5

    iput v5, v6, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->avg:F

    goto/16 :goto_1

    :cond_8
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    :cond_9
    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    const/16 v6, 0x3a

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    const/16 v7, 0x28

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    const/16 v9, 0x29

    invoke-virtual {v5, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-le v6, v12, :cond_0

    if-lez v7, :cond_0

    if-le v9, v7, :cond_0

    invoke-virtual {v5, v12, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/thegwchr/fuzzy/BenchmarkResults;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v6}, Lcom/thegwchr/fuzzy/BenchmarkResults;->pass(Lcom/thegwchr/fuzzy/BenchmarkResults;I)Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v5, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/thegwchr/fuzzy/BenchmarkResults;->parseFloat(Ljava/lang/String;)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    iput-object v5, v6, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->at60:Ljava/lang/String;

    goto/16 :goto_1

    :cond_a
    iput-object v5, v6, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->at30:Ljava/lang/String;

    goto/16 :goto_1

    :cond_b
    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    if-eqz v3, :cond_0

    const-string v6, "99%"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0x2c

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    add-int/2addr v6, v11

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/thegwchr/fuzzy/BenchmarkResults;->parseFloat(Ljava/lang/String;)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v3, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->p99:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto/16 :goto_1

    :cond_c
    :try_start_7
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0

    return-object v1

    :goto_2
    :try_start_8
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_9
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0

    :catch_0
    return-object v1
.end method

.method static runs(Ljava/io/File;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_2

    array-length v1, p0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Benchmark-"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".txt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    new-instance p0, Lcom/thegwchr/fuzzy/BenchmarkResults$1;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/BenchmarkResults$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method


# virtual methods
.method averageFps()F
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->passes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 p0, -0x40800000    # -1.0f

    return p0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->passes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;

    iget v2, v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->avg:F

    add-float/2addr v1, v2

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->passes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v1, p0

    return v1
.end method

.method details()Ljava/lang/String;
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->passes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0xa

    if-lez v3, :cond_0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->RESULT_PASS:[Ljava/lang/String;

    iget v5, v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->index:I

    add-int/lit8 v5, v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->avg:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget v7, v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->min:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    iget v8, v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->max:F

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->RESULT_FRAMES:[Ljava/lang/String;

    iget-object v4, v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->at60:Ljava/lang/String;

    iget-object v5, v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->at30:Ljava/lang/String;

    iget v2, v2, Lcom/thegwchr/fuzzy/BenchmarkResults$Pass;->p99:I

    const/4 v6, 0x0

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v4, v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->display:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2

    const-string v1, "\n\n"

    goto :goto_1

    :cond_2
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->display:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method when()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/BenchmarkResults;->file:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
