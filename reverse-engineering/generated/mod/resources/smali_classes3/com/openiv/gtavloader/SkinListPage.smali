.class final Lcom/openiv/gtavloader/SkinListPage;
.super Ljava/lang/Object;
.source "SkinListPage.java"


# static fields
.field private static final ACCENT:I = -0xa9b5

.field private static final DELETE:I = -0x48e7b

.field private static final FILE_NAME:Ljava/lang/String; = "custom_skins.txt"


# instance fields
.field private final entries:Landroid/widget/LinearLayout;

.field private lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final model:Landroid/widget/EditText;

.field private final name:Landroid/widget/EditText;

.field private final page:Landroid/widget/LinearLayout;

.field private final service:Lcom/openiv/gtavloader/NSMenuService;

.field private final status:Landroid/widget/TextView;

.field private final store:Lcom/openiv/gtavloader/SkinListStore;


# direct methods
.method public static synthetic $r8$lambda$CIJsz5KH-khll9C4n3qis-GOLbY(Lcom/openiv/gtavloader/SkinListPage;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->goBack()V

    return-void
.end method

.method public static synthetic $r8$lambda$HRmzS4fAG7KacXm__UnheXYxvQY(Lcom/openiv/gtavloader/SkinListPage;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->addEntry()V

    return-void
.end method

.method private constructor <init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 7

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    .line 100
    iput-object p2, p0, Lcom/openiv/gtavloader/SkinListPage;->page:Landroid/widget/LinearLayout;

    .line 101
    invoke-static {p1}, Lcom/openiv/gtavloader/SkinListPage;->openStore(Lcom/openiv/gtavloader/NSMenuService;)Lcom/openiv/gtavloader/SkinListStore;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->store:Lcom/openiv/gtavloader/SkinListStore;

    .line 103
    invoke-static {p1, p2}, Lcom/openiv/gtavloader/SkinListPage;->hideInput(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    .line 104
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 105
    new-instance v0, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda3;-><init>(Lcom/openiv/gtavloader/SkinListPage;)V

    const-string v1, "\u2190 BACK TO MODS"

    const v2, -0xa9b5

    invoke-static {p1, v1, v2, v0}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    const-string v0, "ADD CUSTOM SKIN"

    invoke-static {p1, v0}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    const-string v0, "Name (optional)"

    const/16 v1, 0x2001

    invoke-direct {p0, v0, v1}, Lcom/openiv/gtavloader/SkinListPage;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->name:Landroid/widget/EditText;

    .line 109
    nop

    .line 110
    nop

    .line 109
    const-string v1, "Model code (e.g. a_c_chop)"

    const v3, 0x80001

    invoke-direct {p0, v1, v3}, Lcom/openiv/gtavloader/SkinListPage;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->model:Landroid/widget/EditText;

    .line 111
    new-instance v3, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda4;-><init>(Lcom/openiv/gtavloader/SkinListPage;)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 118
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    invoke-static {p1}, Lcom/openiv/gtavloader/SkinListPage;->horizontalRow(Lcom/openiv/gtavloader/NSMenuService;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 121
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v1, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda5;-><init>(Lcom/openiv/gtavloader/SkinListPage;)V

    const-string v3, "ADD"

    invoke-static {p1, v3, v2, v1}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/openiv/gtavloader/SkinListPage;->addTrailing(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 123
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->status:Landroid/widget/TextView;

    .line 126
    const v1, -0x48e7b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 127
    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 128
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 129
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->entries:Landroid/widget/LinearLayout;

    .line 132
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 133
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->reload()V

    .line 135
    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->scrollToTop()V

    .line 136
    return-void
.end method

.method private addEntry()V
    .locals 5

    .line 166
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->model:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/openiv/gtavloader/SkinListStore;->normalizeModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 167
    invoke-static {v0}, Lcom/openiv/gtavloader/SkinListStore;->isModel(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 168
    const-string v0, "Enter a valid model code."

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/SkinListPage;->showStatus(Ljava/lang/String;)V

    .line 169
    return-void

    .line 171
    :cond_0
    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->name:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 172
    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_5

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_5

    .line 173
    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_5

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_1

    goto :goto_0

    .line 177
    :cond_1
    iget-object v2, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    if-nez v2, :cond_2

    .line 178
    return-void

    .line 180
    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 181
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    move-object v1, v0

    :cond_3
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v2, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 182
    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/SkinListPage;->save(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 183
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->page:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/SkinListPage;->hideInput(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    .line 184
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->name:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 185
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->model:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 187
    :cond_4
    return-void

    .line 174
    :cond_5
    :goto_0
    const-string v0, "Use a name without # at the start, colons, or line breaks."

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/SkinListPage;->showStatus(Ljava/lang/String;)V

    .line 175
    return-void
.end method

.method private addEntryRow(ILcom/openiv/gtavloader/SkinListStore$Entry;)V
    .locals 6

    .line 247
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {v0}, Lcom/openiv/gtavloader/SkinListPage;->horizontalRow(Lcom/openiv/gtavloader/NSMenuService;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 248
    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v1

    .line 249
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 250
    iget-object v1, p2, Lcom/openiv/gtavloader/SkinListStore$Entry;->name:Ljava/lang/String;

    iget-object v3, p2, Lcom/openiv/gtavloader/SkinListStore$Entry;->model:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 251
    iget-object v1, p2, Lcom/openiv/gtavloader/SkinListStore$Entry;->model:Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v3, p2, Lcom/openiv/gtavloader/SkinListStore$Entry;->name:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p2, Lcom/openiv/gtavloader/SkinListStore$Entry;->model:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 250
    :goto_0
    nop

    .line 252
    iget-object v3, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v4, p0, Lcom/openiv/gtavloader/SkinListPage;->page:Landroid/widget/LinearLayout;

    invoke-static {v3, v4, p2, v1}, Lcom/openiv/gtavloader/SkinListPage;->applyButton(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/SkinListStore$Entry;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    .line 253
    const v3, 0x800013

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 254
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    iget-object p2, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    new-instance v2, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda2;-><init>(Lcom/openiv/gtavloader/SkinListPage;I)V

    const-string p1, "\u2715"

    const v3, -0x48e7b

    invoke-static {p2, p1, v3, v2}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 256
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "Remove "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 257
    invoke-direct {p0, v0, p1}, Lcom/openiv/gtavloader/SkinListPage;->addTrailing(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 258
    iget-object p1, p0, Lcom/openiv/gtavloader/SkinListPage;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 259
    return-void
.end method

.method private addTrailing(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 3

    .line 280
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 281
    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 282
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    return-void
.end method

.method private static applyButton(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/SkinListStore$Entry;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 263
    new-instance v0, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda1;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/SkinListStore$Entry;)V

    const/4 p1, -0x1

    invoke-static {p0, p3, p1, v0}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p0

    .line 267
    const/high16 p1, 0x41100000    # 9.0f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 268
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 269
    return-object p0
.end method

.method private goBack()V
    .locals 2

    .line 298
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->page:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/SkinListPage;->hideInput(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    .line 299
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 300
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->page:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/SkinPage;->render(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    .line 301
    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->scrollToTop()V

    .line 302
    return-void
.end method

.method private static hideInput(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 2

    .line 291
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->findFocus()Landroid/view/View;

    move-result-object p1

    .line 292
    instance-of v0, p1, Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 293
    const-string v0, "disableInputFocus"

    const-class v1, Landroid/view/View;

    invoke-static {p0, v0, v1, p1}, Lcom/openiv/gtavloader/SkinPage;->invoke(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 295
    :cond_0
    return-void
.end method

.method private static horizontalRow(Lcom/openiv/gtavloader/NSMenuService;)Landroid/widget/LinearLayout;
    .locals 1

    .line 273
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 274
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 275
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 276
    return-object v0
.end method

.method private input(Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 3

    .line 139
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 140
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 141
    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 142
    const/4 p2, 0x6

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 143
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 144
    const p1, -0x7f0b0901

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 145
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 146
    const/high16 p1, 0x41200000    # 10.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 148
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 149
    const/high16 p2, 0x52000000

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 150
    iget-object p2, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {p2, v1}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 151
    iget-object p2, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p2, v2}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p2

    const v2, 0x33ffffff

    invoke-virtual {p1, p2, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 152
    invoke-static {v0}, Lcom/openiv/gtavloader/ui/NSRedStyle;->input(Landroid/view/View;)V

    .line 153
    iget-object p1, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p1, p2}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p1

    .line 154
    iget-object p2, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    invoke-static {p2, v1}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result p2

    .line 155
    invoke-virtual {v0, p1, p2, p1, p2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 156
    new-instance p1, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, v0}, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda0;-><init>(Lcom/openiv/gtavloader/SkinListPage;Landroid/widget/EditText;)V

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 162
    return-object v0
.end method

.method static synthetic lambda$0(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 63
    new-instance v0, Lcom/openiv/gtavloader/SkinListPage;

    invoke-direct {v0, p0, p1}, Lcom/openiv/gtavloader/SkinListPage;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic lambda$6(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/SkinListStore$Entry;)V
    .locals 0

    .line 264
    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinListPage;->hideInput(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    .line 265
    iget-object p1, p2, Lcom/openiv/gtavloader/SkinListStore$Entry;->model:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/openiv/gtavloader/SkinPage;->applyQuery(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    .line 266
    return-void
.end method

.method private static openStore(Lcom/openiv/gtavloader/NSMenuService;)Lcom/openiv/gtavloader/SkinListStore;
    .locals 3

    .line 93
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 94
    if-nez p0, :cond_0

    goto :goto_0

    .line 95
    :cond_0
    new-instance v0, Lcom/openiv/gtavloader/SkinListStore;

    new-instance v1, Ljava/io/File;

    const-string v2, "game/custom_skins.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/SkinListStore;-><init>(Ljava/nio/file/Path;)V

    .line 94
    :goto_0
    return-object v0
.end method

.method private reload()V
    .locals 1

    .line 198
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    .line 199
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->store:Lcom/openiv/gtavloader/SkinListStore;

    if-eqz v0, :cond_0

    .line 201
    :try_start_0
    invoke-virtual {v0}, Lcom/openiv/gtavloader/SkinListStore;->read()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 202
    goto :goto_0

    :catch_0
    move-exception v0

    .line 203
    const-string v0, "Could not read custom_skins.txt."

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/SkinListPage;->showStatus(Ljava/lang/String;)V

    .line 205
    goto :goto_0

    .line 206
    :cond_0
    const-string v0, "Game files folder is unavailable."

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/SkinListPage;->showStatus(Ljava/lang/String;)V

    .line 208
    :goto_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->renderEntries()V

    .line 209
    return-void
.end method

.method private removeEntry(I)V
    .locals 2

    .line 190
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 191
    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 192
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/SkinListPage;->save(Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 193
    iget-object p1, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->page:Landroid/widget/LinearLayout;

    invoke-static {p1, v0}, Lcom/openiv/gtavloader/SkinListPage;->hideInput(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    .line 195
    :cond_0
    return-void
.end method

.method static renderControls(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V
    .locals 11

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    nop

    .line 41
    invoke-static {p0}, Lcom/openiv/gtavloader/SkinListPage;->openStore(Lcom/openiv/gtavloader/NSMenuService;)Lcom/openiv/gtavloader/SkinListStore;

    move-result-object v1

    .line 42
    if-nez v1, :cond_0

    .line 43
    nop

    .line 44
    const-string v1, "Game files folder is unavailable."

    goto :goto_1

    .line 46
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Lcom/openiv/gtavloader/SkinListStore;->read()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 52
    const/4 v1, 0x0

    goto :goto_1

    .line 46
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 47
    invoke-static {v2}, Lcom/openiv/gtavloader/SkinListStore;->parse(Ljava/lang/String;)Lcom/openiv/gtavloader/SkinListStore$Entry;

    move-result-object v2

    .line 48
    if-eqz v2, :cond_1

    .line 49
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 52
    :catch_0
    move-exception v1

    .line 53
    const-string v1, "Could not read custom_skins.txt."

    .line 57
    :goto_1
    const-string v2, "\u2b50 SAVED SKINS"

    invoke-static {p0, v2}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 58
    nop

    .line 59
    const-string v2, "\u2795 MANAGE SKIN LIST"

    if-nez v1, :cond_3

    .line 60
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " ("

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 62
    :cond_3
    nop

    .line 63
    new-instance v3, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, p1}, Lcom/openiv/gtavloader/SkinListPage$$ExternalSyntheticLambda6;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    .line 62
    const v4, -0xa9b5

    invoke-static {p0, v2, v4, v3}, Lcom/openiv/gtavloader/SkinPage;->chip(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 64
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 65
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/openiv/gtavloader/SkinPage;->dp(Lcom/openiv/gtavloader/NSMenuService;F)I

    move-result v3

    .line 66
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 67
    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 68
    invoke-virtual {p1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    if-eqz v1, :cond_4

    .line 71
    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 72
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 73
    const-string v1, "No custom skins saved."

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    .line 72
    :cond_5
    :goto_2
    nop

    .line 76
    :goto_3
    const/4 v1, 0x0

    move v2, v1

    :goto_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lt v2, v4, :cond_6

    .line 90
    return-void

    .line 77
    :cond_6
    invoke-static {p0}, Lcom/openiv/gtavloader/SkinListPage;->horizontalRow(Lcom/openiv/gtavloader/NSMenuService;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 78
    invoke-virtual {v4, v1, v1, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 79
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/openiv/gtavloader/SkinListStore$Entry;

    .line 80
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\ud83d\udc64 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, v7, Lcom/openiv/gtavloader/SkinListStore$Entry;->name:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p0, p1, v7, v8}, Lcom/openiv/gtavloader/SkinListPage;->applyButton(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/SkinListStore$Entry;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 81
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v1, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 80
    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    add-int/lit8 v7, v2, 0x1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_7

    .line 83
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/openiv/gtavloader/SkinListStore$Entry;

    .line 84
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v1, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 85
    iput v3, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 86
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v7, Lcom/openiv/gtavloader/SkinListStore$Entry;->name:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {p0, p1, v7, v9}, Lcom/openiv/gtavloader/SkinListPage;->applyButton(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;Lcom/openiv/gtavloader/SkinListStore$Entry;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    :cond_7
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    add-int/lit8 v2, v2, 0x2

    goto :goto_4
.end method

.method private renderEntries()V
    .locals 3

    .line 230
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 231
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    if-nez v0, :cond_0

    .line 232
    return-void

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->entries:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    const-string v2, "SAVED SKINS"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 235
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_2

    .line 241
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 242
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->entries:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    const-string v2, "No custom skins saved."

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/SkinPage;->section(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    :cond_1
    return-void

    .line 236
    :cond_2
    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/openiv/gtavloader/SkinListStore;->parse(Ljava/lang/String;)Lcom/openiv/gtavloader/SkinListStore$Entry;

    move-result-object v1

    .line 237
    if-eqz v1, :cond_3

    .line 238
    invoke-direct {p0, v0, v1}, Lcom/openiv/gtavloader/SkinListPage;->addEntryRow(ILcom/openiv/gtavloader/SkinListStore$Entry;)V

    .line 235
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private save(Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 213
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->store:Lcom/openiv/gtavloader/SkinListStore;

    iget-object v1, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    invoke-virtual {v0, v1, p1}, Lcom/openiv/gtavloader/SkinListStore;->save(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    iput-object p1, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    .line 215
    const-string p1, ""

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/SkinListPage;->showStatus(Ljava/lang/String;)V

    .line 216
    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->renderEntries()V

    .line 217
    const/4 p1, 0x1

    return p1

    .line 219
    :cond_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->reload()V

    .line 220
    iget-object p1, p0, Lcom/openiv/gtavloader/SkinListPage;->lines:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 221
    const-string p1, "The file changed. Review the list and try again."

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/SkinListPage;->showStatus(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    goto :goto_0

    :catch_0
    move-exception p1

    .line 224
    const-string p1, "Could not save custom_skins.txt."

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/SkinListPage;->showStatus(Ljava/lang/String;)V

    .line 226
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private scrollToTop()V
    .locals 2

    .line 305
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_0

    .line 311
    return-void

    .line 306
    :cond_0
    instance-of v1, v0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_1

    .line 307
    check-cast v0, Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 308
    return-void

    .line 305
    :cond_1
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0
.end method

.method private showStatus(Ljava/lang/String;)V
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    iget-object v0, p0, Lcom/openiv/gtavloader/SkinListPage;->status:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 288
    return-void
.end method


# virtual methods
.method synthetic lambda$2$com-openiv-gtavloader-SkinListPage(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 112
    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 113
    invoke-direct {p0}, Lcom/openiv/gtavloader/SkinListPage;->addEntry()V

    .line 114
    const/4 p1, 0x1

    return p1

    .line 116
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$4$com-openiv-gtavloader-SkinListPage(Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 157
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p2

    if-nez p2, :cond_0

    .line 158
    iget-object p2, p0, Lcom/openiv/gtavloader/SkinListPage;->service:Lcom/openiv/gtavloader/NSMenuService;

    const-string p3, "enableInputFocus"

    const-class v0, Landroid/widget/EditText;

    invoke-static {p2, p3, v0, p1}, Lcom/openiv/gtavloader/SkinPage;->invoke(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 160
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$5$com-openiv-gtavloader-SkinListPage(I)V
    .locals 0

    .line 255
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/SkinListPage;->removeEntry(I)V

    return-void
.end method
