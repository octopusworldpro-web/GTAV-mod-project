.class Lcom/thegwchr/fuzzy/GtaFrontend$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GtaFrontend;->selectable([Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$previous:Ljava/lang/Runnable;

.field final synthetic val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GtaFrontend$Row;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$1;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GtaFrontend$1;->val$previous:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$1;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-boolean v0, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$1;->val$rows:[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    iget-object v5, p0, Lcom/thegwchr/fuzzy/GtaFrontend$1;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-ne v4, v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    invoke-virtual {v4, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$1;->val$previous:Ljava/lang/Runnable;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_3
    return-void
.end method
