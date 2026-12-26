.class public final synthetic Lcom/thegwchr/fuzzy/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/DepotDownloader$Opener;


# instance fields
.field public final synthetic a:Lcom/thegwchr/fuzzy/UpdateActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/y;->a:Lcom/thegwchr/fuzzy/UpdateActivity;

    return-void
.end method


# virtual methods
.method public final open(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/y;->a:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->b(Lcom/thegwchr/fuzzy/UpdateActivity;Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p0

    return-object p0
.end method
