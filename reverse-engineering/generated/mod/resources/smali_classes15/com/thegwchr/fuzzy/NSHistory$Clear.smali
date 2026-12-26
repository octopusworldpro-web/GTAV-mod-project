.class final Lcom/thegwchr/fuzzy/NSHistory$Clear;
.super Ljava/lang/Object;
.source "NSHistory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSHistory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Clear"
.end annotation


# instance fields
.field final c:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSHistory$Clear;->c:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 46
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSHistory$Clear;->c:Landroid/app/Activity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSHistory;->clear(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSHistory$Clear;->c:Landroid/app/Activity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSHistory;->refresh(Landroid/content/Context;)V

    return-void
.end method
