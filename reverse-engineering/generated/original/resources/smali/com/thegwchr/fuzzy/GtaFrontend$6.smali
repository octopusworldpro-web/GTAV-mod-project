.class Lcom/thegwchr/fuzzy/GtaFrontend$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/GtaFrontend;->warning(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/String;Lcom/thegwchr/fuzzy/GtaFrontend$Choice;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$choice:Lcom/thegwchr/fuzzy/GtaFrontend$Choice;

.field final synthetic val$dialog:[Landroid/app/Dialog;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GtaFrontend$Choice;I[Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$6;->val$choice:Lcom/thegwchr/fuzzy/GtaFrontend$Choice;

    iput p2, p0, Lcom/thegwchr/fuzzy/GtaFrontend$6;->val$index:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/GtaFrontend$6;->val$dialog:[Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$6;->val$choice:Lcom/thegwchr/fuzzy/GtaFrontend$Choice;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/thegwchr/fuzzy/GtaFrontend$6;->val$index:I

    invoke-interface {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Choice;->chosen(I)V

    :cond_0
    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$6;->val$dialog:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    return-void
.end method
