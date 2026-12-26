.class Lcom/thegwchr/fuzzy/GameRumble$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GameRumble;->rumble(IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$heavy:I

.field final synthetic val$light:I

.field final synthetic val$onDevice:Z


# direct methods
.method constructor <init>(IIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/thegwchr/fuzzy/GameRumble$1;->val$heavy:I

    iput p2, p0, Lcom/thegwchr/fuzzy/GameRumble$1;->val$light:I

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/GameRumble$1;->val$onDevice:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget v0, p0, Lcom/thegwchr/fuzzy/GameRumble$1;->val$heavy:I

    iget v1, p0, Lcom/thegwchr/fuzzy/GameRumble$1;->val$light:I

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/GameRumble$1;->val$onDevice:Z

    invoke-static {v0, v1, p0}, Lcom/thegwchr/fuzzy/GameRumble;->access$000(IIZ)V

    return-void
.end method
