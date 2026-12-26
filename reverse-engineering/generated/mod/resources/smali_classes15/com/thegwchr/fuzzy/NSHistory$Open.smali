.class final Lcom/thegwchr/fuzzy/NSHistory$Open;
.super Ljava/lang/Object;
.source "NSHistory.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSHistory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Open"
.end annotation


# instance fields
.field final c:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSHistory$Open;->c:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 45
    iget-object p1, p0, Lcom/thegwchr/fuzzy/NSHistory$Open;->c:Landroid/app/Activity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSHistory;->show(Landroid/app/Activity;)V

    return-void
.end method
