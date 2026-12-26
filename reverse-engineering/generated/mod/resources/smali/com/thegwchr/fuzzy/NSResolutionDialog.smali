.class final Lcom/thegwchr/fuzzy/NSResolutionDialog;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private activity:Landroid/app/Activity;

.field private edit:Landroid/widget/EditText;

.field private prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSResolutionDialog;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSResolutionDialog;->prefs:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSResolutionDialog;->edit:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSResolutionDialog;->prefs:Landroid/content/SharedPreferences;

    new-instance p1, Lcom/thegwchr/fuzzy/NSResolutionSave;

    invoke-direct {p1, v0, v1}, Lcom/thegwchr/fuzzy/NSResolutionSave;-><init>(Landroid/widget/EditText;Landroid/content/SharedPreferences;)V

    invoke-virtual {p1, v0}, Lcom/thegwchr/fuzzy/NSResolutionSave;->onClick(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSResolutionDialog;->activity:Landroid/app/Activity;

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v2, "e.g. 1280x720"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSResolutionDialog;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "ns_custom_res"

    const-string v4, "1280x720"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSDialogStyle;->edit(Landroid/widget/EditText;)V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/NSResolutionDialog;->edit:Landroid/widget/EditText;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSDialogStyle;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Custom Resolution"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v3, "Width x height. Select CUSTOM under Resolution after saving."

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v3, "SAVE"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v3, "CANCEL"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSDialogStyle;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    return-void
.end method
