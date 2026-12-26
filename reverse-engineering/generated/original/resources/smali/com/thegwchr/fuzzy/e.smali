.class public final synthetic Lcom/thegwchr/fuzzy/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/thegwchr/fuzzy/DepotDownloader;


# direct methods
.method public synthetic constructor <init>(Lcom/thegwchr/fuzzy/DepotDownloader;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/e;->a:Lcom/thegwchr/fuzzy/DepotDownloader;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/e;->a:Lcom/thegwchr/fuzzy/DepotDownloader;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/DepotDownloader;->a(Lcom/thegwchr/fuzzy/DepotDownloader;)V

    return-void
.end method
