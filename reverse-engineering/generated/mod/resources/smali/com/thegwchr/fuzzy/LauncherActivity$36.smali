.class Lcom/thegwchr/fuzzy/LauncherActivity$36;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->selectRows(Ljava/util/List;Landroid/widget/TextView;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$description:Landroid/widget/TextView;

.field final synthetic val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field final synthetic val$rows:Ljava/util/List;

.field final synthetic val$texts:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Ljava/util/List;Ljava/util/Map;Landroid/widget/TextView;)V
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

    iput-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$rows:Ljava/util/List;

    iput-object p4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$texts:Ljava/util/Map;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$description:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-boolean v0, v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->selectedRow:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->move()V

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-ne v1, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$texts:Ljava/util/Map;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$row:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$3500(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$36;->val$description:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_NOTE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
