.class public final synthetic Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/CheckBox;


# direct methods
.method public synthetic constructor <init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;Ljava/lang/String;Landroid/widget/CheckBox;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;->f$2:Landroid/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;->f$0:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/NSLauncherModManager$$ExternalSyntheticLambda3;->f$2:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->lambda$render$21$com-thegwchr-fuzzy-NSLauncherModManager(Ljava/lang/String;Landroid/widget/CheckBox;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
