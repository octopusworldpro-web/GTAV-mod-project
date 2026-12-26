.class public interface abstract Lme/zhanghai/android/libarchive/Archive$ReadCallback;
.super Ljava/lang/Object;
.source "r8-map-id-10f95825f3de7afb58dba488a8231dac1064c338ff1540200ed170b668e1c32f"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/zhanghai/android/libarchive/Archive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ReadCallback"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onRead(JLjava/lang/Object;)Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JTT;)",
            "Ljava/nio/ByteBuffer;"
        }
    .end annotation
.end method
