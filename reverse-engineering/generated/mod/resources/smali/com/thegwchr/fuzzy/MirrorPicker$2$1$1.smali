.class Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/MirrorPicker$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/MirrorPicker$2$1;

.field final synthetic val$hint:Landroid/widget/TextView;

.field final synthetic val$mirrors:Ljava/util/List;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;

.field final synthetic val$results:Ljava/util/List;

.field final synthetic val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$selected:[I

.field final synthetic val$testing:[Z


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/MirrorPicker$2$1;[ZLjava/util/List;Ljava/util/List;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/content/SharedPreferences;[ILandroid/widget/TextView;)V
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$testing:[Z

    iput-object p3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$results:Ljava/util/List;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$mirrors:Ljava/util/List;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p7, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$selected:[I

    iput-object p8, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$hint:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->this$1:Lcom/thegwchr/fuzzy/MirrorPicker$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$testing:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$results:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$results:Ljava/util/List;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$mirrors:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$mirrors:Ljava/util/List;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Origins;->best(Ljava/util/List;)Lcom/thegwchr/fuzzy/Origins$Mirror;

    move-result-object v0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    array-length v3, v3

    const-string v4, ""

    const/4 v5, 0x1

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$mirrors:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/Origins$Mirror;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    aget-object v6, v6, v2

    iget-object v6, v6, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->label:Landroid/widget/TextView;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/Origins$Mirror;->host()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v3, v0, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "   \u2605 "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->FASTEST:[Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_0
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    aget-object v4, v4, v2

    iget-object v4, v4, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/MirrorPicker;->access$000(Lcom/thegwchr/fuzzy/Origins$Mirror;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    aget-object v4, v4, v2

    iget v3, v3, Lcom/thegwchr/fuzzy/Origins$Mirror;->state:I

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    move v5, v1

    :goto_1
    invoke-virtual {v4, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    iget v2, v0, Lcom/thegwchr/fuzzy/Origins$Mirror;->state:I

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$mirrors:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    goto :goto_2

    :cond_3
    const/4 v0, -0x1

    :goto_2
    iget-object v2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$prefs:Landroid/content/SharedPreferences;

    const-string v3, "picked"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move v3, v1

    move v4, v3

    :goto_3
    iget-object v6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$mirrors:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_5

    iget-object v6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$mirrors:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/thegwchr/fuzzy/Origins$Mirror;

    iget v6, v6, Lcom/thegwchr/fuzzy/Origins$Mirror;->state:I

    if-nez v6, :cond_4

    iget-object v6, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$mirrors:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/thegwchr/fuzzy/Origins$Mirror;

    iget-object v6, v6, Lcom/thegwchr/fuzzy/Origins$Mirror;->url:Ljava/net/URL;

    invoke-virtual {v6}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v0, v3

    move v4, v5

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    iget-object v2, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$selected:[I

    aput v0, v2, v1

    move v2, v1

    :goto_4
    iget-object v3, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    array-length v6, v3

    if-ge v2, v6, :cond_7

    aget-object v3, v3, v2

    if-ne v2, v0, :cond_6

    move v6, v5

    goto :goto_5

    :cond_6
    move v6, v1

    :goto_5
    invoke-virtual {v3, v6}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_7
    iget-object p0, p0, Lcom/thegwchr/fuzzy/MirrorPicker$2$1$1;->val$hint:Landroid/widget/TextView;

    if-gez v0, :cond_8

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->NO_MIRROR:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_8
    if-eqz v4, :cond_9

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->MIRROR_HINT_LAST:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_9
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->MIRROR_HINT:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
