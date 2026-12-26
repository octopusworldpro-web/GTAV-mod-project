.class final Lcom/thegwchr/fuzzy/NSRecovery$State;
.super Ljava/lang/Object;
.source "NSRecovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field baseline:[B

.field notice:Ljava/lang/String;

.field started:J

.field trial:[B


# direct methods
.method constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSRecovery$State;->notice:Ljava/lang/String;

    return-void
.end method
