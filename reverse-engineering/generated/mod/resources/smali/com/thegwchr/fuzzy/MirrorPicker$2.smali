.class Lcom/thegwchr/fuzzy/MirrorPicker$2;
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
.field final synthetic val$candidates:Ljava/util/List;

.field final synthetic val$hint:Landroid/widget/TextView;

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;

.field final synthetic val$results:Ljava/util/List;

.field final synthetic val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$selected:[I

.field final synthetic val$testing:[Z


# direct methods
.method constructor <init>([ZLandroid/widget/TextView;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Ljava/util/List;Landroid/os/Handler;Ljava/util/List;Landroid/content/SharedPreferences;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$testing:[Z

    iput-object p2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$hint:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$candidates:Ljava/util/List;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$main:Landroid/os/Handler;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$results:Ljava/util/List;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p8, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$selected:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$testing:[Z

    const/4 v1, 0x0

    aget-boolean v2, v0, v1

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$hint:Landroid/widget/TextView;

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->TESTING_MIRRORS:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    array-length v3, v0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v4, v0, v1

    iget-object v5, v4, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->TESTING_MIRRORS:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$candidates:Ljava/util/List;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$main:Landroid/os/Handler;

    iget-object v5, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$testing:[Z

    iget-object v6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$results:Ljava/util/List;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$prefs:Landroid/content/SharedPreferences;

    iget-object v9, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$selected:[I

    iget-object v10, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2;->val$hint:Landroid/widget/TextView;

    move-object v2, p0

    invoke-direct/range {v1 .. v10}, Lcom/thegwchr/fuzzy/MirrorPicker$2$1;-><init>(Lcom/thegwchr/fuzzy/MirrorPicker$2;Ljava/util/List;Landroid/os/Handler;[ZLjava/util/List;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/content/SharedPreferences;[ILandroid/widget/TextView;)V

    const-string p0, "mirror-probe"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
