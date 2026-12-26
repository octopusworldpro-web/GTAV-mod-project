.class final Lcom/thegwchr/fuzzy/NSResetDefaultClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final activity:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSResetDefaultClick;->activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSResetDefaultClick;->activity:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsResetGraphicsDefaults()V

    return-void
.end method
