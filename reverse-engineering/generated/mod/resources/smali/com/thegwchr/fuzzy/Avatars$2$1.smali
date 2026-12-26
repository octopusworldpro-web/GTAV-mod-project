.class Lcom/thegwchr/fuzzy/Avatars$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/Avatars$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/Avatars$2;

.field final synthetic val$loaded:Landroid/graphics/Bitmap;

.field final synthetic val$round:Z

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/Avatars$2;Ljava/lang/String;Landroid/view/View;Landroid/graphics/Bitmap;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$view:Landroid/view/View;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$loaded:Landroid/graphics/Bitmap;

    iput-boolean p5, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$round:Z

    iput-object p1, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->this$0:Lcom/thegwchr/fuzzy/Avatars$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$url:Ljava/lang/String;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$view:Landroid/view/View;

    const v2, 0x7f0f0f01

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$view:Landroid/view/View;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$loaded:Landroid/graphics/Bitmap;

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/Avatars$2$1;->val$round:Z

    invoke-static {v0, v1, p0}, Lcom/thegwchr/fuzzy/Avatars;->access$100(Landroid/view/View;Landroid/graphics/Bitmap;Z)V

    :cond_0
    return-void
.end method
