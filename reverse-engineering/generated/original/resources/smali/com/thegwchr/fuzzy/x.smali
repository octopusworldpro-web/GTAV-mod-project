.class public final synthetic Lcom/thegwchr/fuzzy/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Ljava/net/URL;


# direct methods
.method public synthetic constructor <init>(Ljava/net/URL;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/x;->a:Ljava/net/URL;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/x;->a:Ljava/net/URL;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Origins;->a(Ljava/net/URL;)Lcom/thegwchr/fuzzy/Origins$Mirror;

    move-result-object p0

    return-object p0
.end method
