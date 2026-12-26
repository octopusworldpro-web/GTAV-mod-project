.class Lcom/thegwchr/fuzzy/SocialOverlay$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/SocialOverlay;-><init>(Landroid/app/Activity;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/SocialOverlay;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/SocialOverlay;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialOverlay$2;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialOverlay$2;->this$0:Lcom/thegwchr/fuzzy/SocialOverlay;

    const/4 p1, 0x4

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SocialOverlay;->access$200(Lcom/thegwchr/fuzzy/SocialOverlay;I)V

    return-void
.end method
