.class public final Lcom/openiv/gtavloader/NSNativeSpeed;
.super Ljava/lang/Object;


# static fields
.field private static loaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "nsspeednative"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/openiv/gtavloader/NSNativeSpeed;->loaded:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private static native clear()V
.end method

.method public static read()I
    .locals 1

    sget-boolean v0, Lcom/openiv/gtavloader/NSNativeSpeed;->loaded:Z

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {}, Lcom/openiv/gtavloader/NSNativeSpeed;->sample()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    :cond_0
    const/4 v0, -0x2

    return v0
.end method

.method public static reset()V
    .locals 1

    sget-boolean v0, Lcom/openiv/gtavloader/NSNativeSpeed;->loaded:Z

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {}, Lcom/openiv/gtavloader/NSNativeSpeed;->clear()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private static native sample()I
.end method
