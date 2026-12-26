.class public final Lcom/thegwchr/fuzzy/NSPedProfileClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final owner:Lcom/thegwchr/fuzzy/NSLauncherModManager;


# direct methods
.method public constructor <init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSPedProfileClick;->owner:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    add-int/lit8 v0, p2, 0x2

    sput v0, Lcom/thegwchr/fuzzy/NSPackMaker;->category:I

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSPedProfileClick;->owner:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsPickZip()V

    return-void
.end method
