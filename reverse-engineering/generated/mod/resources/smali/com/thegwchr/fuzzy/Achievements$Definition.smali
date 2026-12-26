.class final Lcom/thegwchr/fuzzy/Achievements$Definition;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/Achievements;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Definition"
.end annotation


# instance fields
.field final description:Ljava/lang/String;

.field final hidden:Z

.field final id:I

.field final name:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/thegwchr/fuzzy/Achievements$Definition;->id:I

    iput-object p2, p0, Lcom/thegwchr/fuzzy/Achievements$Definition;->name:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/thegwchr/fuzzy/Achievements$Definition;->hidden:Z

    iput-object p4, p0, Lcom/thegwchr/fuzzy/Achievements$Definition;->title:Ljava/lang/String;

    iput-object p5, p0, Lcom/thegwchr/fuzzy/Achievements$Definition;->description:Ljava/lang/String;

    return-void
.end method
