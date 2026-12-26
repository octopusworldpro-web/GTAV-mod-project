.class public final Lcom/thegwchr/fuzzy/NSPackCategoryClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final owner:Lcom/thegwchr/fuzzy/NSLauncherModManager;


# direct methods
.method public constructor <init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSPackCategoryClick;->owner:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const/4 v0, 0x1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    if-ne p2, v0, :cond_1

    const/4 v0, 0x4

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sput v0, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I

    iget-object v1, p0, Lcom/thegwchr/fuzzy/NSPackCategoryClick;->owner:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    invoke-virtual {v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPickZip()V

    return-void
.end method
