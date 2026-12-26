.class Lcom/thegwchr/fuzzy/MirrorPicker$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/MirrorPicker;->show(Landroid/app/Activity;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$index:I

.field final synthetic val$selected:[I


# direct methods
.method constructor <init>([II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$1;->val$selected:[I

    iput p2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$1;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$1;->val$selected:[I

    const/4 v1, 0x0

    iget p0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$1;->val$index:I

    aput p0, v0, v1

    return-void
.end method
