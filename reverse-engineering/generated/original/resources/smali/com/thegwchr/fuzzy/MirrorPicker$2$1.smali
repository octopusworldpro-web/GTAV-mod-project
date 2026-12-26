.class Lcom/thegwchr/fuzzy/MirrorPicker$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/MirrorPicker$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/MirrorPicker$2;

.field final synthetic val$candidates:Ljava/util/List;

.field final synthetic val$hint:Landroid/widget/TextView;

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;

.field final synthetic val$results:Ljava/util/List;

.field final synthetic val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$selected:[I

.field final synthetic val$testing:[Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/MirrorPicker$2;Ljava/util/List;Landroid/os/Handler;[ZLjava/util/List;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/content/SharedPreferences;[ILandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$candidates:Ljava/util/List;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$main:Landroid/os/Handler;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$testing:[Z

    iput-object p5, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$results:Ljava/util/List;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p8, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$selected:[I

    iput-object p9, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$hint:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->this$0:Lcom/thegwchr/fuzzy/MirrorPicker$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$candidates:Ljava/util/List;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Origins;->probe(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$main:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$testing:[Z

    iget-object v4, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$results:Ljava/util/List;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$prefs:Landroid/content/SharedPreferences;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$selected:[I

    iget-object v9, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->val$hint:Landroid/widget/TextView;

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;-><init>(Lcom/thegwchr/fuzzy/MirrorPicker$2$1;[ZLjava/util/List;Ljava/util/List;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/content/SharedPreferences;[ILandroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
