.class final Lcom/thegwchr/fuzzy/NSDlcSortClick;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private date:I

.field private manager:Lcom/thegwchr/fuzzy/NSLauncherModManager;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/NSLauncherModManager;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSDlcSortClick;->manager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iput p2, p0, Lcom/thegwchr/fuzzy/NSDlcSortClick;->date:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/NSDlcSortClick;->manager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iget v1, p0, Lcom/thegwchr/fuzzy/NSDlcSortClick;->date:I

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->nsSort(I)V

    return-void
.end method
