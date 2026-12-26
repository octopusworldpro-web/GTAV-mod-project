.class public final Lcom/openiv/gtavloader/L10n;
.super Ljava/lang/Object;
.source "L10n.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isSlavic()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 37
    invoke-static {}, Lcom/openiv/gtavloader/L10n;->isSlavic()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    return-object p0
.end method
