.class final Lcom/thegwchr/fuzzy/SocialToasts$Toast;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/SocialToasts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Toast"
.end annotation


# instance fields
.field final body:Ljava/lang/String;

.field final kind:I

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->kind:I

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/SocialToasts$Toast;->body:Ljava/lang/String;

    return-void
.end method
