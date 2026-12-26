.class final Lcom/thegwchr/fuzzy/Origins$Mirror;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/Origins;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mirror"
.end annotation


# instance fields
.field bytesPerSecond:D

.field pingMs:I

.field release:D

.field state:I

.field final url:Ljava/net/URL;


# direct methods
.method constructor <init>(Ljava/net/URL;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->state:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->pingMs:I

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->release:D

    iput-object p1, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->url:Ljava/net/URL;

    return-void
.end method


# virtual methods
.method host()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->url:Ljava/net/URL;

    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method usable()Z
    .locals 1

    iget p0, p0, Lcom/thegwchr/fuzzy/Origins$Mirror;->state:I

    if-eqz p0, :cond_1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method
