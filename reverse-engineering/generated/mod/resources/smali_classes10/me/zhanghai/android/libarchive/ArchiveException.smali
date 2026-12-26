.class public Lme/zhanghai/android/libarchive/ArchiveException;
.super Ljava/io/IOException;
.source "r8-map-id-10f95825f3de7afb58dba488a8231dac1064c338ff1540200ed170b668e1c32f"


# instance fields
.field private final mCode:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, p2, v0}, Lme/zhanghai/android/libarchive/ArchiveException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 2
    invoke-direct {p0, p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3
    iput p1, p0, Lme/zhanghai/android/libarchive/ArchiveException;->mCode:I

    return-void
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 1
    iget v0, p0, Lme/zhanghai/android/libarchive/ArchiveException;->mCode:I

    .line 2
    .line 3
    return v0
.end method
