.class final Lcom/thegwchr/fuzzy/Avatars;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOADER:Ljava/util/concurrent/ExecutorService;

.field private static final MAIN:Landroid/os/Handler;

.field private static final R_TAG:I = 0x7f0f0f01


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/thegwchr/fuzzy/Avatars$1;

    const/high16 v1, 0x800000

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/Avatars$1;-><init>(I)V

    sput-object v0, Lcom/thegwchr/fuzzy/Avatars;->CACHE:Landroid/util/LruCache;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/Avatars;->LOADER:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/thegwchr/fuzzy/Avatars;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/util/LruCache;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/Avatars;->CACHE:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$100(Landroid/view/View;Landroid/graphics/Bitmap;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/Avatars;->apply(Landroid/view/View;Landroid/graphics/Bitmap;Z)V

    return-void
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/Avatars;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static apply(Landroid/view/View;Landroid/graphics/Bitmap;Z)V
    .locals 4

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v2, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, p1, v3, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p2, p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    invoke-virtual {p1, p2, p2, p2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move-object p1, v0

    :cond_0
    new-instance p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_1

    check-cast p0, Landroid/widget/TextView;

    const-string p1, ""

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method static load(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V
    .locals 2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "null"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7f0f0f01

    invoke-virtual {p2, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    sget-object v0, Lcom/thegwchr/fuzzy/Avatars;->CACHE:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-static {p2, v0, p3}, Lcom/thegwchr/fuzzy/Avatars;->apply(Landroid/view/View;Landroid/graphics/Bitmap;Z)V

    return-void

    :cond_1
    sget-object v0, Lcom/thegwchr/fuzzy/Avatars;->LOADER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/thegwchr/fuzzy/Avatars$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/Avatars$2;-><init>(Lcom/thegwchr/fuzzy/GwscClient;Ljava/lang/String;Landroid/view/View;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method
