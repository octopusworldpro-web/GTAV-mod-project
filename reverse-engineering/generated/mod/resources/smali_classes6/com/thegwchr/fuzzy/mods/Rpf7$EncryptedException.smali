.class public final Lcom/thegwchr/fuzzy/mods/Rpf7$EncryptedException;
.super Ljava/io/IOException;
.source "Rpf7.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/mods/Rpf7;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EncryptedException"
.end annotation


# instance fields
.field public final encryption:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 2
    .param p1, "where"    # Ljava/lang/String;
    .param p2, "enc"    # I

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": archive is encrypted ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lcom/thegwchr/fuzzy/mods/Rpf7;->encName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "). Open it once in OpenIV and save it as OPEN."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 33
    iput p2, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$EncryptedException;->encryption:I

    .line 34
    return-void
.end method
